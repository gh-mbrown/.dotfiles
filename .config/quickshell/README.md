# Quickshell: Catppuccin Mocha bar for Hyprland

A minimal top bar (workspaces · clock · power) with a tabbed dashboard, a fuzzy launcher and a built-in notification daemon.

```
shell.qml        entry point (bar, popup layer, toasts, launcher per monitor) + IPC targets
common/          Theme, Config, and small reusable widgets (Pill, Chip, VolumeRow, …)
services/        singletons that own state: Popups, Audio, Brightness, SystemStats, Battery,
                 Media, Notifs, Time
bar/             Bar, Workspaces, Clock
dashboard/       Dashboard (tab strip + loader) and one file per tab:
                 CalendarWidget, MediaWidget, SystemWidget,
                 NotificationsWidget (+ NotificationCard), VolumeWidget (+ DeviceList), DisplayWidget
popups/          PopupLayer (click-away host), PowerPanel, Toasts, VolumeOsd
launcher/        fuzzy app launcher (no bar button; open it with IPC)
```

## The bar

| Where | What | Click |
|---|---|---|
| Left | Workspaces | switch workspace, scroll to cycle |
| Centre | Date and time, unread badge, muted bell when do-not-disturb is on | left: dashboard (last tab used) · right: notifications |
| Right | Power | lock, sleep, hibernate, log out, reboot, shut down (the last three ask for a second click) |

## The dashboard

| Tab | Contents |
|---|---|
| Calendar | Clock and month view. Arrows or scrolling change the month, clicking the month name jumps back to today. |
| Media | Art, track, seek bar, controls, player switcher when several are running |
| System | CPU + history, memory, disk, temperature, battery, power profile, top processes |
| Notifications | History, do-not-disturb, clear all |
| Volume | Output and mic volume/mute, device switching, per-app volume |
| Display | Screen brightness (with presets), keyboard backlight. Hidden without a backlight. |

Esc or clicking outside closes it.

When the volume changes (media keys, `wpctl`, another app), a small OSD shows the new level at the bottom of the focused monitor. It stays hidden while the Volume tab is open. The OSD's layer namespace is `qs-osd`.

## Adding or changing a tab

1. Create `dashboard/MyWidget.qml` whose root is a `ColumnLayout` (or any Item with an `implicitHeight`). Its width is set for you. Import `qs.common` / `qs.services` as needed.
2. Add a line to `dashboardTabs` in `common/Config.qml`:
   ```qml
   { id: "mine", label: "Mine", glyph: "\uf0e7", widget: "MyWidget" }
   ```
   Add `requires: "backlight"` or `"battery"` to hide it on machines without one. New capabilities go in the `caps` map in `dashboard/Dashboard.qml`.
3. Reorder or remove tabs by editing the same list. `defaultTab` picks the tab shown on first open.

Put state and polling in a singleton under `services/` and keep the widget to presentation. See `SystemStats.wantProcs` for a service that only polls while its tab is open.

## IPC / keybinds

```lua
hl.bind(mod .. " + D",         hl.dsp.exec_cmd("qs ipc call dashboard toggle"))
hl.bind(mod .. " + C",         hl.dsp.exec_cmd("qs ipc call dashboard open calendar"))
hl.bind(mod .. " + N",         hl.dsp.exec_cmd("qs ipc call notifications toggle"))
hl.bind(mod .. " + SHIFT + N", hl.dsp.exec_cmd("qs ipc call notifications toggleDnd"))
hl.bind(mod .. " + Space",     hl.dsp.exec_cmd("qs ipc call launcher toggle"))
hl.bind(mod .. " + Escape",    hl.dsp.exec_cmd("qs ipc call power toggle"))
```

`dashboard open <tab>` takes any tab id from `Config.dashboardTabs` and toggles closed when that tab is already showing. `qs ipc show` lists every target.

## Requirements

- Quickshell 0.2 or newer, running under Hyprland (workspace switching uses the Lua `hl.dsp` dispatch syntax)
- A Nerd Font. The default is `JetBrainsMono Nerd Font` (change it in `common/Theme.qml`)
- PipeWire, `brightnessctl`, UPower, power-profiles-daemon (for the power profile chips)
- `hyprlock` for the Lock button (change it in `common/Config.qml`)
- No other notification daemon (mako, dunst, swaync). Only one program can own the notification service.

Colours, fonts and sizes are in `common/Theme.qml`. For blur, add Hyprland layer rules for the namespaces `qs-bar`, `qs-popups`, `qs-launcher`, `qs-toasts` and `qs-osd`.

## Launcher

Type to search. Matching is fuzzy and checks the app name, generic name and keywords, then falls back to the description. Up/down, Tab, Ctrl+J/K and Ctrl+N/P move the selection, Enter launches, Esc closes.
