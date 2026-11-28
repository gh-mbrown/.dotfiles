import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Layouts

// Small popup at the bottom of the screen whenever the default
// output volume or mute state changes.
Scope {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    property bool shown: false
    property bool armed: false     // ignore the initial values at startup

    PwObjectTracker { objects: [root.sink] }

    Timer {
        running: true
        interval: 2000
        onTriggered: root.armed = true
    }

    Timer {
        id: hideTimer
        interval: 1500
        onTriggered: root.shown = false
    }

    function flash() {
        if (!armed) return;
        shown = true;
        hideTimer.restart();
    }

    Connections {
        target: (root.sink && root.sink.audio) ? root.sink.audio : null
        ignoreUnknownSignals: true
        function onVolumeChanged() { root.flash(); }
        function onMutedChanged() { root.flash(); }
    }

    LazyLoader {
        active: root.shown

        PanelWindow {
            anchors.bottom: true
            margins.bottom: 120
            implicitWidth: 320
            implicitHeight: 56
            color: "transparent"
            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "qs-volume-osd"
            mask: Region {}      // click-through

            Rectangle {
                anchors.fill: parent
                radius: 28
                color: Theme.panel
                border.width: 1
                border.color: Theme.border

                RowLayout {
                    anchors {
                        fill: parent
                        leftMargin: 20
                        rightMargin: 20
                    }
                    spacing: 12

                    readonly property real vol: root.sink?.audio?.volume ?? 0
                    readonly property bool muted: root.sink?.audio?.muted ?? false

                    Text {
                        text: parent.muted || parent.vol === 0 ? "🔇" : (parent.vol < 0.5 ? "🔉" : "🔊")
                        font.pixelSize: 20
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 8
                        radius: 4
                        color: Theme.surface2

                        Rectangle {
                            anchors {
                                left: parent.left
                                top: parent.top
                                bottom: parent.bottom
                            }
                            width: parent.width * Math.min(1, parent.parent.vol)
                            radius: 4
                            color: parent.parent.muted ? Theme.subtext : Theme.accent
                        }
                    }

                    Text {
                        Layout.preferredWidth: 40
                        horizontalAlignment: Text.AlignRight
                        text: Math.round(parent.vol * 100) + "%"
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 14
                    }
                }
            }
        }
    }
}
