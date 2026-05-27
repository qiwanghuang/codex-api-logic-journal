#!/usr/bin/env python3
"""Generate stable endpoint logic document filenames."""

from __future__ import annotations

import argparse
import re


def slugify_endpoint(kind: str, target: str) -> str:
    kind = (kind or "API").strip().upper()
    target = (target or "endpoint").strip()
    target = re.sub(r"^\s*(GET|POST|PUT|PATCH|DELETE|OPTIONS|HEAD)\s+", "", target, flags=re.I)
    target = target.replace("{", "").replace("}", "")
    target = target.replace("[", "").replace("]", "")
    target = target.replace(":", "")
    target = re.sub(r"[^A-Za-z0-9]+", "-", target)
    target = re.sub(r"-+", "-", target).strip("-").lower()
    return f"{kind}__{target or 'endpoint'}.md"


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate endpoint doc filename")
    parser.add_argument("kind", help="HTTP method or endpoint type, e.g. GET, POST, WS, GRAPHQL")
    parser.add_argument("target", help="Path, topic, operation, or event name")
    args = parser.parse_args()
    print(slugify_endpoint(args.kind, args.target))


if __name__ == "__main__":
    main()
