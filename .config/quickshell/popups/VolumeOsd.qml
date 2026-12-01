import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.common
import qs.services

// Shows the new volume at the bottom of the focused monitor whenever it changes
// (keys, wpctl, another app). Click-through, hides after a moment.
PanelWindow {
    id: win

    required property var modelData

    property bool shown: false
    property bool armed: false          // ignore the values reported at startup
    property var lastSink: null         // switching output device isn't a volume change

    // Already visible as a slider when the dashboard's volume tab is open.
    readonly property bool redundant: Popups.active === "dashboard" && Popups.tab === "volume"

    function flash() {
        if (Audio.sink !== lastSink) {
            lastSink = Audio.sink
            return
        }
        if (!armed || redundant) return
        shown = true
        hideTimer.restart()
    }

    Connections {
        target: Audio
        function onVolumeChanged() { win.flash() }
        function onMutedChanged() { win.flash() }
    }

    Timer {
        running: true
        interval: 2000
        onTriggered: {
            win.lastSink = Audio.sink
            win.armed = true
        }
    }

    Timer {
        id: hideTimer
        interval: 1500
        onTriggered: win.shown = false
    }

    screen: modelData
    visible: card.opacity > 0
        && Hyprland.focusedMonitor !== null
        && Hyprland.focusedMonitor.name === modelData.name
    anchors.bottom: true
    margins.bottom: 110
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: 300
    implicitHeight: 52
    color: "transparent"
    mask: Region {}                     // click-through
    WlrLayershell.namespace: "qs-osd"
    WlrLayershell.layer: WlrLayer.Overlay

    Rectangle {
        id: card
        anchors.fill: parent
        radius: height / 2
        color: Theme.panelBg
        border.width: 1
        border.color: Theme.surface1
        opacity: win.shown ? 1 : 0
        scale: win.shown ? 1 : 0.94

        Behavior on opacity { NumberAnimation { duration: 160 } }
        Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }

        RowLayout {
            anchors { fill: parent; leftMargin: 18; rightMargin: 18 }
            spacing: 12

            Glyph {
                Layout.preferredWidth: 20
                text: Audio.glyph
                color: Audio.muted ? Theme.overlay1 : Theme.blue
            }
            Meter {
                Layout.fillWidth: true
                value: Audio.volume
                fillColor: Audio.muted ? Theme.overlay0 : Theme.blue
            }
            StyledText {
                Layout.preferredWidth: 42
                horizontalAlignment: Text.AlignRight
                text: Audio.muted ? "mute" : Math.round(Audio.volume * 100) + "%"
                color: Audio.muted ? Theme.overlay1 : Theme.text
                font.bold: true
            }
        }
    }
}
