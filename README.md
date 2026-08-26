# 🍅 Foco — Pomodoro for Omarchy

A bar widget and panel for focus sessions in the Pomodoro style, inspired by
ChromeOS Focus Mode. Choose the session length, enable Do Not Disturb, and
track time with a minimalist circular progress ring that follows your active
Omarchy theme.

<img width="261" height="24" alt="screenshot-2026-08-26_12-11-35" src="https://github.com/user-attachments/assets/02df2c25-8e1b-4846-b06f-8ced232a4a79" />
<br>
<img width="303" height="366" alt="screenshot-2026-08-26_12-11-07" src="https://github.com/user-attachments/assets/806e38df-6470-43de-9913-e28a98d250b7" />

## Features

- **Customizable duration**: enter any time (1–180 min) or use the quick
 shortcuts for 15 / 25 / 30 min
- **Configurable break interval**: set how many minutes of rest come after the
 focus session
- **Integrated Do Not Disturb**: automatically turns the system DND on and off
 at the start and end of the session
- **Notification + sound when finished**: a desktop alert and sound play at the
 end of each phase (focus → break, break → end of session)
- **Circular progress ring** showing remaining time directly in the bar and the
 panel
- **Neutral, theme-integrated look**: uses Omarchy color tokens
 (`Color.popups.*`, `Color.accent`) instead of fixed colors, so it adapts to
 any installed theme

## Installation

```bash
omarchy plugin add https://github.com/SEU-USUARIO/omarchy-foco-plugin
```

Then enable the widget in the bar:

```bash
omarchy plugin enable foco.clock
omarchy bar plugin add foco.clock
```

## How to use

1. Click the 🍅 icon in the bar
2. Choose the session duration (quick chips or the custom time field)
3. Set the break time if you want something other than 5 minutes
4. Enable "Do not disturb during the session" if desired
5. Click **Start**

During the session, click the ring to pause/resume, or choose "End session"
to stop early.

## Requirements

- Omarchy Quattro (plugin architecture with `manifest.json`)
- `notify-send` (desktop notifications — included in most Omarchy setups)
- `paplay` (alert sound — PipeWire/PulseAudio, default in Omarchy) and the
 `sound-theme-freedesktop` package for the default sound used
 (`/usr/share/sounds/freedesktop/stereo/complete.oga`). If the sound does not
 play, replace the path in `BarWidget.qml` (the `playSound` function) with any
 available `.oga`/`.ogg` file in `/usr/share/sounds/`.

## Removal

```bash
omarchy bar plugin remove foco.clock
omarchy plugin remove foco.clock
```

## Plugin structure

```
foco.clock/
├── manifest.json     # plugin metadata and entry points
├── BarWidget.qml      # bar icon/time + timer logic
└── Panel.qml          # panel: settings screen and timer screen
```

## License

MIT — see [LICENSE](LICENSE).
