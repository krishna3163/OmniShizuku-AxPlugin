#!/system/bin/sh
# Simple Performance (simple_perf) v10.3.8 — fixed for OmniShizuku Module Runner
# - Resolves AXERONXBIN fallback to $MODDIR/system/bin
# - Prevents 60s timeout (exit code 124) by running the watcher loop detached with a PID file
# - Supports topResumedActivity / ResumedActivity / mResumedActivity on Android 14–17

MODDIR="$(CDPATH= cd -- "${0%/*}" 2>/dev/null && pwd || echo "${0%/*}")"
export AXERONXBIN="${AXERONXBIN:-$MODDIR/system/bin}"
GAMES_FILE="$MODDIR/gamelist.txt"
PID_FILE="/data/local/tmp/simple_perf.pid"

if [ -f "$PID_FILE" ]; then
    OLD_PID="$(cat "$PID_FILE" 2>/dev/null)"
    case "$OLD_PID" in
        ''|*[!0-9]*) ;;
        *) kill "$OLD_PID" >/dev/null 2>&1 || true ;;
    esac
    rm -f "$PID_FILE" >/dev/null 2>&1 || true
fi

echo "[*] Running Simple Performance setup ($AXERONXBIN)..."
if [ -f "$AXERONXBIN/setup.sh" ]; then
    sh "$AXERONXBIN/setup.sh" >/dev/null 2>&1 || true
else
    echo "[!] setup.sh not found in $AXERONXBIN"
fi

cmd notification post -t SIMPLE "" "Starting up" >/dev/null 2>&1 || true

run_watcher() {
    LAST_STATE=""
    INTERVAL=5
    while true; do
        FG="$(dumpsys activity activities 2>/dev/null \
            | grep -E 'topResumedActivity|mResumedActivity|ResumedActivity' \
            | head -n 1 \
            | sed -n 's/.* \([a-zA-Z0-9._-]*\)\/.*/\1/p')"

        if [ -n "$FG" ] && [ -f "$GAMES_FILE" ] && grep -qx "$FG" "$GAMES_FILE" 2>/dev/null; then
            if [ "$LAST_STATE" != "game" ]; then
                sh "$AXERONXBIN/performance.sh" "$FG" >/dev/null 2>&1 || true
                LAST_STATE="game"
                INTERVAL=10
            fi
        else
            if [ "$LAST_STATE" != "normal" ]; then
                sh "$AXERONXBIN/reset.sh" >/dev/null 2>&1 || true
                LAST_STATE="normal"
                INTERVAL=5
            fi
        fi
        sleep "$INTERVAL"
    done
}

(
    echo $$ > "$PID_FILE" 2>/dev/null || true
    run_watcher
) </dev/null >/dev/null 2>&1 &

echo "[✓] Simple Performance watcher started in background (PID: $!)."
exit 0
