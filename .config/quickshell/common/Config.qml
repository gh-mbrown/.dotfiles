pragma Singleton
import Quickshell

// Everything you're likely to want to tweak lives here.
Singleton {
    readonly property string terminal: "ghostty"    // used for terminal apps in the launcher
    readonly property string timeFormat: "HH:mm"    // "h:mm AP" for 12-hour
    readonly property string dateFormat: "ddd d MMM"
    readonly property int workspaceCount: 5         // always show at least this many

    // ── Dashboard ────────────────────────────────────────────
    // Tabs of the dashboard that opens from the clock, in order.
    //   id       used by `qs ipc call dashboard open <id>`
    //   widget   file name in dashboard/ (without .qml)
    //   requires optional, hides the tab unless that capability exists:
    //            "backlight" | "battery"
    // To add a widget: drop Foo.qml into dashboard/ and add a line here.
    readonly property var dashboardTabs: [
        { id: "calendar",      label: "Calendar",      glyph: "\uf073", widget: "CalendarWidget" },
        { id: "media",         label: "Media",         glyph: "\uf001", widget: "MediaWidget" },
        { id: "system",        label: "System",        glyph: "\uf2db", widget: "SystemWidget" },
        { id: "notifications", label: "Notifications", glyph: "\uf0f3", widget: "NotificationsWidget" },
        { id: "volume",        label: "Volume",        glyph: "\uf028", widget: "VolumeWidget" },
        { id: "display",       label: "Display",       glyph: "\udb80\udcde", widget: "DisplayWidget", requires: "backlight" }
    ]
    readonly property string defaultTab: "calendar"
    readonly property int dashboardWidth: 440

    // Power menu. confirm: true asks for a second click.
    readonly property var powerActions: [
        { name: "Lock",      glyph: "\uf023", color: Theme.blue,     cmd: ["hyprlock"],                      confirm: false },
        { name: "Sleep",     glyph: "\uf186", color: Theme.lavender, cmd: ["systemctl", "suspend"],          confirm: false },
        { name: "Hibernate", glyph: "\uf2dc", color: Theme.sapphire, cmd: ["systemctl", "hibernate"],        confirm: false },
        { name: "Log out",   glyph: "\uf08b", color: Theme.peach,    cmd: ["hyprctl", "dispatch", "hl.dsp.exit()"],     confirm: true },
        { name: "Reboot",    glyph: "\uf021", color: Theme.yellow,   cmd: ["systemctl", "reboot"],           confirm: true },
        { name: "Shut down", glyph: "\uf011", color: Theme.red,      cmd: ["systemctl", "poweroff"],         confirm: true }
    ]
}
