import QtQuick
import QtQuick.Layouts
import qs.common
import qs.services

// List of audio devices; click one to make it the default. Hidden with fewer than two.
ColumnLayout {
    id: root

    required property var devices
    required property var current
    property color accent: Theme.blue

    signal picked(var node)

    visible: devices.length > 1
    spacing: 2

    Repeater {
        model: root.devices

        Rectangle {
            id: row
            required property var modelData
            readonly property bool active: root.current === modelData

            Layout.fillWidth: true
            implicitHeight: 30
            radius: Theme.radiusSmall
            color: active ? Theme.alpha(root.accent, 0.15) : (mouse.containsMouse ? Theme.surface0 : "transparent")

            RowLayout {
                anchors { fill: parent; leftMargin: 10; rightMargin: 10 }
                spacing: 10

                Glyph {
                    Layout.preferredWidth: 14
                    text: row.active ? "\uf058" : "\uf10c"
                    color: row.active ? root.accent : Theme.overlay0
                    font.pixelSize: Theme.fontSmall + 1
                }
                StyledText {
                    Layout.fillWidth: true
                    text: Audio.nodeName(row.modelData)
                    color: row.active ? Theme.text : Theme.subtext0
                    font.pixelSize: Theme.fontSmall + 1
                    elide: Text.ElideRight
                }
            }

            MouseArea {
                id: mouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.picked(row.modelData)
            }
        }
    }
}
