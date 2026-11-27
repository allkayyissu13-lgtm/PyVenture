package competition

import (
	"errors"
	"net/http"
	"strconv"
	"strings"
	"unicode/utf8"

	"pyventure/internal/auth"
	"pyventure/internal/httpx"
	"pyventure/internal/learning"
)

type Handler struct {
	Repo     *Repo
	Learning *learning.Repo // dipakai untuk mengambil test case soal
	Judge    *learning.Judge
}

func (h *Handler) Routes(mux *http.ServeMux, protect func(http.Handler) http.Handler) {
	mux.Handle("GET /api/competitions", protect(http.HandlerFunc(h.List)))
	mux.Handle("POST /api/competitions", protect(http.HandlerFunc(h.Create)))
	mux.Handle("GET /api/competitions/{slug}", protect(http.HandlerFunc(h.Get)))
	mux.Handle("POST /api/competitions/{slug}/join", protect(http.HandlerFunc(h.Join)))
	mux.Handle("GET /api/competitions/{slug}/leaderboard", protect(http.HandlerFunc(h.Leaderboard)))
	mux.Handle("POST /api/competitions/{slug}/problems/{label}/run", protect(http.HandlerFunc(h.Run)))
	mux.Handle("POST /api/competitions/{slug}/problems/{label}/submit", protect(http.HandlerFunc(h.Submit)))
}

func (h *Handler) List(w http.ResponseWriter, r *http.Request) {
	items, err := h.Repo.List(r.Context(), auth.UserID(r.Context()))
	if err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal mengambil daftar kompetisi")
		return
	}
	httpx.JSON(w, http.StatusOK, items)
}

func (h *Handler) Create(w http.ResponseWriter, r *http.Request) {
	var in NewCompetition
	if err := httpx.Decode(w, r, &in); err != nil {
		httpx.Error(w, http.StatusBadRequest, "body JSON tidak valid")
		return
	}
	in.Title, in.Subtitle = strings.TrimSpace(in.Title), strings.TrimSpace(in.Subtitle)
	in.CreatedAs = strings.TrimSpace(in.CreatedAs)
	switch {
	case utf8.RuneCountInString(in.Title) < 3 || utf8.RuneCountInString(in.Title) > 120:
		httpx.Error(w, http.StatusBadRequest, "judul harus 3-120 karakter")
	case utf8.RuneCountInString(in.Subtitle) > 200:
		httpx.Error(w, http.StatusBadRequest, "subjudul maksimal 200 karakter")
	case in.CreatedAs == "" || utf8.RuneCountInString(in.CreatedAs) > 60:
		httpx.Error(w, http.StatusBadRequest, "nama pembuat harus 1-60 karakter")
	case in.Access != "public" && in.Access != "private":
		httpx.Error(w, http.StatusBadRequest, "akses harus public atau private")
	default:
		slug, err := h.Repo.Create(r.Context(), auth.UserID(r.Context()), in)
		if err != nil {
			httpx.Error(w, http.StatusInternalServerError, "gagal membuat kompetisi")
			return
		}
		h.respond(w, r, slug, http.StatusCreated)
	}
}

func (h *Handler) Get(w http.ResponseWriter, r *http.Request) {
	h.respond(w, r, r.PathValue("slug"), http.StatusOK)
}

func (h *Handler) respond(w http.ResponseWriter, r *http.Request, slug string, status int) {
	c, ok := h.load(w, r, slug, true)
	if ok {
		httpx.JSON(w, status, c)
	}
}

// load mengambil kompetisi yang boleh dilihat user. Respons error dikirim di sini.
func (h *Handler) load(w http.ResponseWriter, r *http.Request, slug string, withProblems bool) (*Competition, bool) {
	c, err := h.Repo.BySlug(r.Context(), slug, auth.UserID(r.Context()), withProblems)
	if errors.Is(err, ErrNotFound) {
		httpx.Error(w, http.StatusNotFound, "kompetisi tidak ditemukan")
		return nil, false
	}
	if err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal mengambil kompetisi")
		return nil, false
	}
	return c, true
}

