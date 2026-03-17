#!/usr/bin/env python3
"""
Claude Code Sound Hook — Multi-Pack Player (Cross-Platform)
Plays a random sound from the active pack based on hook category.

Works on: Windows, macOS, Linux
Usage:    python3 peon-hook.py --category <name>

To switch pack, edit ACTIVE_PACK below.
Available: peon, peon-pl, wc3-grunt, starcraft, command-conquer
"""

import sys
import os
import random
import platform
import subprocess
import argparse
from pathlib import Path

# ============================================================
#  ACTIVE PACK — change this to switch all sounds at once
# ============================================================
ACTIVE_PACK = "peon-pl"
# Options: "peon"             — Warcraft III Orc Peon (English)
#          "peon-pl"          — Warcraft III Orc Peon (Polski)
#          "wc3-grunt"        — Warcraft III Orc Grunt (English)
#          "starcraft"        — StarCraft Terran (Marine + SCV + Adjutant)
#          "command-conquer"  — Command & Conquer / Red Alert 2


# ============================================================
#  SOUND MAPPINGS PER PACK
# ============================================================

PACKS = {
    # --- Warcraft III: Orc Peon (English) ---
    "peon": {
        "session-start": ["ready-to-work.mp3", "something-need-doing.mp3", "peasant-ready.mp3"],
        "acknowledge":   ["work-work.mp3", "zug-zug.mp3", "okie-dokie.mp3", "right-o.mp3", "peasant-yes.mp3"],
        "complete":      ["work-complete.mp3", "jobs-done.mp3"],
        "error":         ["that-was-mistake.mp3", "never-mind.mp3"],
        "permission":    ["what-now.mp3", "what.mp3", "waiting-on-you.mp3", "what-need.mp3"],
        "annoyed":       ["stop-poking-me.mp3", "peasant-angry.mp3"],
        "subagent-done": ["objective-completed.mp3", "tools-ready.mp3", "peasant-right.mp3"],
        "compact":       ["something-need-doing.mp3", "what-need.mp3"],
    },

    # --- Warcraft III: Orc Peon (Polski) ---
    "peon-pl": {
        "session-start": ["PeonWhat1.wav", "PeonWhat2.wav", "PeonWhat3.wav"],
        "acknowledge":   ["PeonYes1.wav", "PeonYes2.wav", "PeonYes3.wav", "PeonYes4.wav", "PeonYes5.wav"],
        "complete":      ["PeonWarcry1.wav", "PeonYes1.wav"],
        "error":         ["PeonAngry1.wav", "PeonAngry2.wav", "PeonAngry3.wav", "PeonAngry4.wav"],
        "permission":    ["PeonWhat1.wav", "PeonWhat2.wav", "PeonWhat3.wav"],
        "annoyed":       ["PeonAngry3.wav", "PeonAngry4.wav"],
        "subagent-done": ["PeonYesAttack1.wav", "PeonYesAttack2.wav"],
        "compact":       ["PeonDeath.wav", "PeonAngry1.wav"],
    },

    # --- Warcraft III: Orc Grunt (English) ---
    "wc3-grunt": {
        "session-start": ["GruntReady1.wav", "GruntWhat1.wav", "GruntWhat2.wav"],
        "acknowledge":   ["GruntYes1.wav", "GruntYes2.wav", "GruntYes3.wav", "GruntYes4.wav"],
        "complete":      ["GruntWarcry1.wav", "GruntYes1.wav"],
        "error":         ["GruntAngry1.wav", "GruntAngry2.wav", "GruntAngry3.wav", "GruntAngry4.wav", "GruntAngry5.wav"],
        "permission":    ["GruntWhat1.wav", "GruntWhat2.wav", "GruntWhat3.wav", "GruntWhat4.wav"],
        "annoyed":       ["GruntAngry5.wav", "GruntAngry6.wav", "GruntAngry7.wav"],
        "subagent-done": ["GruntYesAttack1.wav", "GruntYesAttack2.wav", "GruntYesAttack3.wav"],
        "compact":       ["GruntAngry1.wav", "GruntAngry2.wav"],
    },

    # --- StarCraft: Terran (Adjutant + Marine + SCV) ---
    "starcraft": {
        "session-start": [
            "good-day-commander.mp3", "reporting-for-duty.mp3", "im-ready.mp3", "hailing-frequencies.mp3",
            "scv-reportinforduty.mp3", "marine-youwannapieceofme.mp3",
        ],
        "acknowledge": [
            "affirmative.mp3", "engage.mp3", "i-read-you.mp3", "make-it-happen.mp3", "yes-commander.mp3",
            "marine-gogogo.mp3", "marine-letsmove.mp3", "marine-rockandroll.mp3",
            "scv-affirmative.mp3", "scv-rogerthat.mp3", "scv-rightawaysir.mp3", "scv-yessir.mp3",
        ],
        "complete": [
            "all-crews-reporting.mp3", "objective-completed.mp3", "tools-ready.mp3",
            "marine-jackedupandgoodtogo.mp3", "marine-outstanding.mp3",
            "scv-jobsfinished.mp3", "scv-goodtogosir.mp3",
        ],
        "error": [
            "get-me-outta-here.mp3", "negative.mp3", "not-so-fast.mp3", "way-behind-schedule.mp3",
            "scv-cantbuildthere.mp3", "scv-somethingsintheway.mp3", "scv-notreadinyou.mp3",
        ],
        "permission": [
            "identify-yourself.mp3", "information.mp3", "receiving-transmission.mp3", "what-now.mp3",
            "marine-standinby.mp3", "marine-commander.mp3", "marine-givemeorders.mp3",
            "scv-orderscapn.mp3", "scv-comeagaincapn.mp3",
        ],
        "annoyed":       ["marine-wegottamove.mp3", "marine-gimmesomethingtoshoot.mp3"],
        "subagent-done": ["objective-completed.mp3", "scv-ordersreceived.mp3", "scv-ireadyou.mp3"],
        "compact":       ["way-behind-schedule.mp3", "marine-wegottamove.mp3"],
    },

    # --- Command & Conquer / Red Alert ---
    "command-conquer": {
        "session-start": [
            "new-construction-options.mp3", "reinforcement-ready.mp3",
            "ra2-toolsready.mp3", "ra2-yescommander.mp3", "ra2-engineering.mp3",
        ],
        "acknowledge": [
            "building.mp3", "building-male.mp3", "kirov-reporting.mp3", "unit-prepare.mp3",
            "ra2-powerup.mp3", "ra2-checkingdesigns.mp3", "ra2-examiningdiagrams.mp3",
        ],
        "complete": [
            "construction-complete.mp3", "construction-complete-girl.mp3",
            "mission-accomplished.mp3", "unit-ready.mp3", "unit-promoted.mp3",
        ],
        "error": [
            "unable-to-comply.mp3", "cannot-deploy-here.mp3", "cannot-deploy-girl.mp3",
            "low-power.mp3", "no-money.mp3", "unit-lost.mp3", "base-under-attack.mp3",
            "ra2-getmeouttahere.mp3",
        ],
        "permission": [
            "incoming-transmission.mp3", "alert-notification.mp3",
            "ra2-information.mp3",
        ],
        "annoyed":       ["you-have-lost.mp3", "nuclear-launch.mp3"],
        "subagent-done": ["unit-ready.mp3", "unit-promoted.mp3", "ra2-engineering.mp3"],
        "compact":       ["low-power.mp3", "no-money.mp3"],
    },
}


