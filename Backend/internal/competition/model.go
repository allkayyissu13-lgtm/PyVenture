// Package competition: kompetisi berwaktu + leaderboard per kompetisi.
//
// Penilaian (KOMPETISI PROMNET PYVENTURE): jawaban benar mendapat seluruh bobot soal,
// salah 0, tiap soal dinilai maksimal sekali; skor sama -> yang selesai lebih cepat di atas.
package competition

import (
	"time"

	"pyventure/internal/learning"
)

const (
	StateUpcoming = "upcoming"
	StateRunning  = "running"
	StateFinished = "finished"
)

type Problem struct {
	ID           int                   `json:"-"`
	ExerciseID   int                   `json:"-"`
	Label        string                `json:"label"`
	Points       int                   `json:"points"`
	Title        string                `json:"title"`
	Description  string                `json:"description"`
	InputFormat  string                `json:"input_format"`
	OutputFormat string                `json:"output_format"`
	Constraints  []string              `json:"constraints"`
	StarterCode  string                `json:"starter_code"`
	Samples      []learning.SampleTest `json:"samples"`
	Solved       bool                  `json:"solved"`   // milik user yang login
	Attempts     int                   `json:"attempts"` // jumlah submission user pada soal ini
}

type Competition struct {
	ID               int       `json:"-"`
	Slug             string    `json:"slug"`
	Title            string    `json:"title"`
	Subtitle         string    `json:"subtitle"`
	Description      string    `json:"description"`
	CreatedAs        string    `json:"created_as"`
	Access           string    `json:"access"`
	PythonVersion    string    `json:"python_version"`
	Rules            []string  `json:"rules"`
	ScoringRules     []string  `json:"scoring_rules"`
	PrizePool        *int64    `json:"prize_pool"`
	RewardNote       string    `json:"reward_note"`
	StartsAt         time.Time `json:"starts_at"`
	EndsAt           time.Time `json:"ends_at"`
	State            string    `json:"state"`
	ProblemCount     int       `json:"problem_count"`
	MaxScore         int       `json:"max_score"`
	ParticipantCount int       `json:"participant_count"`
	Joined           bool      `json:"joined"`
	IsOwner          bool      `json:"is_owner"`
	Problems         []Problem `json:"problems,omitempty"` // hanya terisi setelah kompetisi dimulai
}

type LeaderboardEntry struct {
	Rank       int       `json:"rank"`
	Username   string    `json:"username"`
	Solved     int       `json:"solved"`
	Score      int       `json:"score"`
	FinishedAt time.Time `json:"finished_at"`
	IsMe       bool      `json:"is_me"`
}

// stateAt menentukan status kompetisi. "now" diambil dari jam database
// (bukan jam server Go) agar konsisten dengan created_at submission.
func stateAt(now, starts, ends time.Time) string {
	switch {
	case now.Before(starts):
		return StateUpcoming
	case now.Before(ends):
		return StateRunning
	default:
		return StateFinished
	}
}
