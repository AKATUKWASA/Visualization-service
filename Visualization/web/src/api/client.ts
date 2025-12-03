import { apiBaseUrl } from "../config";

export interface DashboardSummary {
  id: number;
  title: string;
  slug: string | null;
  published: boolean;
}

export interface ListDashboardsResponse {
  result: DashboardSummary[];
}

export async function listDashboards(): Promise<DashboardSummary[]> {
  const resp = await fetch(`${apiBaseUrl}/api/v1/visualization/dashboards`);
  if (!resp.ok) {
    throw new Error(`Failed to load dashboards: ${resp.status}`);
  }
  const data = (await resp.json()) as ListDashboardsResponse;
  return data.result;
}


