import { lazy, Suspense } from "react";
import { Routes, Route, Navigate, Outlet, useLocation } from "react-router-dom";
import Landing from "./Landing.jsx";
import AuthPage from "./pages/authpage.jsx";
import VerifyPage from "./pages/verifypage.jsx";
import DashboardPage from "./pages/dashboardpage.jsx";
import LearningPage from "./pages/learningpage.jsx";
import QuizPage from "./pages/quizpage.jsx";
import CodePage from "./pages/codepage.jsx";
import ResultPage from "./pages/resultpage.jsx";
import PembahasanPage from "./pages/pembahasanpage.jsx";
import CompetitionPage from "./pages/competitionpage.jsx";
import CompetitionWorkspace from "./pages/competitionworkspace.jsx";
import PageState from "./components/PageState.jsx";
import { getProgress, getSession, getStage } from "./lib/api.js";
import { useApi } from "./lib/useApi.js";

// Halaman materi memuat renderer Markdown yang besar: dimuat terpisah saat dibuka.
const ModulePage = lazy(() => import("./pages/modulepage.jsx"));

/* Semua halaman di dalamnya butuh login; tanpa sesi -> /login (lalu kembali ke sini). */
function RequireAuth() {
  const location = useLocation();
  if (!getSession()?.token) return <Navigate to="/login" replace state={{ from: location.pathname }} />;
  return <Outlet />;
}

/* /quest -> langsung ke langkah berikutnya: kuis modul yang belum lulus,
   atau tantangan pertama yang belum selesai. */
async function nextStep() {
  const { current_stage: slug } = await getProgress();
  if (!slug) return "/modul";
  const stage = await getStage(slug);
  if (stage.quiz_required && !stage.quiz_passed) return `/modul/${slug}/kuis`;
  const current = stage.exercises.find((e) => e.state === "current");
  return current ? "/quest/" + current.slug : "/modul/" + slug;
}

function QuestIndex() {
  const { data: path, error } = useApi(nextStep, []);
  if (path) return <Navigate to={path} replace />;
  return <PageState error={error} backTo="/modul" backLabel="Ke Daftar Modul" />;
}

export default function App() {
  return (
    <Routes>
      <Route path="/" element={<Landing />} />
      <Route path="/login" element={<AuthPage key="login" mode="login" />} />
      <Route path="/register" element={<AuthPage key="register" mode="register" />} />
      <Route path="/verify" element={<VerifyPage />} />

      <Route element={<RequireAuth />}>
        <Route path="/dashboard" element={<DashboardPage />} />
        <Route path="/modul" element={<LearningPage />} />
        <Route
          path="/modul/:slug"
          element={
            <Suspense fallback={<PageState />}>
              <ModulePage />
            </Suspense>
          }
        />
        <Route path="/modul/:slug/kuis" element={<QuizPage />} />
        <Route path="/kompetisi" element={<CompetitionPage />} />
        <Route path="/kompetisi/:slug" element={<CompetitionWorkspace />} />
        <Route path="/quest" element={<QuestIndex />} />
        <Route path="/quest/:slug" element={<CodePage />} />
        <Route path="/quest/:slug/hasil" element={<ResultPage />} />
        <Route path="/quest/:slug/pembahasan" element={<PembahasanPage />} />
      </Route>

      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  );
}
