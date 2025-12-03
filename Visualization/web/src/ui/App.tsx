import React, { useEffect, useState } from "react";
import { apiBaseUrl } from "../config";
import { DashboardSummary, listDashboards } from "../api/client";

export const App: React.FC = () => {
  const [dashboards, setDashboards] = useState<DashboardSummary[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    setLoading(true);
    listDashboards()
      .then(setDashboards)
      .catch((err: unknown) => {
        const message =
          err instanceof Error ? err.message : "Unknown error loading dashboards";
        setError(message);
      })
      .finally(() => setLoading(false));
  }, []);

  return (
    <div style={{ fontFamily: "system-ui, -apple-system, BlinkMacSystemFont" }}>
      <header
        style={{
          padding: "1rem 1.5rem",
          borderBottom: "1px solid #e5e7eb",
          display: "flex",
          justifyContent: "space-between",
          alignItems: "center"
        }}
      >
        <h1 style={{ margin: 0, fontSize: "1.25rem" }}>Visualization Web</h1>
        <span style={{ fontSize: "0.875rem", color: "#6b7280" }}>
          Backend: {apiBaseUrl ?? "not configured"}
        </span>
      </header>
      <main style={{ padding: "1.5rem" }}>
        <h2 style={{ fontSize: "1rem", marginBottom: "0.75rem" }}>
          Dashboards
        </h2>
        {loading && <p>Loading dashboards…</p>}
        {error && (
          <p style={{ color: "#b91c1c" }}>Error loading dashboards: {error}</p>
        )}
        {!loading && !error && dashboards.length === 0 && (
          <p>No dashboards found.</p>
        )}
        <ul>
          {dashboards.map(d => (
            <li key={d.id}>
              {d.title}{" "}
              {!d.published && (
                <span style={{ fontSize: "0.75rem", color: "#6b7280" }}>
                  (unpublished)
                </span>
              )}
            </li>
          ))}
        </ul>
      </main>
    </div>
  );
};


