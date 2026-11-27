package main

import (
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestCORSOnlyReflectsAllowedOrigins(t *testing.T) {
	h := cors([]string{"https://a.com", "https://b.com"}, http.HandlerFunc(func(http.ResponseWriter, *http.Request) {}))
	for origin, want := range map[string]string{
		"https://a.com":    "https://a.com",
		"https://b.com":    "https://b.com",
		"https://evil.com": "",
		"":                 "",
	} {
		req := httptest.NewRequest(http.MethodOptions, "/api/x", nil)
		if origin != "" {
			req.Header.Set("Origin", origin)
		}
		rec := httptest.NewRecorder()
		h.ServeHTTP(rec, req)
		if got := rec.Header().Get("Access-Control-Allow-Origin"); got != want {
			t.Errorf("Origin %q: Allow-Origin = %q, mau %q", origin, got, want)
		}
		if rec.Code != http.StatusNoContent {
			t.Errorf("preflight status = %d", rec.Code)
		}
	}
}
