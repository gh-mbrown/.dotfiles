import Quickshell.Services.Mpris
import QtQuick
import QtQuick.Layouts

// "Now playing" card: shows whichever MPRIS player is playing
// (falls back to the first one), with prev / play-pause / next.
Rectangle {
    id: root

    readonly property var player: {
        const list = Mpris.players.values;
        for (let i = 0; i < list.length; i++)
            if (list[i].isPlaying) return list[i];
        return list.length > 0 ? list[0] : null;
    }

    visible: player !== null
    implicitHeight: row.implicitHeight + 24
    radius: 12
    color: Theme.card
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
            Layout.preferredWidth: 56
            Layout.preferredHeight: 56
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
                font.pixelSize: 24
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                Layout.fillWidth: true
                text: root.player ? (root.player.trackTitle || "Unknown title") : ""
                color: Theme.text
                font.family: Theme.fontFamily
                font.pixelSize: 14
                font.bold: true
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                text: {
                    if (!root.player) return "";
                    const artist = root.player.trackArtist;
                    return artist ? artist + " · " + root.player.identity : root.player.identity;
                }
                color: Theme.subtext
                font.family: Theme.fontFamily
                font.pixelSize: 12
                elide: Text.ElideRight
            }

            RowLayout {
                Layout.topMargin: 4
                spacing: 6

                PillButton {
                    text: "⏮"
                    enabled: root.player && root.player.canGoPrevious
                    opacity: enabled ? 1 : 0.4
                    onClicked: root.player.previous()
                }
                PillButton {
                    text: root.player && root.player.isPlaying ? "⏸" : "▶"
                    active: true
                    enabled: root.player && root.player.canTogglePlaying
                    onClicked: root.player.togglePlaying()
                }
                PillButton {
                    text: "⏭"
                    enabled: root.player && root.player.canGoNext
                    opacity: enabled ? 1 : 0.4
                    onClicked: root.player.next()
                }
            }
        }
    }
}

