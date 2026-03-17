#!/usr/bin/env bash
# Claude Code Sound Packs — Installer
# Downloads all sound packs and installs peon-hook.py
#
# Usage:
#   curl -fsSL <raw-url>/install.sh | bash
#   — or —
#   bash install.sh
#
# Supports: macOS, Linux, Windows (Git Bash / WSL)

set -euo pipefail

SOUNDS_DIR="$HOME/.claude/sounds"
CITEDY_BASE="https://raw.githubusercontent.com/Citedy/game-sounds/main/sounds"
PEONPING_BASE="https://raw.githubusercontent.com/PeonPing/og-packs/main"

echo "=== Claude Code Sound Packs Installer ==="
echo "Install directory: $SOUNDS_DIR"
echo ""

mkdir -p "$SOUNDS_DIR"/{peon,peon-pl,wc3-grunt,starcraft,command-conquer}

# --- Helper ---
dl() {
    local dir="$1" url="$2" file="$3"
    curl -sL -o "$SOUNDS_DIR/$dir/$file" "$url/$file"
}

# ============================================================
echo "[1/5] Downloading Warcraft III: Orc Peon (EN)..."
# ============================================================
B="$CITEDY_BASE/warcraft"
for cat_dir in \
    "session-start/ready-to-work.mp3" "session-start/something-need-doing.mp3" \
    "session-start/peasant-ready.mp3" "session-start/what-need.mp3" \
    "task-complete/work-complete.mp3" "task-complete/jobs-done.mp3" \
    "task-complete/objective-completed.mp3" "task-complete/tools-ready.mp3" \
    "task-acknowledge/work-work.mp3" "task-acknowledge/zug-zug.mp3" \
    "task-acknowledge/okie-dokie.mp3" "task-acknowledge/right-o.mp3" \
    "task-acknowledge/peasant-yes.mp3" "task-acknowledge/peasant-right.mp3" \
    "error/that-was-mistake.mp3" "error/never-mind.mp3" \
    "error/stop-poking-me.mp3" "error/peasant-angry.mp3" \
    "permission/what-now.mp3" "permission/what.mp3" \
    "permission/waiting-on-you.mp3" "permission/peasant-what.mp3"
do
    file=$(basename "$cat_dir")
    curl -sL -o "$SOUNDS_DIR/peon/$file" "$B/$cat_dir"
done
echo "  Done (22 files)"

# ============================================================
echo "[2/5] Downloading Warcraft III: Orc Peon (PL)..."
# ============================================================
B="$PEONPING_BASE/peon_pl/sounds"
for f in \
    PeonWhat1.wav PeonWhat2.wav PeonWhat3.wav \
    PeonYes1.wav PeonYes2.wav PeonYes3.wav PeonYes4.wav PeonYes5.wav \
    PeonAngry1.wav PeonAngry2.wav PeonAngry3.wav PeonAngry4.wav \
    PeonDeath.wav PeonWarcry1.wav PeonYesAttack1.wav PeonYesAttack2.wav
do
    curl -sL -o "$SOUNDS_DIR/peon-pl/$f" "$B/$f"
done
echo "  Done (16 files)"

# ============================================================
echo "[3/5] Downloading Warcraft III: Orc Grunt..."
# ============================================================
B="$PEONPING_BASE/wc3_grunt/sounds"
for f in \
    GruntAngry1.wav GruntAngry2.wav GruntAngry3.wav GruntAngry4.wav \
    GruntAngry5.wav GruntAngry6.wav GruntAngry7.wav GruntReady1.wav \
    GruntWarcry1.wav GruntWhat1.wav GruntWhat2.wav GruntWhat3.wav \
    GruntWhat4.wav GruntYes1.wav GruntYes2.wav GruntYes3.wav \
    GruntYes4.wav GruntYesAttack1.wav GruntYesAttack2.wav GruntYesAttack3.wav
do
    curl -sL -o "$SOUNDS_DIR/wc3-grunt/$f" "$B/$f"
done
echo "  Done (20 files)"

# ============================================================
echo "[4/5] Downloading StarCraft: Terran..."
# ============================================================
B="$CITEDY_BASE/starcraft"
for cat_dir in \
    "session-start/good-day-commander.mp3" "session-start/hailing-frequencies.mp3" \
    "session-start/im-ready.mp3" "session-start/reporting-for-duty.mp3" \
    "task-complete/all-crews-reporting.mp3" "task-complete/objective-completed.mp3" \
    "task-complete/tools-ready.mp3" "task-complete/got-a-job-to-do.mp3" \
    "task-acknowledge/affirmative.mp3" "task-acknowledge/engage.mp3" \
    "task-acknowledge/i-read-you.mp3" "task-acknowledge/make-it-happen.mp3" \
    "task-acknowledge/yes-commander.mp3" \
    "error/get-me-outta-here.mp3" "error/negative.mp3" \
    "error/not-so-fast.mp3" "error/way-behind-schedule.mp3" \
    "permission/identify-yourself.mp3" "permission/information.mp3" \
    "permission/receiving-transmission.mp3" "permission/what-now.mp3"
