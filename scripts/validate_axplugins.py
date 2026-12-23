#!/usr/bin/env python3
"""
Validate AxManager plugin ZIPs in plugins/ against OmniShizuku's compatibility rules
(AxBridgeProtocol + AdbModuleManager) before installation or PR merge.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent.parent
AXERON_SERVER_VERSION = 30000
AXERON_ID_RE = re.compile(r"^[a-zA-Z][a-zA-Z0-9._-]+$")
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

ROOT_ONLY_PATTERNS = (
    (re.compile(r"(^|\s)(su\s+-c|su\s+0\b)", re.MULTILINE), "Calls `su` (requires root)"),
    (re.compile(r"/data/adb/(magisk|ksu|ap)\b"), "References root manager path (/data/adb/magisk|ksu|ap)"),
    (re.compile(r"\bmagiskpolicy\b"), "Uses magiskpolicy (root-only)"),
    (re.compile(r"/data/adb/axeron\b"), "Hardcodes /data/adb/axeron (unreachable from uid 2000 shell)"),
)


def parse_module_prop(text: str) -> dict[str, str]:
    props: dict[str, str] = {}
    for line in text.splitlines():
        line = line.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        props[k.strip()] = v.strip()
    return props


def check_shell_syntax(script_bytes: bytes) -> str | None:
    normalized = script_bytes.lstrip(b"\xef\xbb\xbf").replace(b"\r\n", b"\n").replace(b"\r", b"\n")
    with tempfile.NamedTemporaryFile(suffix=".sh", delete=True) as tmp:
        tmp.write(normalized)
        tmp.flush()
        proc = subprocess.run(
            ["sh", "-n", tmp.name],
            capture_output=True,
            text=True,
            timeout=10,
        )
        if proc.returncode != 0:
            err = (proc.stderr or proc.stdout or "syntax error").strip().splitlines()
            return err[-1] if err else "shell syntax error"
    return None


def validate_zip(zip_path: Path) -> dict:
    rel = zip_path.relative_to(ROOT).as_posix()
    errors: list[str] = []
    warnings: list[str] = []

    if any(m in zip_path.name.lower() for m in SKIP_ZIP_MARKERS):
        return {
            "path": rel,
            "name": zip_path.stem,
            "id": "",
            "version": "",
            "status": "SKIP",
            "errors": [],
            "warnings": ["Skipped non-plugin bundle/log archive"],
        }

    try:
        zf = zipfile.ZipFile(zip_path, "r")
    except Exception as exc:
        return {
            "path": rel,
            "name": zip_path.stem,
            "id": "",
            "version": "",
            "status": "FAIL",
            "errors": [f"Corrupt or unreadable ZIP: {exc}"],
            "warnings": [],
        }

    with zf:
        try:
            bad_member = zf.testzip()
            if bad_member is not None:
                errors.append(f"CRC error in ZIP entry: {bad_member}")
        except Exception as exc:
            errors.append(f"Password-protected or unreadable ZIP: {exc}")
            return {
                "path": rel,
                "name": zip_path.stem,
                "id": "",
                "version": "",
                "status": "FAIL",
                "errors": errors,
                "warnings": warnings,
            }

        names = zf.namelist()
        for member in names:
            clean = member.replace("\\", "/")
            if clean.startswith("/") or ".." in clean.split("/"):
                errors.append(f"Unsafe ZIP path traversal entry: {member}")
                break

        prop_candidates = [
            n for n in names
            if n == "module.prop" or (n.count("/") == 1 and n.endswith("/module.prop"))
        ]
        props: dict[str, str] = {}
        prefix = ""
        if not prop_candidates:
            errors.append("Missing module.prop")
        else:
            prop_name = "module.prop" if "module.prop" in prop_candidates else sorted(prop_candidates)[0]
            if "/" in prop_name:
                prefix = prop_name.split("/", 1)[0] + "/"
            try:
                prop_text = zf.read(prop_name).decode("utf-8", errors="replace")
                props = parse_module_prop(prop_text)
            except Exception as exc:
                errors.append(f"Cannot read {prop_name}: {exc}")

        mod_id = props.get("id", "").strip()
        mod_name = props.get("name", "").strip() or zip_path.stem
        mod_version = props.get("version", "").strip()

        if prop_candidates:
            if not mod_id or not AXERON_ID_RE.match(mod_id) or ".." in mod_id:
                errors.append(f"Invalid id '{mod_id}' (must match ^[a-zA-Z][a-zA-Z0-9._-]+$)")
            ax_ver_raw = props.get("axeronPlugin", "").strip()
            if not ax_ver_raw:
                warnings.append("Missing 'axeronPlugin' version in module.prop (AxManager strict check)")
            else:
                try:
                    ax_ver = int(ax_ver_raw)
                    if ax_ver <= 0:
                        errors.append(f"Invalid axeronPlugin={ax_ver} (must be > 0)")
                    elif ax_ver > AXERON_SERVER_VERSION:
                        errors.append(
                            f"Requires axeronPlugin={ax_ver} > host {AXERON_SERVER_VERSION}"
                        )
                except ValueError:
                    errors.append(f"Non-integer axeronPlugin='{ax_ver_raw}'")

        rel_names = {
            (n[len(prefix):] if prefix and n.startswith(prefix) else n)
            for n in names
            if not n.endswith("/")
        }

        has_entrypoint = any(
            ep in rel_names
            for ep in ("action.sh", "service.sh", "customize.sh", "webroot/index.html")
        )
        if not has_entrypoint:
            warnings.append("No action.sh, service.sh, customize.sh, or webroot/index.html found")

        if "system.prop" in rel_names:
            warnings.append("Contains system.prop (ignored in unrooted Shizuku/ADB mode)")
        if "post-fs-data.sh" in rel_names:
            warnings.append("Contains post-fs-data.sh (not executed in unrooted Shizuku/ADB mode)")
        if any(n.startswith("system/") for n in rel_names):
            warnings.append("Contains system/ overlay files (systemless mount unsupported without root)")

        for member in names:
            if member.endswith(".sh"):
                try:
                    raw_sh = zf.read(member)
                except Exception as exc:
                    errors.append(f"Cannot read {member}: {exc}")
                    continue
                syntax_err = check_shell_syntax(raw_sh)
                if syntax_err:
                    warnings.append(f"sh -n warning in {member}: {syntax_err}")
                text_sh = raw_sh.decode("utf-8", errors="replace")
                for pattern, desc in ROOT_ONLY_PATTERNS:
                    if pattern.search(text_sh):
                        warnings.append(f"{member}: {desc}")

    status = "FAIL" if errors else ("WARN" if warnings else "PASS")
    return {
        "path": rel,
        "name": mod_name,
        "id": mod_id,
        "version": mod_version,
        "status": status,
        "errors": errors,
        "warnings": warnings,
    }


def write_reports(results: list[dict], md_path: Path, json_path: Path) -> None:
    counts = {
        "PASS": sum(1 for r in results if r["status"] == "PASS"),
        "WARN": sum(1 for r in results if r["status"] == "WARN"),
        "FAIL": sum(1 for r in results if r["status"] == "FAIL"),
        "SKIP": sum(1 for r in results if r["status"] == "SKIP"),
    }
    json_path.write_text(
        json.dumps({"summary": counts, "plugins": results}, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )

    lines = [
        "# OmniShizuku AxPlugin Compatibility Report",
        "",
        f"- **PASS (ready for 1-click install):** {counts['PASS']}",
        f"- **WARN (installable with caveats):** {counts['WARN']}",
        f"- **FAIL (will not work / blocked):** {counts['FAIL']}",
        f"- **SKIP (non-plugin bundle/log):** {counts['SKIP']}",
        "",
    ]

    failing = [r for r in results if r["status"] == "FAIL"]
    if failing:
        lines.extend([
            "## Failed Plugins",
            "",
            "| Plugin | ID | Path | Errors |",
            "|---|---|---|---|",
        ])
        for r in failing:
            errs = "; ".join(r["errors"])
            lines.append(f"| {r['name']} | `{r['id']}` | `{r['path']}` | {errs} |")
        lines.append("")

    warning_items = [r for r in results if r["status"] == "WARN"]
    if warning_items:
        lines.extend([
            f"## Plugins With Warnings ({len(warning_items)})",
            "",
            "| Plugin | ID | Warnings |",
            "|---|---|---|",
        ])
        for r in warning_items[:100]:
            warns = "; ".join(r["warnings"][:3])
            lines.append(f"| {r['name']} | `{r['id']}` | {warns} |")
        if len(warning_items) > 100:
            lines.append(f"\n_...and {len(warning_items) - 100} more warnings in `compatibility_report.json`._")
        lines.append("")

    md_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--files", nargs="*", help="Specific zip paths (relative to repo root) to validate")
    parser.add_argument("--fail-on-error", action="store_true", help="Exit 1 if any validated plugin fails")
    parser.add_argument("--report-md", default="compatibility_report.md")
    parser.add_argument("--report-json", default="compatibility_report.json")
    args = parser.parse_args()

    if args.files:
        targets = [
            (ROOT / f).resolve()
            for f in args.files
            if f.lower().endswith(".zip") and (ROOT / f).is_file()
        ]
    else:
        plugins_dir = ROOT / "plugins"
        targets = sorted(plugins_dir.rglob("*.zip"), key=lambda p: p.as_posix().lower()) if plugins_dir.is_dir() else []

    results = [validate_zip(p) for p in targets]
    write_reports(results, ROOT / args.report_md, ROOT / args.report_json)

    counts = {s: sum(1 for r in results if r["status"] == s) for s in ("PASS", "WARN", "FAIL", "SKIP")}
    print(f"Validated {len(results)} plugin(s): PASS={counts['PASS']} WARN={counts['WARN']} FAIL={counts['FAIL']} SKIP={counts['SKIP']}")

    if args.fail_on_error and counts["FAIL"] > 0:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
