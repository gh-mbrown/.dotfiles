import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.common
import qs.services
import qs.dashboard

// A transparent click-away layer under the bar that hosts whichever panel is open.
PanelWindow {
    id: layer

    required property var modelData

    screen: modelData
    visible: Popups.active !== "" && Popups.active !== "launcher" && Popups.screen === modelData.name
    anchors { top: true; bottom: true; left: true; right: true }
    margins { top: Theme.barHeight }
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"
    WlrLayershell.namespace: "qs-popups"
    WlrLayershell.layer: WlrLayer.Overlay
    // Lets the calendar form take typing once you click into it.
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.AllButtons
        onPressed: Popups.close()
    }

    Item {
        anchors.fill: parent
        focus: true
        Keys.onEscapePressed: Popups.close()
    }

    Loader {
        id: loader
        active: layer.visible
        readonly property real centre: Popups.anchorX < 0 ? layer.width / 2 : Popups.anchorX
        x: Math.max(8, Math.min(layer.width - width - 8, centre - width / 2))
        y: 6
        sourceComponent: {
            switch (Popups.active) {
            case "dashboard": return dashboardC
            case "power": return powerC
            default: return null
            }
        }
    }

    Component { id: dashboardC; Dashboard {} }
    Component { id: powerC; PowerPanel {} }
}
