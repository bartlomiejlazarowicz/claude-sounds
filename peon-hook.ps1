# Claude Code Sound Hook — Multi-Pack Player
# Plays a random sound from the active pack based on hook category
# Usage: powershell -ExecutionPolicy Bypass -File peon-hook.ps1 -Category <name>
#
# To switch pack, edit the $activePack variable below.
# Available packs: peon, peon-pl, wc3-grunt, starcraft, command-conquer

param(
    [Parameter(Mandatory=$true)]
    [string]$Category
)

# ============================================================
#  ACTIVE PACK — change this to switch all sounds at once
# ============================================================
$activePack = "peon-pl"
# Options: "peon"             — Warcraft III Orc Peon (English)
#          "peon-pl"          — Warcraft III Orc Peon (Polski)
#          "starcraft"        — StarCraft Terran (Marine + SCV + Adjutant)
#          "wc3-grunt"        — Warcraft III Orc Grunt (English)
#          "command-conquer"  — Command & Conquer / Red Alert 2

$baseDir = "$env:USERPROFILE\.claude\sounds"

# ============================================================
#  SOUND MAPPINGS PER PACK
# ============================================================

$packs = @{}

# --- Warcraft III: Orc Peon (English) ---
$packs["peon"] = @{
    "session-start" = @("ready-to-work.mp3", "something-need-doing.mp3", "peasant-ready.mp3")
    "acknowledge"   = @("work-work.mp3", "zug-zug.mp3", "okie-dokie.mp3", "right-o.mp3", "peasant-yes.mp3")
    "complete"      = @("work-complete.mp3", "jobs-done.mp3")
    "error"         = @("that-was-mistake.mp3", "never-mind.mp3")
    "permission"    = @("what-now.mp3", "what.mp3", "waiting-on-you.mp3", "what-need.mp3")
    "annoyed"       = @("stop-poking-me.mp3", "peasant-angry.mp3")
    "subagent-done" = @("objective-completed.mp3", "tools-ready.mp3", "peasant-right.mp3")
    "compact"       = @("something-need-doing.mp3", "what-need.mp3")
}

# --- Warcraft III: Orc Peon (Polski) ---
# WAV files — WPF MediaPlayer handles WAV natively
$packs["peon-pl"] = @{
    "session-start" = @("PeonWhat1.wav", "PeonWhat2.wav", "PeonWhat3.wav")
    "acknowledge"   = @("PeonYes1.wav", "PeonYes2.wav", "PeonYes3.wav", "PeonYes4.wav", "PeonYes5.wav")
    "complete"      = @("PeonWarcry1.wav", "PeonYes1.wav")
    "error"         = @("PeonAngry1.wav", "PeonAngry2.wav", "PeonAngry3.wav", "PeonAngry4.wav")
    "permission"    = @("PeonWhat1.wav", "PeonWhat2.wav", "PeonWhat3.wav")
    "annoyed"       = @("PeonAngry3.wav", "PeonAngry4.wav")
    "subagent-done" = @("PeonYesAttack1.wav", "PeonYesAttack2.wav")
    "compact"       = @("PeonDeath.wav", "PeonAngry1.wav")
}

# --- Warcraft III: Orc Grunt (English) ---
# Deep voice warrior — "My life for the Horde!"
$packs["wc3-grunt"] = @{
    "session-start" = @("GruntReady1.wav", "GruntWhat1.wav", "GruntWhat2.wav")
    "acknowledge"   = @("GruntYes1.wav", "GruntYes2.wav", "GruntYes3.wav", "GruntYes4.wav")
    "complete"      = @("GruntWarcry1.wav", "GruntYes1.wav")
    "error"         = @("GruntAngry1.wav", "GruntAngry2.wav", "GruntAngry3.wav", "GruntAngry4.wav", "GruntAngry5.wav")
    "permission"    = @("GruntWhat1.wav", "GruntWhat2.wav", "GruntWhat3.wav", "GruntWhat4.wav")
    "annoyed"       = @("GruntAngry5.wav", "GruntAngry6.wav", "GruntAngry7.wav")
    "subagent-done" = @("GruntYesAttack1.wav", "GruntYesAttack2.wav", "GruntYesAttack3.wav")
    "compact"       = @("GruntAngry1.wav", "GruntAngry2.wav")
}

