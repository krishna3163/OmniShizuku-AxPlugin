#!/usr/bin/env python3
"""
Sync plugins/modules from magiskmodule.com categories into GitHub JSON catalogs.
Handles pagination, Next.js RSC + HTML extraction, polite pacing, and HTTP 429/5xx
rate-limit exponential backoff with Retry-After support.
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
import html
import json
from pathlib import Path
import random
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zipfile

ROOT = Path(__file__).resolve().parent.parent
BASE_URL = "https://www.magiskmodule.com"
REPO_RAW_BASE = "https://raw.githubusercontent.com/krishna3163/OmniShizuku-AxPlugin/main"
RETRY_STATUSES = {403, 408, 429, 500, 502, 503, 504}
TEMPFAIL_EXIT = 75
SKIP_ZIP_MARKERS = (
    "mais.de.",
    "97.módulos",
    "97.modulos",
    "all_plugins_in_1",
    "plug_40",
    "install_log",
    "quickshell_log",
    "bugreport",
    "axmanager_v",
    "shizuku-",
    "local_adb",
    "mt_manager",
)


def clean_text(raw: str | None) -> str:
    if not raw:
        return ""
    text = html.unescape(raw)
    text = re.sub(r"<[^>]+>", " ", text)
    text = re.sub(r"[#*`>\[\]]+", " ", text)
    text = re.sub(r"\s+", " ", text).strip()
    return text


def format_installs(count: int | str | None) -> str:
    if count is None:
        return ""
    if isinstance(count, str):
        return count.strip()
    if count >= 1000:
        return f"{count / 1000:.1f}k"
    return str(count)


def fetch_html_with_backoff(
    url: str,
    max_attempts: int = 5,
    base_backoff: float = 12.0,
) -> tuple[str | None, bool]:
    """Return (html_body, rate_limited_exhausted)."""
    headers = {
        "User-Agent": "Mozilla/5.0 (compatible; OmniShizukuCatalogBot/1.0; +https://github.com/krishna3163/OmniShizuku)",
        "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
        "Accept-Language": "en-US,en;q=0.9",
    }

    for attempt in range(max_attempts):
        req = urllib.request.Request(url, headers=headers)
        try:
            with urllib.request.urlopen(req, timeout=25) as resp:
                return resp.read().decode("utf-8", errors="replace"), False
        except urllib.error.HTTPError as err:
            if err.code in RETRY_STATUSES:
                if attempt + 1 >= max_attempts:
                    print(f"[rate-limit] Exhausted {max_attempts} retries on {url} (HTTP {err.code})")
                    return None, True
                retry_after = err.headers.get("Retry-After")
                if retry_after and retry_after.isdigit():
                    delay = float(min(300, max(5, int(retry_after))))
                else:
                    delay = min(240.0, base_backoff * (2 ** attempt))
                delay += random.uniform(1.5, 5.0)
                print(
                    f"[rate-limit] HTTP {err.code} on {url}; sleeping {delay:.1f}s "
                    f"(attempt {attempt + 1}/{max_attempts})"
                )
                time.sleep(delay)
                continue
            print(f"[warn] HTTP {err.code} on {url}")
            return None, False
        except Exception as exc:
            if attempt + 1 >= max_attempts:
                print(f"[warn] Request error on {url}: {exc}")
                return None, True
            delay = min(90.0, 5.0 * (2 ** attempt)) + random.uniform(0.5, 2.5)
            print(f"[warn] Error on {url}: {exc}; sleeping {delay:.1f}s before retry")
            time.sleep(delay)
    return None, True


def extract_rsc_payload(page_html: str) -> str:
    chunks: list[str] = []
    for match in re.finditer(r'self\.__next_f\.push\(\[1,"((?:[^"\\]|\\.)*)"\]\)', page_html):
        raw = match.group(1)
        try:
            chunks.append(json.loads(f'"{raw}"'))
        except Exception:
            chunks.append(raw.replace('\\"', '"').replace("\\n", "\n"))
    return "\n".join(chunks)


def build_rsc_ref_map(payload: str) -> dict[str, str]:
    refs: dict[str, str] = {}
    for line in payload.splitlines():
        m = re.match(r'^([0-9a-fA-F]+):T[0-9a-fA-F]+,(.*)$', line)
        if m:
            refs[f"${m.group(1)}"] = m.group(2)
    # Also handle multi-line T chunks
    for m in re.finditer(r'(?:^|\n)([0-9a-fA-F]+):T[0-9a-fA-F]+,([\s\S]*?)(?=\n[0-9a-fA-F]+:|$)', payload):
        refs[f"${m.group(1)}"] = m.group(2)
    return refs


def extract_balanced_json_array(text: str, key: str) -> list[dict]:
    idx = text.find(f'"{key}":[')
    if idx == -1:
        return []
    start = text.find("[", idx)
    if start == -1:
        return []
    depth = 0
    in_str = False
    escaped = False
    for i in range(start, len(text)):
        ch = text[i]
        if in_str:
            if escaped:
                escaped = False
            elif ch == "\\":
                escaped = True
            elif ch == '"':
                in_str = False
            continue
        if ch == '"':
            in_str = True
        elif ch == "[":
            depth += 1
        elif ch == "]":
            depth -= 1
            if depth == 0:
                snippet = text[start : i + 1]
                try:
                    parsed = json.loads(snippet)
                    if isinstance(parsed, list):
                        return parsed
                except Exception:
                    return []
    return []


def parse_category_page(page_html: str, category_slug: str) -> tuple[list[dict], int | None]:
    payload = extract_rsc_payload(page_html)
    refs = build_rsc_ref_map(payload)

    total_match = re.search(r'"initialTotal"\s*:\s*(\d+)', payload)
    total = int(total_match.group(1)) if total_match else None

    raw_items: list[dict] = []
    for candidate_key in ("initialModules", "modules", "initialPosts", "items"):
        raw_items = extract_balanced_json_array(payload, candidate_key)
        if raw_items:
            break

    items: list[dict] = []
    for raw in raw_items:
        if not isinstance(raw, dict):
            continue
        name = clean_text(raw.get("name"))
        slug = str(raw.get("slug") or "").strip()
        if not name or not slug:
            continue

        desc_val = raw.get("description") or ""
        if isinstance(desc_val, str) and desc_val.startswith("$"):
            desc_val = refs.get(desc_val, "")
        summary = clean_text(desc_val)[:240]

        author_obj = raw.get("author")
        author_name = ""
        if isinstance(author_obj, dict):
            author_name = str(author_obj.get("username") or "").strip()
        if not author_name:
            author_name = str(raw.get("developerName") or raw.get("githubAuthorName") or "").strip()
        if author_name and not author_name.startswith("@"):
            author_name = f"@{author_name}"

        thumb = str(raw.get("thumbnail") or "").strip()
        if thumb.startswith("/"):
            thumb = f"{BASE_URL}{thumb}"

        item_url = f"{BASE_URL}/{slug.lstrip('/')}"
        version = str(raw.get("version") or "").strip()
        size = str(raw.get("size") or "").strip()
        dl_count = raw.get("downloadCount")
        installs = format_installs(dl_count)

        items.append({
            "id": str(raw.get("id") or slug),
            "name": name,
            "slug": slug,
            "author": author_name,
            "version": version,
            "installs": installs,
            "downloadCount": dl_count if isinstance(dl_count, int) else 0,
            "size": size,
            "category": str(raw.get("category") or category_slug),
            "categorySlug": category_slug,
            "summary": summary,
            "thumbnail": thumb or None,
            "url": item_url,
            "updatedAt": raw.get("updatedAt") or "",
        })

    if items:
        return items, total

    # Fallback HTML <article> extraction if Next.js layout changes
    article_re = re.compile(r"<article[^>]*>(.*?)</article>", re.DOTALL | re.IGNORECASE)
    href_re = re.compile(
        r'<a[^>]+href="(https://www\.magiskmodule\.com/([^"]+)|/([a-z0-9-]+))"[^>]*>(.*?)</a>',
        re.DOTALL | re.IGNORECASE,
    )
    img_re = re.compile(r'<img[^>]+(?:data-src|src)="([^"]+)"', re.IGNORECASE)
    for block in article_re.findall(page_html):
        m = href_re.search(block)
        if not m:
            continue
        href = m.group(1)
        slug = m.group(2) or m.group(3) or href.rsplit("/", 1)[-1]
        if href.startswith("/"):
            href = f"{BASE_URL}{href}"
        title = clean_text(m.group(4))
        if not title or slug.startswith("category/"):
            continue
        img_m = img_re.search(block)
        thumb = img_m.group(1) if img_m else None
        if thumb and thumb.startswith("/"):
            thumb = f"{BASE_URL}{thumb}"
        items.append({
            "id": slug,
            "name": title,
            "slug": slug,
            "author": "",
            "version": "",
            "installs": "",
            "downloadCount": 0,
            "size": "",
            "category": category_slug,
            "categorySlug": category_slug,
            "summary": "",
            "thumbnail": thumb,
            "url": href,
            "updatedAt": "",
        })
    return items, total


def load_existing(path: Path) -> dict[str, dict]:
    if not path.is_file():
        return {}
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
        if isinstance(data, list):
            by_url: dict[str, dict] = {}
            for row in data:
                if isinstance(row, dict) and row.get("url"):
                    by_url[row["url"]] = row
            return by_url
    except Exception as exc:
        print(f"[warn] Could not read existing {path.name}: {exc}")
    return {}


def scrape_category(
    slug: str,
    existing_by_url: dict[str, dict],
    max_pages: int = 50,
    page_delay: float = 1.1,
) -> tuple[list[dict], int, bool]:
    merged: dict[str, dict] = dict(existing_by_url)
    ordered_urls: list[str] = []
    seen_this_run: set[str] = set()
    rate_limited = False
    new_count = 0
    estimated_pages = max_pages

    page = 1
    while page <= min(max_pages, estimated_pages):
        url = f"{BASE_URL}/category/{slug}" if page == 1 else f"{BASE_URL}/category/{slug}?page={page}"
        html_body, hit_rl = fetch_html_with_backoff(url)
        if hit_rl:
            rate_limited = True
            break
        if not html_body:
            break

        items, total = parse_category_page(html_body, slug)
        if page == 1 and total and items:
            per_page = max(1, len(items))
            estimated_pages = min(max_pages, (total + per_page - 1) // per_page + 1)
            print(f"[{slug}] Reported total={total}, page_size={per_page}, est_pages={estimated_pages}")

        if not items:
            break

        added_on_page = 0
        for item in items:
            u = item["url"]
            if u not in seen_this_run:
                seen_this_run.add(u)
                ordered_urls.append(u)
                added_on_page += 1
            if u not in existing_by_url:
                new_count += 1
            else:
                # Keep richer summary if missing on new pass
                if not item.get("summary") and existing_by_url[u].get("summary"):
                    item["summary"] = existing_by_url[u]["summary"]
            merged[u] = item

        print(f"[{slug}] page {page}: {len(items)} items ({added_on_page} unique)")
        if added_on_page == 0:
            break

        page += 1
        time.sleep(page_delay + random.uniform(0.15, 0.55))

    # Build final ordered list: fresh scan order first, then preserved historical entries not seen (if partial/rate-limited)
    result: list[dict] = []
    seen_out: set[str] = set()
    for u in ordered_urls:
        if u in merged and u not in seen_out:
            result.append(merged[u])
            seen_out.add(u)
    for u, item in merged.items():
        if u not in seen_out:
            result.append(item)
            seen_out.add(u)

    return result, new_count, rate_limited


def format_size(num_bytes: int) -> str:
    if num_bytes >= 1024 * 1024:
        return f"{num_bytes / (1024 * 1024):.1f} MB"
    if num_bytes >= 1024:
        return f"{max(1, round(num_bytes / 1024))} KB"
    return f"{num_bytes} B"


def read_module_prop_from_zip(zip_path: Path) -> dict[str, str]:
    props: dict[str, str] = {}
    try:
        with zipfile.ZipFile(zip_path, "r") as zf:
            candidates = [
                n for n in zf.namelist()
                if n == "module.prop" or (n.count("/") == 1 and n.endswith("/module.prop"))
            ]
            if not candidates:
                return props
            target = "module.prop" if "module.prop" in candidates else sorted(candidates)[0]
            raw = zf.read(target).decode("utf-8", errors="replace")
            for line in raw.splitlines():
                line = line.strip()
                if not line or line.startswith("#") or "=" not in line:
                    continue
                k, v = line.split("=", 1)
                props[k.strip()] = v.strip()
    except Exception as exc:
        print(f"[warn] Could not inspect {zip_path.name}: {exc}")
    return props


def scan_local_plugins() -> list[dict]:
    plugins_dir = ROOT / "plugins"
    if not plugins_dir.is_dir():
        return []

    local_items: list[dict] = []
    for zip_path in sorted(plugins_dir.rglob("*.zip"), key=lambda p: p.as_posix().lower()):
        if not zip_path.is_file():
            continue
        lower_name = zip_path.name.lower()
        if any(marker in lower_name for marker in SKIP_ZIP_MARKERS):
            continue

        props = read_module_prop_from_zip(zip_path)
        rel_posix = zip_path.relative_to(ROOT).as_posix()
        encoded_path = urllib.parse.quote(rel_posix, safe="/")
        raw_url = f"{REPO_RAW_BASE}/{encoded_path}"

        fallback_name = zip_path.stem.replace("_", " ").strip()
        name = clean_text(props.get("name")) or fallback_name
        slug_base = props.get("id") or zip_path.parent.name or zip_path.stem
        slug = re.sub(r"[^a-zA-Z0-9._-]+", "-", slug_base).strip("-").lower() or "axplugin"
        author = clean_text(props.get("author"))
        if author and not author.startswith("@"):
            author = f"@{author}"
        version = clean_text(props.get("version"))
        summary = clean_text(props.get("description"))[:240]
        if not summary:
            summary = "Direct AxManager plugin ZIP from OmniShizuku-AxPlugin."

        local_items.append({
            "id": props.get("id") or slug,
            "name": name,
            "slug": slug,
            "author": author,
            "version": version,
            "installs": "",
            "downloadCount": 0,
            "size": format_size(zip_path.stat().st_size),
            "category": "axmanager-plugin",
            "categorySlug": "axmanager-plugin",
            "summary": summary,
            "thumbnail": None,
            "url": raw_url,
            "updatedAt": "",
        })

    print(f"[local] Scanned {len(local_items)} direct plugin ZIPs from plugins/")
    return local_items


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-pages", type=int, default=45)
    parser.add_argument("--delay", type=float, default=1.0)
    parser.add_argument(
        "--local-only",
        action="store_true",
        help="Skip scraping magiskmodule.com and only refresh local plugins/*.zip entries in plugins.json",
    )
    args = parser.parse_args()

    out_path = ROOT / "plugins.json"
    existing = load_existing(out_path)
    if args.local_only:
        scraped_items = [
            item for item in existing.values()
            if not str(item.get("url", "")).startswith(REPO_RAW_BASE)
        ]
        new_count = 0
        hit_rl = False
    else:
        scraped_items, new_count, hit_rl = scrape_category(
            "axmanager-plugin",
            existing,
            max_pages=args.max_pages,
            page_delay=args.delay,
        )
    local_items = scan_local_plugins()

    merged_items: list[dict] = []
    seen_urls: set[str] = set()
    for item in local_items + scraped_items:
        url = item.get("url", "")
        if url and url not in seen_urls:
            seen_urls.add(url)
            merged_items.append(item)

    if merged_items:
        out_path.write_text(json.dumps(merged_items, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    meta = {
        "category": "axmanager-plugin",
        "source": f"{BASE_URL}/category/axmanager-plugin",
        "local_direct_zips": len(local_items),
        "total_plugins": len(merged_items),
        "new_plugins_found": new_count,
        "rate_limited": hit_rl,
        "last_scan_utc": datetime.now(timezone.utc).isoformat(),
    }
    (ROOT / "sync_meta.json").write_text(json.dumps(meta, indent=2) + "\n", encoding="utf-8")
    print(f"Synced axmanager-plugin: local={len(local_items)}, total={len(merged_items)}, new={new_count}, rate_limited={hit_rl}")
    return TEMPFAIL_EXIT if hit_rl else 0


if __name__ == "__main__":
    sys.exit(main())
