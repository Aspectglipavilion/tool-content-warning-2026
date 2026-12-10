# Content Warning Tool

Content Warning tool, 2026. What this page tracks: Monster List, Camera Notes, Extract Timer.

`content-warning` `co-op` `horror` `multiplayer` `gaming` `cooperative` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki`

<p align="center"><a href="https://github.com/ruththomask055/tool-content-warning-2026/releases/latest"><img alt="Get the notes — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/ruththomask055/tool-content-warning-2026/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![Content Warning preview](preview.png)

*Preview · Content Warning · 2026*


> Content Warning on Windows, macOS and Linux, 2026. Notes, presets and a short guide.

One link on the page: the Download button at the top. Mark cwyk.

Lower down: functions, the disclaimer, the notes, then sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | This write-up on Content Warning is not a studio post. Names and marks stay with their owners. |
| Text only | The folder holds a write-up and examples. No installer comes with the page. |
| No accounts | This write-up never asks you to sign in. No session is stored. |
| Rules | Content Warning has its own rules, and this page does not replace them. Hosting rules sit beside the game rules. |
| Examples | Table values are illustrations. They are not a promise about the live game. |


## Functions

What this Content Warning page tracks: Monster List, Camera Notes, Extract Timer.

| Function | Note |
|---|---|
| **Monster List** | Monster and film objective notes. |
| **Camera Notes** | Camera and light loadout. |
| **Extract Timer** | Extract and oxygen checklist. |

<details>
<summary><strong>Monster List</strong></summary>

Monster and film objective notes.

</details>

<details>
<summary><strong>Camera Notes</strong></summary>

Camera and light loadout.

</details>

<details>
<summary><strong>Extract Timer</strong></summary>

Extract and oxygen checklist.

</details>

Content Warning is a co-op game about filming monsters with friends and getting back to the surface alive, and this Tool is built around the notes that run needs.

It is a cross-platform notes companion for windows, macOS and linux players, updated in 2026, and it focuses on three things: the Monster List, Camera Notes and the Extract Timer.

Everything below is text and example settings only, written for Content Warning and nothing else.

## Monster List

The Monster List is the memory of the Tool for every creature the crew has met in Content Warning.

Each entry holds a name, a short behavior note and a danger rating, so a team can look up what chased them last run before dropping into a new one.

Example settings: entry name "Ceiling Crawler", behavior "drops from above in dark rooms", danger "high", and a quiet flag for monsters that only react to sound.

The Monster List grows run by run and stays readable for all four players.

## Camera Notes

Camera Notes records what the crew learned about filming in Content Warning. Each note covers a monster, the shot that worked, the lens or distance used and whether the footage was rated valuable.

Example settings: subject "Giant Worm", shot "side angle at mid distance", result "high value", and a reminder to keep the camera charged before the next encounter.

Camera Notes is where good footage habits survive between sessions on windows, macOS and linux.

## Extract Timer

The Extract Timer is the planning side of the Tool for Content Warning. It tracks how long the crew has been inside, how much time is left before the shuttle window and who is carrying the most valuable footage.

Example settings: run length "ten minutes", warning at "two minutes left", and a callout when the team should start moving back. The Extract Timer keeps the group honest about when to stop filming and leave.

## Using the Tool Together

All three parts of the Tool feed each other in Content Warning. A new Monster List entry often comes from a Camera Notes success, and the Extract Timer decides when those notes get used.

The Tool is updated for 2026 and stays a set of notes and example settings for windows, macOS and linux players, not a replacement for the game itself.

## Notes on Scope

This page describes the Content Warning Tool as documentation only: the Monster List, Camera Notes and Extract Timer are described with sample values so a crew can set up their own notes.

There is nothing to run or install here, and the text is meant to be read alongside the game on windows, macOS or linux.

## Words people use for Content Warning

The page stays on Content Warning even when the query is short.

- Content Warning notes
- sample preset for Content Warning

What the words point at: Monster List, Camera Notes, Extract Timer.

## Code and configs

### Profile

```json
{
  "repo": "tool-content-warning-2026",
  "build": "gyc2-ad0e4b",
  "channel": "nightly",
  "game": "Content Warning",
  "overlay": {
    "hotkey": "F6",
    "scale": 1.10,
    "opacity": 0.74,
    "tick_ms": 13
  },
  "modules": {
    "monster_list": {"enabled": true, "weight": 3},
    "camera_notes": {"enabled": true, "weight": 5},
    "extract_timer": {"enabled": false, "weight": 2},
    "outline": {"enabled": false, "weight": 7}
  },
  "local_api": "http://127.0.0.1:47176/status"
}
```

### Notes

```python
# configs/load_profile.py  — build gyc2-ad0e4b
import json
from pathlib import Path

PROFILE = Path("configs") / "tool-content-warning-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"monster_list", "camera_notes", "extract_timer"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Content Warning nightly", profile.get("build", "gyc2-ad0e4b"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; tool-content-warning-2026.ini  — do not commit local overrides
[overlay]
hotkey=F6
scale=1.10
opacity=0.74
tick_ms=13

[safety]
read_only=true
writes_game_files=false
client_version_pin=2.27.8

[notes]
build=gyc2-ad0e4b
genre=coop
```

### Layout

```text
tool-content-warning-2026/
  LICENCE.md
  configs/
    tool-content-warning-2026.json
    tool-content-warning-2026.ini
  notes/
    5mr8s-patch.txt
```

### Changelog

- `da30cbf` document the local status endpoint — OUTLINE
- `b4afba8` rename preset slots — Monster List
- `401f9da` split casual and ranked preset files — Camera Notes
- `7a62277` split casual and ranked preset files — OUTLINE
- `8efcd9c` document the local status endpoint — Camera Notes
