import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower
import qs.common
import qs.services

// CPU (with history), memory, disk, temperature, battery, power profile, top processes.
ColumnLayout {
    id: root

    spacing: 14

    // Only run `top` while this tab is on screen.
    Component.onCompleted: SystemStats.wantProcs = true
    Component.onDestruction: SystemStats.wantProcs = false

    SectionTitle {
        Layout.fillWidth: true
        text: "Performance"
        detail: SystemStats.uptime !== "" ? "up " + SystemStats.uptime : ""
    }

    Metric {
        Layout.fillWidth: true
        glyph: "\uf2db"
        label: "Processor"
        detail: Util.pad(SystemStats.cpuUsage * 100, 2) + "%"
        value: SystemStats.cpuUsage
        accent: SystemStats.cpuUsage > 0.85 ? Theme.red : Theme.blue
    }

    // CPU history, oldest on the left. Scaled to the recent peak (at least 25%) so quiet periods still read.
    Item {
        id: spark
        Layout.fillWidth: true
        implicitHeight: 40
        readonly property real barWidth: (width - (SystemStats.historyLength - 1) * 2) / SystemStats.historyLength
        readonly property real peak: Math.max(0.25, ...SystemStats.cpuHistory)

        Repeater {
            model: SystemStats.cpuHistory

            Rectangle {
                required property var modelData
                required property int index
                x: index * (spark.barWidth + 2)
                width: spark.barWidth
                height: Math.max(2, modelData / spark.peak * spark.height)
                y: spark.height - height
                radius: 1.5
                color: Theme.alpha(Theme.blue, 0.25 + 0.75 * (index / SystemStats.historyLength))
            }
        }
    }

    Metric {
        Layout.fillWidth: true
        glyph: "\uf1c0"
        label: "Memory"
        detail: SystemStats.memUsedGb.toFixed(1) + " / " + SystemStats.memTotalGb.toFixed(1) + " GiB"
        value: SystemStats.memUsage
        accent: SystemStats.memUsage > 0.9 ? Theme.red : Theme.green
    }

    Metric {
        Layout.fillWidth: true
        glyph: "\uf0a0"
        label: "Disk (/)"
        detail: Math.round(SystemStats.diskUsage * 100) + "%"
        value: SystemStats.diskUsage
        accent: SystemStats.diskUsage > 0.9 ? Theme.red : Theme.mauve
    }

    Metric {
        visible: SystemStats.cpuTemp > 0
        Layout.fillWidth: true
        glyph: "\uf2c9"
        label: "Temperature"
        detail: SystemStats.cpuTemp + "°C"
        value: SystemStats.cpuTemp / 100
        accent: SystemStats.cpuTemp > 80 ? Theme.red : Theme.peach
    }

    // ── Power ────────────────────────────────────────────────
    Divider { visible: Battery.available }

    Metric {
        visible: Battery.available
        Layout.fillWidth: true
        glyph: Battery.glyph
        label: Battery.status
        detail: Math.round(Battery.percent * 100) + "%" + (Battery.remaining !== "" ? "  ·  " + Battery.remaining : "")
        value: Battery.percent
        accent: Battery.tint
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: 6

        StyledText {
            Layout.fillWidth: true
            text: "Power profile"
            color: Theme.subtext1
        }
        Chip {
            glyph: "\uf06c"
            text: "Saver"
            accent: Theme.green
            selected: PowerProfiles.profile === PowerProfile.PowerSaver
            onClicked: PowerProfiles.profile = PowerProfile.PowerSaver
        }
        Chip {
            glyph: "\uf24e"
            text: "Balanced"
            accent: Theme.blue
            selected: PowerProfiles.profile === PowerProfile.Balanced
            onClicked: PowerProfiles.profile = PowerProfile.Balanced
        }
        Chip {
            visible: PowerProfiles.hasPerformanceProfile
            glyph: "\uf0e7"
            text: "Perf"
            accent: Theme.peach
            selected: PowerProfiles.profile === PowerProfile.Performance
            onClicked: PowerProfiles.profile = PowerProfile.Performance
        }
    }

    // ── Top processes ────────────────────────────────────────
    Divider {}

    SectionTitle { Layout.fillWidth: true; text: "Top processes"; detail: "CPU · MEM" }

    Repeater {
        model: SystemStats.topProcs

        RowLayout {
            required property var modelData
            Layout.fillWidth: true
            spacing: 8

            StyledText {
                Layout.fillWidth: true
                text: modelData.name
                elide: Text.ElideRight
            }
            StyledText {
                Layout.preferredWidth: 52
                horizontalAlignment: Text.AlignRight
                text: modelData.cpu.toFixed(1) + "%"
                color: modelData.cpu > 50 ? Theme.red : Theme.subtext1
                font.pixelSize: Theme.fontSmall
            }
            StyledText {
                Layout.preferredWidth: 48
                horizontalAlignment: Text.AlignRight
                text: modelData.mem.toFixed(1) + "%"
                color: Theme.overlay1
                font.pixelSize: Theme.fontSmall
            }
        }
    }
}
