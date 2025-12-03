"""
Custom API surface for the visualization backend.

This module defines lightweight, opinionated endpoints that sit on top of
Superset's internal models. Over time you can expand this to cover charts,
queries, and permissions.
"""

from __future__ import annotations

from typing import Any, Dict, List

from flask import Blueprint, jsonify

from superset.extensions import db
from superset.models.dashboard import Dashboard

api_bp = Blueprint("visualization_api", __name__, url_prefix="/api/v1/visualization")


def _serialize_dashboard(dashboard: Dashboard) -> Dict[str, Any]:
    return {
        "id": dashboard.id,
        "title": dashboard.dashboard_title,
        "slug": dashboard.slug,
        "published": bool(getattr(dashboard, "published", True)),
    }


@api_bp.get("/dashboards")
def list_dashboards() -> Any:
    """
    Return a simple list of dashboards.

    This intentionally exposes only a small subset of dashboard fields as a
    stable contract for your web and mobile clients.
    """
    dashboards: List[Dashboard] = db.session.query(Dashboard).all()
    data = [_serialize_dashboard(d) for d in dashboards]
    return jsonify({"result": data})


