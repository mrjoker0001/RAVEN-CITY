#!/usr/bin/env python3
"""Download an OSM PBF from ordered public sources with safe fallback handling."""
import shutil
import urllib.request
from pathlib import Path


def download_osm_pbf(urls, destination, min_bytes=1_000_000, timeout=300):
    """Download the first valid source; remove partial files before trying the next."""
    destination = Path(destination)
    destination.parent.mkdir(parents=True, exist_ok=True)
    failures = []
    for url in urls:
        part = destination.with_suffix(destination.suffix + ".part")
        part.unlink(missing_ok=True)
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "RAVEN-CITY-OSM-data-builder/1.0"},
        )
        try:
            with urllib.request.urlopen(request, timeout=timeout) as response:
                with part.open("wb") as output:
                    shutil.copyfileobj(response, output, length=1024 * 1024)
            size = part.stat().st_size
            if size < min_bytes:
                raise ValueError(f"download too small ({size} bytes; minimum {min_bytes})")
            part.replace(destination)
            return {"source_url": url, "bytes": size, "provider": provider_for_url(url)}
        except Exception as exc:
            failures.append(f"{url}: {type(exc).__name__}: {exc}")
            part.unlink(missing_ok=True)
    raise RuntimeError("All configured OSM PBF sources failed: " + " | ".join(failures))


def provider_for_url(url):
    host = url.split("/", 3)[2].lower() if "://" in url else ""
    if "geofabrik.de" in host:
        return "Geofabrik"
    if "bbbike.org" in host or "bbbike.de" in host:
        return "BBBike"
    return host or "unknown"
