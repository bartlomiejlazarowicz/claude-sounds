# Claude Code Sound Packs

Sound notifications for Claude Code hooks — hear your favorite game characters react to coding events.

**Cross-platform:** Windows, macOS, Linux

## Installed Packs

| Pack | Folder | Files | Source |
|------|--------|-------|--------|
| **Warcraft III: Orc Peon** (EN) | `peon/` | 24 mp3 | [Citedy/game-sounds](https://github.com/Citedy/game-sounds) + [myinstants.com](https://www.myinstants.com/en/search/?name=warcraft+peon) |
| **Warcraft III: Orc Peon** (PL) | `peon-pl/` | 16 wav | [PeonPing/og-packs/peon_pl](https://github.com/PeonPing/og-packs/tree/main/peon_pl) |
| **Warcraft III: Orc Grunt** (EN) | `wc3-grunt/` | 20 wav | [PeonPing/og-packs/wc3_grunt](https://github.com/PeonPing/og-packs/tree/main/wc3_grunt) |
| **StarCraft: Terran** (Adjutant + Marine + SCV) | `starcraft/` | 46 mp3 | [Citedy/game-sounds](https://github.com/Citedy/game-sounds) + [PeonPing/og-packs](https://github.com/PeonPing/og-packs) |
| **Command & Conquer / Red Alert 2** | `command-conquer/` | 31 mp3 | [Citedy/game-sounds](https://github.com/Citedy/game-sounds) + [PeonPing/og-packs](https://github.com/PeonPing/og-packs) |

**Total: 137 sound files across 5 packs**

## Quick Install (all platforms)

```bash
# Download all sound packs
bash install.sh

# Or if you already have them, just configure hooks (see below)
```

## Scripts

| Script | Platform | Description |
|--------|----------|-------------|
| **`peon-hook.py`** | All (macOS, Linux, Windows) | Python 3 cross-platform player |
| **`peon-hook.ps1`** | Windows only | PowerShell player (alternative) |
| **`install.sh`** | All (bash) | Downloads all 137 sound files |

## How to Switch Packs

Edit `ACTIVE_PACK` in `peon-hook.py` (or `$activePack` in `peon-hook.ps1` for Windows):

```python
ACTIVE_PACK = "peon"             # Warcraft III Peon (English) — default
ACTIVE_PACK = "peon-pl"          # Warcraft III Peon (Polski)
ACTIVE_PACK = "wc3-grunt"        # Warcraft III Grunt (English)
ACTIVE_PACK = "starcraft"        # StarCraft Terran
ACTIVE_PACK = "command-conquer"  # Command & Conquer / Red Alert
```

Then: `claude hooks reload` or restart Claude Code.

## Hook Configuration per OS

All hooks call the same script with a `--category` argument. Add the `"hooks"` block to `~/.claude/settings.json`.

### macOS

Audio player: `afplay` (built-in, handles MP3 + WAV)

```json
{
  "hooks": {
    "SessionStart": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c session-start", "timeout": 5000, "async": true }] }],
    "UserPromptSubmit": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c acknowledge", "timeout": 5000, "async": true }] }],
    "Stop": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c complete", "timeout": 5000, "async": true }] }],
    "PermissionRequest": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c permission", "timeout": 5000, "async": true }] }],
    "PostToolUseFailure": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c error", "timeout": 5000, "async": true }] }],
    "SubagentStop": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c subagent-done", "timeout": 5000, "async": true }] }],
    "PreCompact": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c compact", "timeout": 5000, "async": true }] }],
    "Notification": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c permission", "timeout": 5000, "async": true }] }]
  }
}
```

### Linux (Ubuntu / Debian)

Audio player priority: `mpv` → `ffplay` → `paplay` → `aplay`

```bash
# Install at least one audio player that supports MP3:
sudo apt install mpv          # recommended — lightweight, handles MP3 + WAV
# — or —
sudo apt install ffmpeg       # ffplay included
# For WAV-only packs (peon-pl, wc3-grunt), paplay/aplay work too:
sudo apt install pulseaudio-utils   # paplay
```

```json
{
  "hooks": {
    "SessionStart": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c session-start", "timeout": 5000, "async": true }] }],
    "UserPromptSubmit": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c acknowledge", "timeout": 5000, "async": true }] }],
    "Stop": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c complete", "timeout": 5000, "async": true }] }],
    "PermissionRequest": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c permission", "timeout": 5000, "async": true }] }],
    "PostToolUseFailure": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c error", "timeout": 5000, "async": true }] }],
    "SubagentStop": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c subagent-done", "timeout": 5000, "async": true }] }],
    "PreCompact": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c compact", "timeout": 5000, "async": true }] }],
    "Notification": [{ "hooks": [{ "type": "command", "command": "python3 ~/.claude/sounds/peon-hook.py -c permission", "timeout": 5000, "async": true }] }]
  }
}
```

### Windows

Two options — Python (cross-platform) or PowerShell (Windows-native):

**Option A: Python** (recommended if python3 is in PATH)
```json
{
  "hooks": {
    "SessionStart": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c session-start", "timeout": 5000, "async": true }] }],
    "UserPromptSubmit": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c acknowledge", "timeout": 5000, "async": true }] }],
    "Stop": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c complete", "timeout": 5000, "async": true }] }],
    "PermissionRequest": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c permission", "timeout": 5000, "async": true }] }],
    "PostToolUseFailure": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c error", "timeout": 5000, "async": true }] }],
    "SubagentStop": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c subagent-done", "timeout": 5000, "async": true }] }],
    "PreCompact": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c compact", "timeout": 5000, "async": true }] }],
    "Notification": [{ "hooks": [{ "type": "command", "command": "python3 %USERPROFILE%\\.claude\\sounds\\peon-hook.py -c permission", "timeout": 5000, "async": true }] }]
  }
}
```

**Option B: PowerShell** (no Python needed)
```json
{
  "hooks": {
    "SessionStart": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category session-start", "timeout": 5000, "async": true }] }],
    "UserPromptSubmit": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category acknowledge", "timeout": 5000, "async": true }] }],
    "Stop": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category complete", "timeout": 5000, "async": true }] }],
    "PermissionRequest": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category permission", "timeout": 5000, "async": true }] }],
    "PostToolUseFailure": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category error", "timeout": 5000, "async": true }] }],
    "SubagentStop": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category subagent-done", "timeout": 5000, "async": true }] }],
    "PreCompact": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category compact", "timeout": 5000, "async": true }] }],
    "Notification": [{ "hooks": [{ "type": "command", "command": "powershell -ExecutionPolicy Bypass -File C:\\Users\\Admin\\.claude\\sounds\\peon-hook.ps1 -Category permission", "timeout": 5000, "async": true }] }]
  }
}
```

> **Note:** Replace `C:\\Users\\Admin` with your actual home directory path if different.

## Audio Player Compatibility

| Player | Platform | MP3 | WAV | Install |
|--------|----------|-----|-----|---------|
| `afplay` | macOS | yes | yes | built-in |
| `mpv` | Linux | yes | yes | `sudo apt install mpv` |
| `ffplay` | Linux | yes | yes | `sudo apt install ffmpeg` |
| `paplay` | Linux | no | yes | `sudo apt install pulseaudio-utils` |
| `aplay` | Linux | no | yes | `sudo apt install alsa-utils` |
| PowerShell MediaPlayer | Windows | yes | yes | built-in |
| `winsound` | Windows | no | yes | built-in (Python) |

> **Tip:** On Linux, if you only use WAV packs (`peon-pl`, `wc3-grunt`), `paplay` is sufficient.
> For MP3 packs, install `mpv` (smallest footprint) or `ffmpeg`.

## Hook → Sound Mapping

| Hook Event | When it fires | Peon (EN) | StarCraft | C&C / Red Alert |
|---|---|---|---|---|
| **SessionStart** | Claude starts | "Ready to work!" | "Reporting for duty" | "New construction options" |
| **UserPromptSubmit** | You send a prompt | "Work work" / "Zug zug" | "Affirmative" / "Go go go!" | "Building..." / "Kirov reporting" |
| **Stop** | Claude finishes | "Work complete!" / "Jobs done!" | "All crews reporting" / "Job's finished" | "Construction complete" / "Mission accomplished" |
| **PermissionRequest** | Claude asks permission | "What now?" / "Waiting on you" | "Identify yourself" / "Orders, cap'n?" | "Incoming transmission" |
| **PostToolUseFailure** | A tool fails | "That was mistake!" | "Negative" / "Can't build there" | "Unable to comply" / "Low power" |
| **SubagentStop** | Subagent finishes | "Objective completed" | "Objective completed" | "Unit ready" / "Unit promoted" |
| **PreCompact** | Context filling up | "Something need doing?" | "Way behind schedule" | "Low power" / "Insufficient funds" |
| **Notification** | Notification sent | "What?" / "What need?" | "Receiving transmission" | "Incoming transmission" |

## Where to Get More Sounds

### Ready-Made CLI Tools (recommended for easy setup)

| Tool | Install | Description |
|------|---------|-------------|
| **[PeonPing](https://www.peonping.com/)** | `curl -fsSL peonping.com/install \| bash` | 160+ packs, 14 languages. StarCraft, Red Alert, Portal (GLaDOS), Dota 2, TF2, Zelda, Elder Scrolls. Auto-hooks into Claude Code. |
| **[game-sounds](https://github.com/Citedy/game-sounds)** | Claude Code plugin (marketplace) | 63 game packs, 552 sounds. Warcraft, StarCraft, C&C, Mario, Zelda, Metal Gear, Diablo, Street Fighter, and more. |
| **[claude-ding](https://github.com/frogr/claude-ding)** | `npm install -g claude-ding` | 6 themed presets: minimal, sci-fi, fantasy, retro, doom, nasa. |

### Sound File Repositories (DIY)

| Source | URL | What's There |
|--------|-----|-------------|
| **PeonPing/og-packs** | [github.com/PeonPing/og-packs](https://github.com/PeonPing/og-packs) | 57 packs: Warcraft (EN/PL/DE/FR/RU/CZ/ES), StarCraft (Marine, SCV, Kerrigan, Battlecruiser, Firebat, Medic), Red Alert 2, Portal GLaDOS, Dota 2 Axe, Duke Nukem, TF2 Engineer, Sopranos, Pulp Fiction |
| **Citedy/game-sounds** | [github.com/Citedy/game-sounds](https://github.com/Citedy/game-sounds) | 63 packs: warcraft, starcraft, command-conquer, diablo, doom, quake, mario, zelda, metal-gear-solid, final-fantasy, star-wars, star-trek, mortal-kombat, street-fighter, counter-strike, gta, simpsons, batman, indiana-jones, lord-of-the-rings, matrix, game-of-thrones, and more |
| **OpenPeon Registry** | [openpeon.com/packs](https://openpeon.com/packs) | Full pack catalog with audio previews, filterable by tag/language |
| **The Sounds Resource** | [sounds.spriters-resource.com](https://sounds.spriters-resource.com/pc_computer/warcraft3reignofchaos/asset/425494/) | 415 original WAV files from Warcraft III: Reign of Chaos (all Orc faction sounds) |
| **101 Soundboards** | [101soundboards.com](https://www.101soundboards.com/boards/10069-peon-sounds-warcraft-iii-reign-of-chaos) | Peon soundboard with individual downloads |
| **MyInstants** | [myinstants.com/search/?name=warcraft](https://www.myinstants.com/en/search/?name=warcraft) | Individual sound clips, direct MP3 downloads |

### How to Download from PeonPing/og-packs

Raw file URL pattern:
```
https://raw.githubusercontent.com/PeonPing/og-packs/main/{pack_name}/sounds/{filename}
```

Example — download StarCraft Kerrigan:
```bash
mkdir -p ~/.claude/sounds/kerrigan
BASE="https://raw.githubusercontent.com/PeonPing/og-packs/main/sc_kerrigan/sounds"
curl -L -o ~/.claude/sounds/kerrigan/ReadyForAction.mp3 "$BASE/ReadyForAction.mp3"
```

### Available PeonPing Packs (highlights)

**Warcraft III:**
`peon`, `peon_pl`, `peon_es`, `peon_fr`, `peon_cz`, `peon_de`, `peon_ru`, `peasant`, `peasant_cz`, `peasant_es`, `peasant_fr`, `peasant_ru`, `acolyte_de`, `acolyte_ru`, `murloc`, `wc3_brewmaster`, `wc3_farseer`, `wc3_grunt`, `wc3_knight`, `brewmaster_ru`

**StarCraft:**
`sc_marine`, `sc_scv`, `sc_kerrigan`, `sc_battlecruiser`, `sc_firebat`, `sc_medic`, `sc_tank`, `sc_vessel`, `sc_terran`

**Command & Conquer:**
`ra2_kirov`, `ra2_soviet_engineer`, `ra_soviet`

**Other Classics:**
`glados` (Portal), `tf2_engineer`, `dota2_axe`, `duke_nukem`, `hd2_helldiver` (Helldivers 2), `sheogorath` / `molag_bal` (Elder Scrolls), `ocarina_of_time` (Zelda), `aoe2` (Age of Empires II), `league_of_legends`, `cs16` (Counter-Strike 1.6)

## Adding a New Pack

1. Create a folder: `~/.claude/sounds/{pack-name}/`
2. Put MP3 or WAV files in it
3. Add a new `PACKS["{pack-name}"]` dict in `peon-hook.py` (or `$packs["{pack-name}"]` in `.ps1`)
4. Set `ACTIVE_PACK = "{pack-name}"` and reload hooks

## Polish Language Sounds (Polskie dźwięki)

Currently only **one** Polish pack exists in public repositories:

- **`peon_pl`** — Warcraft III Orc Peon, Polish dubbing (16 WAV files) from [PeonPing/og-packs](https://github.com/PeonPing/og-packs/tree/main/peon_pl)

No Polish packs exist for StarCraft or Command & Conquer. However, these games had Polish localizations — the voice files exist in the game data.

### How to Extract Polish Sounds Yourself

**Warcraft III (Reforged or Classic):**
1. Install [CascView](http://www.zezula.net/en/casc/main.html) or [Ladik's MPQ Editor](http://www.zezula.net/en/mpq/download.html)
2. Open Warcraft III game files (`.w3mod` or `.mpq` archives)
3. Navigate to `Sound\Units\Orc\Peon\` — each language has its own subfolder
4. Extract WAV files and place in `~/.claude/sounds/your-pack-name/`

**StarCraft (Remastered or Classic):**
1. Install [CascView](http://www.zezula.net/en/casc/main.html) for SC:R, or [MPQ Editor](http://www.zezula.net/en/mpq/download.html) for SC:BW
2. Open `starcraft.mpq` or the CASC data
3. Polish sounds in `sound\terran\` with `plPL` locale prefix
4. Extract and add to `~/.claude/sounds/starcraft-pl/`

**Command & Conquer (Remastered):**
1. Game files located in Steam install directory
2. Use [XCC Mixer](https://xhp.xwis.net/) to extract `.aud`/`.wav` voice files
3. Polish voiceover files in locale-specific directories

### Community Contributions

You can create and share Polish packs via OpenPeon:
1. Create a GitHub repo with `openpeon.json` + `sounds/` directory
2. Follow the [CESP spec](https://openpeon.com/create)
3. Register at [openpeon.com](https://openpeon.com) to make it available to everyone

## Licensing

Sound files sourced from community repositories under CC-BY-NC-4.0 and CC0 licenses.
Game audio is property of their respective publishers (Blizzard, EA/Westwood, Valve).
Used under fair use for personal notification purposes.