func (h *Handler) Join(w http.ResponseWriter, r *http.Request) {
	c, ok := h.load(w, r, r.PathValue("slug"), false)
	if !ok {
		return
	}
	if c.State == StateFinished {
		httpx.Error(w, http.StatusForbidden, "kompetisi sudah berakhir")
		return
	}
	if err := h.Repo.Join(r.Context(), c.ID, auth.UserID(r.Context())); err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal mengikuti kompetisi")
		return
	}
	httpx.JSON(w, http.StatusOK, map[string]bool{"joined": true})
}

func (h *Handler) Leaderboard(w http.ResponseWriter, r *http.Request) {
	c, ok := h.load(w, r, r.PathValue("slug"), false)
	if !ok {
		return
	}
	limit := 50
	if v, err := strconv.Atoi(r.URL.Query().Get("limit")); err == nil && v > 0 {
		limit = min(v, 100)
	}
	top, me, err := h.Repo.Leaderboard(r.Context(), c.ID, auth.UserID(r.Context()), limit)
	if err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal mengambil leaderboard")
		return
	}
	httpx.JSON(w, http.StatusOK, map[string]any{"state": c.State, "entries": top, "me": me})
}

// problem mengambil kompetisi + soal + seluruh test case-nya. Soal hanya bisa
// diakses setelah kompetisi dimulai.
func (h *Handler) problem(w http.ResponseWriter, r *http.Request) (*Competition, *Problem, []learning.TestCase, bool) {
	c, ok := h.load(w, r, r.PathValue("slug"), false)
	if !ok {
		return nil, nil, nil, false
	}
	if c.State == StateUpcoming {
		httpx.Error(w, http.StatusForbidden, "kompetisi belum dimulai")
		return nil, nil, nil, false
	}
	p, err := h.Repo.ProblemByLabel(r.Context(), c.ID, r.PathValue("label"))
	if errors.Is(err, ErrNoProblem) {
		httpx.Error(w, http.StatusNotFound, "soal tidak ditemukan")
		return nil, nil, nil, false
	}
	if err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal mengambil soal")
		return nil, nil, nil, false
	}
	tests, err := h.Learning.TestCases(r.Context(), p.ExerciseID)
	if err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal mengambil test case")
		return nil, nil, nil, false
	}
	if len(tests) == 0 {
		httpx.Error(w, http.StatusConflict, "soal ini belum punya test case")
		return nil, nil, nil, false
	}
	return c, p, tests, true
}

// Run = "Jalankan Kode" (boleh juga setelah kompetisi selesai, untuk latihan).
func (h *Handler) Run(w http.ResponseWriter, r *http.Request) {
	req, ok := learning.DecodeCode(w, r)
	if !ok {
		return
	}
	_, _, tests, ok := h.problem(w, r)
	if !ok {
		return
	}
	resp, err := h.Judge.RunSample(r.Context(), req.Code, req.Stdin, tests)
	if err != nil {
		learning.WriteRunError(w, err)
		return
	}
	httpx.JSON(w, http.StatusOK, resp)
}

// Submit = "Submit Jawaban Final": hanya diterima selama kompetisi berlangsung.
func (h *Handler) Submit(w http.ResponseWriter, r *http.Request) {
	req, ok := learning.DecodeCode(w, r)
	if !ok {
		return
	}
	c, p, tests, ok := h.problem(w, r)
	if !ok {
		return
	}
	if c.State == StateFinished {
		httpx.Error(w, http.StatusForbidden, "kompetisi sudah berakhir")
		return
	}
	res, err := h.Judge.Grade(r.Context(), req.Code, tests)
	if err != nil {
		learning.WriteRunError(w, err)
		return
	}
	if err := h.Repo.SaveSubmission(r.Context(), auth.UserID(r.Context()), c, p.ID, req.Code, res); err != nil {
		httpx.Error(w, http.StatusInternalServerError, "gagal menyimpan submission")
		return
	}
	httpx.JSON(w, http.StatusOK, res)
}
