import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import Navbar from "../components/Navbar.jsx";
import LiveStandings from "../components/LiveStandings.jsx";
import NewCompetitionDialog from "../components/NewCompetitionDialog.jsx";
import PageState from "../components/PageState.jsx";
import { createCompetition, getCompetitionLeaderboard, getCompetitions } from "../lib/api.js";
import { formatRupiah } from "../lib/format.js";
import { useApi } from "../lib/useApi.js";
import { formatRemaining, useNow } from "../lib/useNow.js";
import "./competitionpage.css";

const BookIcon = () => (
  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
    <path d="M4 5a2 2 0 0 1 2-2h13v16H6a2 2 0 0 0-2 2z" />
    <path d="M4 19V5M9 8h6" />
  </svg>
);

const STATE_LABEL = { upcoming: "Segera Dimulai", running: "Sedang Berlangsung", finished: "Selesai" };

export default function CompetitionPage() {
  const navigate = useNavigate();
  const now = useNow();
  const { data: list, error, reload } = useApi(getCompetitions, []);
  const [dialog, setDialog] = useState(null); // null | { busy, error }

  const handleCreate = async (data) => {
    setDialog({ busy: true, error: "" });
    try {
      const c = await createCompetition(data);
      navigate("/kompetisi/" + c.slug);
    } catch (err) {
      setDialog({ busy: false, error: err.message });
    }
  };

  return (
    <div className="comp-page">
      <Navbar active="kompetisi" />

      <main className="comp-main">
        {/* ---------- Hero ---------- */}
        <section className="comp-hero">
          <div className="comp-hero-text">
            <span className="comp-badge">
              <i /> Arena Kompetisi
            </span>
            <h1>Arena Kompetisi &amp; Turnamen Koding</h1>
            <p>
              Tantang kemampuan logika dan kecepatanmu. Setiap kompetisi punya papan peringkat sendiri,
              dan semua jawaban dinilai langsung oleh server.
            </p>
          </div>
          <button type="button" className="comp-new" onClick={() => setDialog({ busy: false, error: "" })}>
            + New Competitions
          </button>
        </section>

        {/* ---------- Daftar kompetisi ---------- */}
        {!list ? (
          <PageState error={error} onRetry={reload} />
        ) : list.length === 0 ? (
          <p className="comp-desc">Belum ada kompetisi. Buat yang pertama!</p>
        ) : (
          list.map((c) => {
            const target = c.state === "upcoming" ? c.starts_at : c.ends_at;
            const time = c.state === "finished" ? null : formatRemaining(Date.parse(target) - now);
            return (
              <article className="comp-card" key={c.slug} aria-label={c.title}>
                <div className="comp-card-main">
                  <div className="comp-tags">
                    <span className={"comp-live" + (c.state === "finished" ? " is-ended" : "")}>
                      <i /> {STATE_LABEL[c.state]}
                    </span>
                    {c.access === "private" && <span className="comp-private">Private</span>}
                  </div>

                  <h2 className="comp-name">{c.title}</h2>
                  <p className="comp-desc">{c.subtitle || c.description}</p>

                  <div className="comp-stats">
                    <div>
                      <span className="comp-stat-label">{c.state === "upcoming" ? "Dimulai Dalam" : "Sisa Waktu"}</span>
                      <strong className="comp-timer" role="timer">
                        {time ?? "00:00:00"} <small>HRS</small>
                      </strong>
                    </div>
                    <div>
                      <span className="comp-stat-label">Total Hadiah Pool</span>
                      <strong className="comp-prize">{formatRupiah(c.prize_pool)}</strong>
                      {c.reward_note && <span className="comp-prize-note">{c.reward_note}</span>}
                    </div>
                  </div>

                  <div className="comp-actions">
                    <Link to={"/kompetisi/" + c.slug} className="comp-btn-amber">
                      Mulai Eksekusi Koding
                    </Link>
                    <Link to={"/kompetisi/" + c.slug} className="comp-btn-ghost">
                      <BookIcon /> Lihat Soal &amp; Aturan
                    </Link>
                  </div>
                </div>

                <CardStandings slug={c.slug} />
              </article>
            );
          })
        )}
      </main>

      <footer className="comp-footer">
        © 2026 PyVenture Expedition Corp. All rights reserved. Built for deep-flow learning.
      </footer>

      {dialog && (
        <NewCompetitionDialog
          onCancel={() => setDialog(null)}
          onCreate={handleCreate}
          busy={dialog.busy}
          error={dialog.error}
        />
      )}
    </div>
  );
}

function CardStandings({ slug }) {
  const { data } = useApi(() => getCompetitionLeaderboard(slug), [slug]);
  return <LiveStandings entries={data?.entries ?? []} />;
}