# ============================================================
#  CROSS-PLATFORM AUDIO PLAYER
# ============================================================

def get_sounds_dir():
    """Return ~/.claude/sounds/ resolved for each OS."""
    return Path.home() / ".claude" / "sounds"


def play_sound(file_path):
    """
    Play a sound file using the platform's native player.
      - macOS:   afplay (built-in, supports WAV + MP3)
      - Linux:   tries mpv → ffplay → paplay/aplay (WAV only) in order
      - Windows: winsound (WAV) or PowerShell MediaPlayer (MP3)
    """
    if not file_path.exists():
        return

    system = platform.system()
    path_str = str(file_path)
    is_mp3 = path_str.lower().endswith(".mp3")

    try:
        if system == "Darwin":
            # macOS: afplay handles WAV and MP3 natively
            subprocess.Popen(
                ["afplay", path_str],
                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                start_new_session=True,
            )

        elif system == "Linux":
            # Linux: try players in preference order
            # mpv and ffplay handle both MP3 and WAV
            # paplay (PulseAudio) and aplay (ALSA) handle WAV only
            players = [
                (["mpv", "--no-video", "--really-quiet", path_str], True),
                (["ffplay", "-nodisp", "-autoexit", "-loglevel", "quiet", path_str], True),
                (["paplay", path_str], False),   # WAV only
                (["aplay", "-q", path_str], False),  # WAV only
            ]
            for cmd, supports_mp3 in players:
                if is_mp3 and not supports_mp3:
                    continue
                if _command_exists(cmd[0]):
                    subprocess.Popen(
                        cmd,
                        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                        start_new_session=True,
                    )
                    return
            # No player found — fail silently

        elif system == "Windows":
            if is_mp3:
                # PowerShell WPF MediaPlayer for MP3 files
                ps_script = (
                    f"Add-Type -AssemblyName presentationCore;"
                    f"$p = New-Object System.Windows.Media.MediaPlayer;"
                    f"$p.Open([Uri]::new('{path_str}'));"
                    f"$p.Play();"
                    f"Start-Sleep -Seconds 4"
                )
                subprocess.Popen(
                    ["powershell", "-ExecutionPolicy", "Bypass", "-Command", ps_script],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                    creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
                )
            else:
                # winsound for WAV files (fast, no subprocess)
                try:
                    import winsound
                    winsound.PlaySound(
                        path_str,
                        winsound.SND_FILENAME | winsound.SND_NODEFAULT | winsound.SND_ASYNC,
                    )
                except Exception:
                    pass

    except (FileNotFoundError, OSError):
        pass


def _command_exists(name):
    """Check if a command is available on PATH (Linux/macOS)."""
    try:
        subprocess.run(
            ["which", name],
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            check=True,
        )
        return True
    except (subprocess.CalledProcessError, FileNotFoundError):
        return False


# ============================================================
#  MAIN
# ============================================================

def main():
    parser = argparse.ArgumentParser(description="Claude Code Sound Hook — Multi-Pack Player")
    parser.add_argument("-c", "--category", required=True, help="Sound category to play")
    args = parser.parse_args()

    # Read and discard stdin (Claude sends JSON hook data)
    try:
        sys.stdin.read()
    except Exception:
        pass

    pack = PACKS.get(ACTIVE_PACK)
    if not pack:
        sys.exit(0)

    sounds = pack.get(args.category)
    if not sounds:
        sys.exit(0)

    pick = random.choice(sounds)
    sound_dir = get_sounds_dir() / ACTIVE_PACK
    file_path = sound_dir / pick

    play_sound(file_path)
    sys.exit(0)


if __name__ == "__main__":
    main()
