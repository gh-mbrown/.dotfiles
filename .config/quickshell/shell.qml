import Quickshell
import Quickshell.Io
import QtQuick
import qs.services
import qs.bar
import qs.popups
import qs.launcher

ShellRoot {
    // One of each per monitor.
    Variants { model: Quickshell.screens; Bar {} }
    Variants { model: Quickshell.screens; PopupLayer {} }
    Variants { model: Quickshell.screens; Toasts {} }
    Variants { model: Quickshell.screens; VolumeOsd {} }
    Variants { model: Quickshell.screens; Launcher {} }

    // Keybind hooks, e.g.  qs ipc call dashboard open calendar
    IpcHandler {
        target: "dashboard"
        function toggle(): void { Popups.toggleOnFocused("dashboard", -1) }
        function open(tab: string): void { Popups.dashboard(tab, "") }
        function close(): void { Popups.close() }
    }

    IpcHandler {
        target: "launcher"
        function toggle(): void { Popups.toggleOnFocused("launcher", -1) }
        function close(): void { Popups.close() }
    }

    IpcHandler {
        target: "power"
        function toggle(): void { Popups.toggleOnFocused("power", 100000) }
    }

    IpcHandler {
        target: "notifications"
        function toggle(): void { Popups.dashboard("notifications", "") }
        function toggleDnd(): void { Notifs.dnd = !Notifs.dnd }
        function clear(): void { Notifs.clearAll() }
    }
}
