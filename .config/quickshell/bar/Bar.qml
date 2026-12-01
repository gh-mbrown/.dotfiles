import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.common
import qs.services

// Workspaces on the left, clock (opens the dashboard) in the centre, power on the right.
PanelWindow {
    id: bar

    required property var modelData
    readonly property string screenName: modelData.name

    function isOpen(name) {
        return Popups.active === name && Popups.screen === screenName
    }

    screen: modelData
    anchors { top: true; left: true; right: true }
    implicitHeight: Theme.barHeight
    color: "transparent"
    WlrLayershell.namespace: "qs-bar"

    Rectangle {
        anchors.fill: parent
        color: Theme.barBg

        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 1
            color: Theme.alpha(Theme.surface1, 0.7)
        }
    }

    // ── Left ─────────────────────────────────────────────────
    Workspaces {
        anchors { left: parent.left; leftMargin: 10; verticalCenter: parent.verticalCenter }
        screenObj: bar.modelData
    }

    // ── Centre ───────────────────────────────────────────────
    Clock {
        anchors.centerIn: parent
        screenName: bar.screenName
        highlighted: bar.isOpen("dashboard")
    }

    // ── Right ────────────────────────────────────────────────
    Pill {
        id: powerPill
        anchors { right: parent.right; rightMargin: 10; verticalCenter: parent.verticalCenter }
        highlighted: bar.isOpen("power")
        onClicked: Popups.toggle("power", powerPill, bar.screenName)

        Glyph { text: "\uf011"; color: Theme.red }
    }
}
