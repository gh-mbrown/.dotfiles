import QtQuick
import QtQuick.Layouts
import qs.common
import qs.services

// Screen brightness and keyboard backlight.
ColumnLayout {
    id: root

    spacing: 12

    SectionTitle { Layout.fillWidth: true; text: "Screen" }

    VolumeRow {
        Layout.fillWidth: true
        glyph: "\udb80\udcde"
        accent: Theme.yellow
        clickableIcon: false
        value: Brightness.value
        onMoved: v => Brightness.set(v)
    }

    RowLayout {
        Layout.fillWidth: true
        Layout.leftMargin: 42
        spacing: 6

        Repeater {
            model: [0.1, 0.25, 0.5, 0.75, 1]
            Chip {
                required property real modelData
                text: Math.round(modelData * 100) + "%"
                accent: Theme.yellow
                selected: Math.abs(Brightness.value - modelData) < 0.02
                onClicked: Brightness.set(modelData)
            }
        }
    }

    Divider { visible: Brightness.kbdAvailable }

    SectionTitle { visible: Brightness.kbdAvailable; Layout.fillWidth: true; text: "Keyboard" }

    RowLayout {
        visible: Brightness.kbdAvailable
        Layout.fillWidth: true
        spacing: 6

        Glyph {
            Layout.preferredWidth: 32
            text: "\uf11c"
            color: Brightness.kbdLevel > 0 ? Theme.yellow : Theme.overlay1
        }
        Repeater {
            model: Brightness.kbdMax + 1
            Chip {
                required property int index
                text: index === 0 ? "Off" : (Brightness.kbdMax === 2 ? ["", "Low", "High"][index] : String(index))
                accent: Theme.yellow
                selected: Brightness.kbdLevel === index
                onClicked: Brightness.setKbd(index)
            }
        }
    }
}
