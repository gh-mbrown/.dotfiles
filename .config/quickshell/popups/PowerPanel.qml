import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.common
import qs.services

PopupPanel {
    id: root

    implicitWidth: 244
    padding: 10
    spacing: 4

    property int pending: -1

    Timer {
        id: resetTimer
        interval: 3000
        onTriggered: root.pending = -1
    }

    Repeater {
        model: Config.powerActions

        Rectangle {
            id: row

            required property var modelData
            required property int index
            readonly property bool confirming: root.pending === index

            width: parent.width
            height: 42
            radius: Theme.radiusSmall + 2
            color: confirming
                ? Theme.alpha(modelData.color, 0.2)
                : (mouse.containsMouse ? Theme.surface0 : "transparent")

            Behavior on color { ColorAnimation { duration: 100 } }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                spacing: 12

                Glyph {
                    Layout.preferredWidth: 20
                    text: row.modelData.glyph
                    color: row.modelData.color
                }
                StyledText {
                    Layout.fillWidth: true
                    text: row.confirming ? "Click again to confirm" : row.modelData.name
                    color: row.confirming ? row.modelData.color : Theme.text
                }
            }

            MouseArea {
                id: mouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    if (row.modelData.confirm && !row.confirming) {
                        root.pending = row.index
                        resetTimer.restart()
                        return
                    }
                    Quickshell.execDetached(row.modelData.cmd)
                    Popups.close()
                }
            }
        }
    }
}