do
    file=$(basename "$cat_dir")
    curl -sL -o "$SOUNDS_DIR/starcraft/$file" "$B/$cat_dir"
done
# Marine + SCV from PeonPing
B_M="$PEONPING_BASE/sc_marine/sounds"
B_S="$PEONPING_BASE/sc_scv/sounds"
for f in GoGoGo LetsMove Outstanding RockAndRoll JackedUpAndGoodToGo \
         GimmeSomethingToShoot StandinBy Commander WeGottaMove GiveMeOrders YouWannaPieceOfMe; do
    lc=$(echo "$f" | tr '[:upper:]' '[:lower:]')
    curl -sL -o "$SOUNDS_DIR/starcraft/marine-${lc}.mp3" "$B_M/${f}.mp3"
done
for f in Affirmative GoodToGoSir IReadYou JobsFinished OrdersCapn OrdersReceived \
         ReportinForDuty RightAwaySir RogerThat YesSir CantBuildThere \
         SomethingsInTheWay NotReadinYou ComeAgainCapn; do
    lc=$(echo "$f" | tr '[:upper:]' '[:lower:]')
    curl -sL -o "$SOUNDS_DIR/starcraft/scv-${lc}.mp3" "$B_S/${f}.mp3"
done
echo "  Done (46 files)"

# ============================================================
echo "[5/5] Downloading Command & Conquer / Red Alert..."
# ============================================================
B="$CITEDY_BASE/command-conquer"
for cat_dir in \
    "session-start/hell-march.mp3" "session-start/new-construction-options.mp3" \
    "session-start/reinforcement-ready.mp3" \
    "task-complete/construction-complete.mp3" "task-complete/construction-complete-girl.mp3" \
    "task-complete/mission-accomplished.mp3" "task-complete/unit-promoted.mp3" \
    "task-complete/unit-ready.mp3" \
    "task-acknowledge/building.mp3" "task-acknowledge/building-male.mp3" \
    "task-acknowledge/kirov-reporting.mp3" "task-acknowledge/unit-prepare.mp3" \
    "error/alert-notification.mp3" "error/base-under-attack.mp3" \
    "error/cannot-deploy-girl.mp3" "error/cannot-deploy-here.mp3" \
    "error/low-power.mp3" "error/no-money.mp3" "error/unable-to-comply.mp3" \
    "error/unit-lost.mp3" "error/you-have-lost.mp3" \
    "permission/incoming-transmission.mp3" "permission/nuclear-launch.mp3"
do
    file=$(basename "$cat_dir")
    curl -sL -o "$SOUNDS_DIR/command-conquer/$file" "$B/$cat_dir"
done
# RA2 Soviet Engineer from PeonPing
B_RA="$PEONPING_BASE/ra2_soviet_engineer/sounds"
for f in CheckingDesigns Engineering ExaminingDiagrams GetMeOuttaHere \
         Information PowerUp ToolsReady YesCommander; do
    lc=$(echo "$f" | tr '[:upper:]' '[:lower:]')
    curl -sL -o "$SOUNDS_DIR/command-conquer/ra2-${lc}.mp3" "$B_RA/${f}.mp3"
done
echo "  Done (31 files)"

# ============================================================
echo ""
echo "=== Installation complete! ==="
echo ""
echo "Files installed to: $SOUNDS_DIR"
echo ""
echo "Total: $(find "$SOUNDS_DIR" -name '*.mp3' -o -name '*.wav' | wc -l | tr -d ' ') sound files"
echo ""

# --- Detect OS and show settings.json snippet ---
OS=$(uname -s)
case "$OS" in
    Darwin)
        PYTHON_CMD="python3"
        HOOK_PATH="\$HOME/.claude/sounds/peon-hook.py"
        ;;
    Linux)
        PYTHON_CMD="python3"
        HOOK_PATH="\$HOME/.claude/sounds/peon-hook.py"
        ;;
    *)
        PYTHON_CMD="python3"
        HOOK_PATH="~/.claude/sounds/peon-hook.py"
        ;;
esac

cat << 'SETTINGS'
Next step: Add hooks to ~/.claude/settings.json

Copy the "hooks" block from the SETTINGS section below,
or run: claude hooks reload (if you already have them configured)

See README.md in this directory for the full hooks configuration.
SETTINGS

echo ""
echo "To switch packs, edit ACTIVE_PACK in:"
echo "  $SOUNDS_DIR/peon-hook.py"
echo ""
echo "Ready to work!"
