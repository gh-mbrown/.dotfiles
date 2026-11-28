import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Mpris
import QtQuick
import QtQuick.Layouts

// Pops up briefly when any media player changes track or is paused/resumed
// (Spotify, mpv, browser tabs, ...).
Scope {
    id: root

    property var player: null       // player that triggered the popup
    property bool shown: false
    property bool armed: false      // ignore initial values at startup

    Timer {
        running: true
        interval: 2500
        onTriggered: root.armed = true
    }

    Timer {
        id: hideTimer
        interval: 3000
        onTriggered: root.shown = false
    }

    function trigger(p) {
        if (!armed || Notifs.centerOpen) return;
        if (!p || !p.trackTitle) return;
        player = p;
        shown = true;
        hideTimer.restart();
    }

    // One watcher per MPRIS player
    Instantiator {
        model: Mpris.players

        delegate: QtObject {
            id: watcher
            required property var modelData

            property var conn: Connections {
                target: watcher.modelData
                ignoreUnknownSignals: true
                function onTrackTitleChanged() { root.trigger(watcher.modelData); }
                function onIsPlayingChanged() { root.trigger(watcher.modelData); }
            }
        }
    }

    LazyLoader {
        active: root.shown && root.player !== null

        PanelWindow {
            anchors.top: true
            margins.top: 12
            implicitWidth: 360
            implicitHeight: card.implicitHeight
            color: "transparent"
            exclusionMode: ExclusionMode.Normal
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "qs-media-popup"
            mask: Region {}      // click-through

            Rectangle {
                id: card
                width: parent.width
                implicitHeight: row.implicitHeight + 24
                radius: 14
                color: Theme.panel
                border.width: 1
                border.color: Theme.border

                RowLayout {
                    id: row
                    anchors {
                        left: parent.left
                        right: parent.right
                        top: parent.top
                        margins: 12
                    }
                    spacing: 12

                    Rectangle {
                        Layout.preferredWidth: 52
                        Layout.preferredHeight: 52
                        radius: 8
                        color: Theme.surface2
                        clip: true

                        Image {
                            id: art
                            anchors.fill: parent
                            source: root.player ? root.player.trackArtUrl : ""
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                            visible: status === Image.Ready
                        }

                        Text {
                            anchors.centerIn: parent
                            visible: art.status !== Image.Ready
                            text: "♪"
                            color: Theme.subtext
                            font.pixelSize: 22
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 2

                        Text {
                            Layout.fillWidth: true
                            text: root.player ? (root.player.isPlaying ? "▶  Now playing" : "⏸  Paused") : ""
                            color: Theme.accent
                            font.family: Theme.fontFamily
                            font.pixelSize: 11
                            font.bold: true
                        }

                        Text {
                            Layout.fillWidth: true
                            text: root.player ? root.player.trackTitle : ""
                            color: Theme.text
                            font.family: Theme.fontFamily
                            font.pixelSize: 14
                            font.bold: true
                            elide: Text.ElideRight
                        }

                        Text {
                            Layout.fillWidth: true
                            visible: text !== ""
                            text: root.player ? (root.player.trackArtist || root.player.identity) : ""
                            color: Theme.subtext
                            font.family: Theme.fontFamily
                            font.pixelSize: 12
                            elide: Text.ElideRight
                        }
                    }
                }
            }
        }
    }
}
