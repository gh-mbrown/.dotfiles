pragma Singleton
import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.common

// Which popup is open, on which monitor, and where it should hang from.
Singleton {
    id: root

    property string active: ""      // "", "launcher", "dashboard", "power"
    property string screen: ""      // monitor name
    property real anchorX: -1       // x (screen coords) the popup is centred under; -1 = screen centre
    property string tab: Config.defaultTab   // current dashboard tab, remembered between opens

    function toggle(name, item, screenName) {
        if (active === name && screen === screenName) {
            close()
            return
        }
        anchorX = item ? item.mapToItem(null, item.width / 2, 0).x : -1
        screen = screenName
        active = name
    }

    function focusedScreen() {
        const mon = Hyprland.focusedMonitor
        return mon ? mon.name : (Quickshell.screens.length > 0 ? Quickshell.screens[0].name : "")
    }

    // For keybinds: opens on whichever monitor has focus.
    // x = -1 centres on the screen, a huge x pins the popup to the right edge.
    function toggleOnFocused(name, x) {
        if (active === name) {
            close()
            return
        }
        screen = focusedScreen()
        anchorX = x
        active = name
    }

    // Opens the dashboard on a tab. Toggles closed if that tab is already showing.
    function dashboard(tabId, screenName) {
        if (active === "dashboard" && tab === tabId) {
            close()
            return
        }
        if (tabId) tab = tabId
        if (active !== "dashboard") {
            screen = screenName || focusedScreen()
            anchorX = -1
            active = "dashboard"
        }
    }

    function close() {
        active = ""
    }
}
