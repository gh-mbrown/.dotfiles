import QtQuick
import QtQuick.Layouts
import qs.common
import qs.services

// Clock and month view. Arrows or scrolling change the month, clicking the month name jumps back to today.
ColumnLayout {
    id: root

    property int viewYear: Time.now.getFullYear()
    property int viewMonth: Time.now.getMonth()

    readonly property int firstDay: Qt.locale().firstDayOfWeek % 7     // 0 = Sunday, follows your locale
    readonly property var cells: buildCells()

    function shift(delta) {
        const m = viewMonth + delta
        viewYear += Math.floor(m / 12)
        viewMonth = ((m % 12) + 12) % 12
    }

    function goToday() {
        viewYear = Time.now.getFullYear()
        viewMonth = Time.now.getMonth()
    }

    function buildCells() {
        const first = new Date(viewYear, viewMonth, 1)
        const offset = (first.getDay() - firstDay + 7) % 7
        const out = []
        for (let i = 0; i < 42; i++) {
            const d = new Date(viewYear, viewMonth, 1 - offset + i)
            out.push({ date: d, day: d.getDate(), inMonth: d.getMonth() === viewMonth })
        }
        return out
    }

    spacing: 12

    // ── Clock ────────────────────────────────────────────────
    RowLayout {
        Layout.fillWidth: true
        spacing: 12

        RowLayout {
            spacing: 4
            StyledText {
                text: Time.format(Config.timeFormat)
                font.pixelSize: 34
                font.bold: true
            }
            StyledText {
                text: Time.format("ss")
                font.pixelSize: 15
                color: Theme.overlay1
                Layout.alignment: Qt.AlignBottom
                Layout.bottomMargin: 6
            }
        }
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 0
            StyledText { text: Time.format("dddd"); font.bold: true; color: Theme.mauve }
            StyledText { text: Time.format("d MMMM yyyy"); color: Theme.subtext0 }
        }
    }

    Divider {}

    // ── Month navigation ─────────────────────────────────────
    RowLayout {
        Layout.fillWidth: true

        IconButton { glyph: ""; size: 28; glyphSize: 11; onClicked: root.shift(-1) }
        StyledText {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: Qt.locale().monthName(root.viewMonth) + " " + root.viewYear
            font.bold: true

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: root.goToday()
            }
        }
        IconButton { glyph: ""; size: 28; glyphSize: 11; onClicked: root.shift(1) }
    }

    // ── Grid ─────────────────────────────────────────────────
    ColumnLayout {
        Layout.fillWidth: true
        spacing: 2

        Row {
            Layout.fillWidth: true
            Repeater {
                model: 7
                StyledText {
                    required property int index
                    width: parent.width / 7
                    horizontalAlignment: Text.AlignHCenter
                    text: Qt.locale().dayName((root.firstDay + index) % 7, Locale.ShortFormat).slice(0, 2)
                    color: Theme.overlay1
                    font.pixelSize: Theme.fontSmall
                }
            }
        }

        Grid {
            id: grid
            Layout.fillWidth: true
            columns: 7

            Repeater {
                model: root.cells

                Item {
                    id: cell

                    required property var modelData
                    readonly property bool today: modelData.date.toDateString() === Time.now.toDateString()

                    width: grid.width / 7
                    height: 34

                    Rectangle {
                        anchors.centerIn: parent
                        width: 30
                        height: 30
                        radius: 15
                        color: cell.today ? Theme.mauve : "transparent"
                    }
                    StyledText {
                        anchors.centerIn: parent
                        text: cell.modelData.day
                        font.bold: cell.today
                        color: cell.today ? Theme.base : (cell.modelData.inMonth ? Theme.text : Theme.surface2)
                    }
                }
            }
        }

        WheelHandler {
            onWheel: e => root.shift(e.angleDelta.y > 0 ? -1 : 1)
        }
    }
}