# --- StarCraft: Terran (Adjutant + Marine + SCV) ---
$packs["starcraft"] = @{
    "session-start" = @(
        "good-day-commander.mp3", "reporting-for-duty.mp3", "im-ready.mp3", "hailing-frequencies.mp3",
        "scv-reportinforduty.mp3", "marine-youwannapieceofme.mp3"
    )
    "acknowledge"   = @(
        "affirmative.mp3", "engage.mp3", "i-read-you.mp3", "make-it-happen.mp3", "yes-commander.mp3",
        "marine-gogogo.mp3", "marine-letsmove.mp3", "marine-rockandroll.mp3",
        "scv-affirmative.mp3", "scv-rogerthat.mp3", "scv-rightawaysir.mp3", "scv-yessir.mp3"
    )
    "complete"      = @(
        "all-crews-reporting.mp3", "objective-completed.mp3", "tools-ready.mp3",
        "marine-jackedupandgoodtogo.mp3", "marine-outstanding.mp3",
        "scv-jobsfinished.mp3", "scv-goodtogosir.mp3"
    )
    "error"         = @(
        "get-me-outta-here.mp3", "negative.mp3", "not-so-fast.mp3", "way-behind-schedule.mp3",
        "scv-cantbuildthere.mp3", "scv-somethingsintheway.mp3", "scv-notreadinyou.mp3"
    )
    "permission"    = @(
        "identify-yourself.mp3", "information.mp3", "receiving-transmission.mp3", "what-now.mp3",
        "marine-standinby.mp3", "marine-commander.mp3", "marine-givemeorders.mp3",
        "scv-orderscapn.mp3", "scv-comeagaincapn.mp3"
    )
    "annoyed"       = @("marine-wegottamove.mp3", "marine-gimmesomethingtoshoot.mp3")
    "subagent-done" = @("objective-completed.mp3", "scv-ordersreceived.mp3", "scv-ireadyou.mp3")
    "compact"       = @("way-behind-schedule.mp3", "marine-wegottamove.mp3")
}

# --- Command & Conquer / Red Alert ---
$packs["command-conquer"] = @{
    "session-start" = @(
        "new-construction-options.mp3", "reinforcement-ready.mp3",
        "ra2-toolsready.mp3", "ra2-yescommander.mp3", "ra2-engineering.mp3"
    )
    "acknowledge"   = @(
        "building.mp3", "building-male.mp3", "kirov-reporting.mp3", "unit-prepare.mp3",
        "ra2-powerup.mp3", "ra2-checkingdesigns.mp3", "ra2-examiningdiagrams.mp3"
    )
    "complete"      = @(
        "construction-complete.mp3", "construction-complete-girl.mp3",
        "mission-accomplished.mp3", "unit-ready.mp3", "unit-promoted.mp3"
    )
    "error"         = @(
        "unable-to-comply.mp3", "cannot-deploy-here.mp3", "cannot-deploy-girl.mp3",
        "low-power.mp3", "no-money.mp3", "unit-lost.mp3", "base-under-attack.mp3",
        "ra2-getmeouttahere.mp3"
    )
    "permission"    = @(
        "incoming-transmission.mp3", "alert-notification.mp3",
        "ra2-information.mp3"
    )
    "annoyed"       = @("you-have-lost.mp3", "nuclear-launch.mp3")
    "subagent-done" = @("unit-ready.mp3", "unit-promoted.mp3", "ra2-engineering.mp3")
    "compact"       = @("low-power.mp3", "no-money.mp3")
}

# ============================================================
#  PLAYER LOGIC
# ============================================================

if (-not $packs.ContainsKey($activePack)) {
    exit 0
}

$packSounds = $packs[$activePack]

if (-not $packSounds.ContainsKey($Category)) {
    exit 0
}

$options = $packSounds[$Category]
$pick = $options | Get-Random
$soundDir = Join-Path $baseDir $activePack
$filePath = Join-Path $soundDir $pick

if (Test-Path $filePath) {
    Add-Type -AssemblyName presentationCore
    $player = New-Object System.Windows.Media.MediaPlayer
    $player.Open([Uri]::new($filePath))
    $player.Play()
    Start-Sleep -Seconds 4
}
