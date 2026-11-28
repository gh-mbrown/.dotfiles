import Quickshell
import Quickshell.Io
import QtQuick

ShellRoot {
    ToastPopups {}
    NotificationCenter {}
    VolumeOsd {}
    MediaPopup {}

    IpcHandler {
        target: "notifications"

        function toggle(): void { Notifs.centerOpen = !Notifs.centerOpen; }
        function open(): void { Notifs.centerOpen = true; }
        function close(): void { Notifs.centerOpen = false; }
        function toggleDnd(): void { Notifs.dnd = !Notifs.dnd; }
        function clear(): void { Notifs.dismissAll(); }
    }
}
