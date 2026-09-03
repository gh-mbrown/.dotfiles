import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Widgets
import Quickshell
import "../../services"
import "../../config"
import "."

RowLayout {
    id: root
    property var entry

    Layout {
        fillWidth: true
        preferredHeight: 56
    }
    spacing: 10

    Rectangle {
        Layout {
            preferredWidth: 3
            fillHeight: true
        }
        color: root.entry ? Config.urgencyColor(root.entry.urgency) : Config.surface2
        radius: 2
    }

    IconImage {
        visible: root.entry && root.entry.appIcon !== ""
        source: root.entry && root.entry.appIcon !== "" ? Quickshell.iconPath(root.entry.appIcon, true) : ""
        implicitSize: 20
        Layout {
            alignment: Qt.AlignVCenter
        }
    }

    ColumnLayout {
        Layout {
            fillWidth: true
        }
        spacing: 1

        Label {
            Layout {
                fillWidth: true
            }
            text: root.entry ? root.entry.summary : ""
            font {
                pixelSize: 13
                bold: true
            }
            color: Config.text
            elide: Text.ElideRight
        }

        Label {
            visible: root.entry && root.entry.body !== ""
            Layout {
                fillWidth: true
            }
            text: root.entry ? root.entry.body : ""
            font {
                pixelSize: 11
            }
            color: Config.text
            elide: Text.ElideRight
            maximumLineCount: 1
        }
    }
}
