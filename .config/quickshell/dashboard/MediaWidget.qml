import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris
import Quickshell.Widgets
import qs.common
import qs.services

// Now playing: art, track info, seek bar, controls, player switcher.
ColumnLayout {
    id: root

    readonly property var player: Media.player

    spacing: 14

    // MPRIS only reports position on request, so poke it while playing.
    Timer {
        running: root.player !== null && root.player.playbackState === MprisPlaybackState.Playing
        interval: 1000
        repeat: true
        onTriggered: root.player.positionChanged()
    }

    // Nothing to control
    ColumnLayout {
        visible: root.player === null
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: 18
        Layout.bottomMargin: 18
        spacing: 8

        Glyph {
            Layout.alignment: Qt.AlignHCenter
            text: "\uf001"
            font.pixelSize: 28
            color: Theme.surface2
        }
        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: "Nothing playing"
            color: Theme.overlay1
        }
    }

    RowLayout {
        visible: root.player !== null
        Layout.fillWidth: true
        spacing: 14

        ClippingRectangle {
            implicitWidth: 92
            implicitHeight: 92
            radius: 14
            color: Theme.surface1

            Glyph {
                anchors.centerIn: parent
                text: "\uf001"
                font.pixelSize: 30
                color: Theme.overlay0
                visible: art.status !== Image.Ready
            }
            Image {
                id: art
                anchors.fill: parent
                source: root.player ? root.player.trackArtUrl : ""
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            StyledText {
                Layout.fillWidth: true
                text: Media.title !== "" ? Media.title : "Nothing playing"
                font.pixelSize: 15
                font.bold: true
                elide: Text.ElideRight
            }
            StyledText {
                Layout.fillWidth: true
                visible: text !== ""
                text: Media.artist
                color: Theme.subtext1
                elide: Text.ElideRight
            }
            StyledText {
                Layout.fillWidth: true
                visible: text !== ""
                text: root.player ? (root.player.trackAlbum || "") : ""
                color: Theme.overlay1
                font.pixelSize: Theme.fontSmall
                elide: Text.ElideRight
            }
            StyledText {
                text: root.player ? (root.player.identity || "") : ""
                color: Media.isSpotify ? Theme.green : Theme.mauve
                font.pixelSize: Theme.fontSmall
            }
        }
    }

    ColumnLayout {
        visible: root.player !== null
        Layout.fillWidth: true
        spacing: 2

        StyledSlider {
            Layout.fillWidth: true
            fillColor: Theme.mauve
            enabled: root.player !== null && root.player.canSeek && root.player.lengthSupported
            value: (root.player && root.player.length > 0) ? root.player.position / root.player.length : 0
            onMoved: v => {
                if (root.player && root.player.canSeek) root.player.position = v * root.player.length
            }
        }
        RowLayout {
            Layout.fillWidth: true
            StyledText {
                text: root.player ? Util.duration(root.player.position) : "0:00"
                color: Theme.overlay1
                font.pixelSize: Theme.fontSmall
            }
            Item { Layout.fillWidth: true }
            StyledText {
                text: root.player ? Util.duration(root.player.length) : "0:00"
                color: Theme.overlay1
                font.pixelSize: Theme.fontSmall
            }
        }
    }

    RowLayout {
        visible: root.player !== null
        Layout.fillWidth: true
        spacing: 10

        Item { Layout.fillWidth: true }
        IconButton {
            size: 40
            glyph: "\uf048"
            enabled: root.player !== null && root.player.canGoPrevious
            onClicked: root.player.previous()
        }
        IconButton {
            size: 48
            glyph: (root.player && root.player.isPlaying) ? "\uf04c" : "\uf04b"
            glyphColor: Theme.base
            fillColor: Theme.mauve
            hoverColor: Theme.lavender
            enabled: root.player !== null && root.player.canTogglePlaying
            onClicked: root.player.togglePlaying()
        }
        IconButton {
            size: 40
            glyph: "\uf051"
            enabled: root.player !== null && root.player.canGoNext
            onClicked: root.player.next()
        }
        Item { Layout.fillWidth: true }
    }

    // Only shown when more than one player is running.
    Flow {
        Layout.fillWidth: true
        spacing: 6
        visible: Mpris.players.values.length > 1

        Repeater {
            model: Mpris.players.values

            Rectangle {
                id: chip
                required property var modelData
                readonly property bool current: root.player === modelData

                width: chipText.implicitWidth + 20
                height: 26
                radius: 13
                color: current ? Theme.alpha(Theme.mauve, 0.22) : (chipMouse.containsMouse ? Theme.surface1 : Theme.surface0)

                StyledText {
                    id: chipText
                    anchors.centerIn: parent
                    text: chip.modelData.identity
                    font.pixelSize: Theme.fontSmall
                    color: chip.current ? Theme.mauve : Theme.subtext1
                }
                MouseArea {
                    id: chipMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Media.preferred = chip.modelData
                }
            }
        }
    }
}
