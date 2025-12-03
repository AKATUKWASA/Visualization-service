"""
Application factory for the visualization backend microservice.

This uses Superset's Flask application factory from the `apache-superset`
package and is the main integration point for:

- Custom configuration loading
- Extra blueprints / APIs
- Logging / tracing / metrics
"""

from __future__ import annotations

import logging
import os
from typing import Any

from flask import Flask

from superset.app import create_app as superset_create_app

from .api import api_bp

logger = logging.getLogger(__name__)


def create_app(**kwargs: Any) -> Flask:
    """
    Create and configure the visualization backend Flask application.

    Using a separate factory function keeps a clean boundary between your
    microservice and Superset itself.
    """
    os.environ.setdefault("SUPERSET_ENV", os.getenv("SUPERSET_ENV", "production"))

    # Forward any keyword arguments to Superset's factory in case you want to
    # customize behavior (testing hooks, config overrides, etc.).
    app = superset_create_app(**kwargs)

    # Register custom visualization API blueprint
    app.register_blueprint(api_bp)

    @app.route("/health", methods=["GET"])
    def healthcheck() -> tuple[str, int]:
        """
        Lightweight health endpoint for orchestrators / load balancers.
        Extend with DB / cache checks as needed.
        """
        return "ok", 200

    logger.info("Visualization backend app created")
    return app


