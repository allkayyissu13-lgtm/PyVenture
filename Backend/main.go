package main

import (
	"context"
	"database/sql"
	"errors"
	"log"
	"net/http"
	"os/signal"
	"syscall"
	"time"

	_ "github.com/lib/pq"

	"pyventure/internal/achievement"
	"pyventure/internal/auth"
	"pyventure/internal/competition"
	"pyventure/internal/config"
	"pyventure/internal/course"
	"pyventure/internal/learning"
	"pyventure/internal/mailer"
	"pyventure/internal/quiz"
)

func main() {
	cfg, err := config.Load()
	if err != nil {
		log.Fatal(err)
	}

	db, err := sql.Open("postgres", cfg.DatabaseURL)
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()
	// Free tier Supabase membatasi koneksi, jadi pool dibuat kecil.
	db.SetMaxOpenConns(5)
	db.SetMaxIdleConns(2)
	db.SetConnMaxLifetime(30 * time.Minute)

	pingCtx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	if err := db.PingContext(pingCtx); err != nil {
		log.Fatalf("tidak bisa konek ke database: %v", err)
	}
	cancel()

	mail, err := mailer.FromEnv()
	if err != nil {
		log.Fatal(err)
	}
	authSvc := &auth.Service{DB: db, Secret: []byte(cfg.JWTSecret), TTL: 72 * time.Hour, Mail: mail}

	runner := &learning.PythonRunner{PythonBin: cfg.PythonBin, Timeout: cfg.RunTimeout, MaxOutput: 64 << 10, MemoryMB: cfg.RunMemoryMB}
	checkCtx, cancelCheck := context.WithTimeout(context.Background(), 30*time.Second)
	if err := runner.SelfCheck(checkCtx); err != nil {
		if cfg.IsProduction() {
			log.Fatal(err)
		}
		log.Printf("PERINGATAN: %v", err)
	}
	cancelCheck()
	log.Printf("APP_ENV=%s, sandbox: %s, email: %s", cfg.Env, runner.Isolation(), cfg.MailProvider)
	judge := learning.NewJudge(runner, cfg.MaxConcurrent) // dipakai bersama Learning & Kompetisi
	learningRepo := &learning.Repo{DB: db}
	courseRepo := &course.Repo{DB: db}
	rewards := &achievement.Service{DB: db}

	learningH := &learning.Handler{Repo: learningRepo, Judge: judge, Gate: courseRepo, Rewards: rewards}
	courseH := &course.Handler{Repo: courseRepo}
	quizH := &quiz.Handler{DB: db, Stages: courseRepo, Rewards: rewards}
	competitionH := &competition.Handler{Repo: &competition.Repo{DB: db}, Learning: learningRepo, Judge: judge}

	mux := http.NewServeMux()
	mux.HandleFunc("GET /healthz", func(w http.ResponseWriter, _ *http.Request) { w.Write([]byte("ok")) })
	mux.HandleFunc("POST /api/auth/register", authSvc.Register)
	mux.HandleFunc("POST /api/auth/login", authSvc.Login)
	mux.HandleFunc("POST /api/auth/verify", authSvc.Verify)
	mux.HandleFunc("POST /api/auth/resend", authSvc.Resend)
	learningH.Routes(mux, authSvc.Require)
	courseH.Routes(mux, authSvc.Require)
	quizH.Routes(mux, authSvc.Require)
	competitionH.Routes(mux, authSvc.Require)
	rewards.Routes(mux, authSvc.Require)

	srv := &http.Server{
		Addr:              ":" + cfg.Port,
		Handler:           cors(cfg.CORSOrigins, logRequests(mux)),
		ReadHeaderTimeout: 5 * time.Second,
		ReadTimeout:       15 * time.Second,
		WriteTimeout:      60 * time.Second, // harus > total waktu penilaian
	}

	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGINT, syscall.SIGTERM)
	defer stop()
	go func() {
		<-ctx.Done()
		shutdownCtx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
		defer cancel()
		_ = srv.Shutdown(shutdownCtx)
	}()

	log.Printf("PyVenture API berjalan di :%s", cfg.Port)
	if err := srv.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
		log.Fatal(err)
	}
}
