//@ pragma UseQApplication
//@ pragma IgnoreSystemSettings
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Wayland

import "./config" as C

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 30
    color: C.Config.theme.base

    id: root
    property string fontFamily: "JetBrainsMono Nerd Font"
    property int fontSize: 14

    Process {
        id: cpuProc
        property int value: 0
        property int lastCpuTotal: 0
        property int lastCpuIdle: 0
        command: ["sh", "-c", "head -1 /proc/stat"]
        stdout: SplitParser {
            onRead: data => {
                var p = data.trim().split(/\s+/)
                var idle = parseInt(p[4]) + parseInt(p[5])
                var total = p.slice(1, 8).reduce((a, b) => a + parseInt(b), 0)
                if (cpuProc.lastCpuTotal > 0) {
                    cpuProc.value = Math.round(100 * (1 - (idle - cpuProc.lastCpuIdle) / (total - cpuProc.lastCpuTotal)))
                }
                cpuProc.lastCpuTotal = total
                cpuProc.lastCpuIdle = idle
            }
        }
        Component.onCompleted: running = true
    }

    Process {
        id: memProc
        property int value: 0
        command: ["sh", "-c", "free | grep Mem"]
        stdout: SplitParser {
            onRead: data => {
                var parts = data.trim().split(/\s+/)
                var total = parseInt(parts[1]) || 1
                var used = parseInt(parts[2]) || 0
                memProc.value = Math.round(100 * used / total)
            }
        }
        Component.onCompleted: running = true
    }

    Process {
        id: cpuTemp
        property string value: ""
        command: ["sh", "-c", "sensors | grep CPU:"]
        stdout: SplitParser {
            onRead: data => {
                var parts = data.trim().split(/\s+/)
                cpuTemp.value = parts[1].slice(1)
            }
        } 
        Component.onCompleted: running = true
    }

    Process {
        id: battery
        property string value: ""
        command: ["sh", "-c", "upower -i /org/freedesktop/UPower/devices/battery_BAT0 | grep percentage"]
        stdout: SplitParser {
            onRead: data => {
                var parts = data.trim().split(/\s+/)
                battery.value = parts[1]
            }
        }
        Component.onCompleted: running = true
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: {
            cpuProc.running = true
            memProc.running = true
            cpuTemp.running = true
            battery.running = true
        }
    }

    Text {
        anchors.centerIn: parent
        id: clock
        property string dateStr: "dddd MMMM dd - HH:mm:ss"
        text: Qt.formatDateTime(new Date(), clock.dateStr)
        color: C.Config.theme.text
        font {
            pixelSize: 16
            bold: true
            family: root.fontFamily
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: clock.text = Qt.formatDateTime(new Date(), clock.dateStr)
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8

        Repeater {
            model: 10

            Text {
                property var ws: Hyprland.workspaces.values.find(w => w.id == index + 1)
                property bool isActive: Hyprland.focusedWorkspace?.id == (index + 1)
                text: index + 1
                color: isActive ? C.Config.theme.peach : C.Config.theme.surface2
                font { 
                    pixelSize: isActive ? 16 : 14
                    bold: isActive
                }

                MouseArea {
                    anchors {
                        fill: parent
                    }
                    onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + (index + 1) + " })")
                }
            }

        }

        Item {
            Layout.fillWidth: true
        }

        Text {
            text: "CPU: " + cpuProc.value + "%"
            color: C.Config.theme.yellow
            font {
                family: root.fontFamily
                pixelSize: root.fontSize
                bold: true
            }
        }

        Rectangle {
            width: 1
            height: 16
            color: C.Config.theme.muted
        }

        Text {
            text: "CPU Temp: " + cpuTemp.value
            color: C.Config.theme.red
            font {
                family: root.fontFamily
                pixelSize: root.fontSize
                bold: true
            }
        }
        
        Rectangle {
            width: 1
            height: 16
            color: C.Config.theme.muted
        }

        Text {
            text: "Memory: " + memProc.value + "%"
            color: C.Config.theme.teal
            font {
                family: root.fontFamily
                pixelSize: root.fontSize
                bold: true
            }
        }

        Rectangle {
            width: 1
            height: 16
            color: C.Config.theme.muted
        }

        Text {
            text: "Battery: " + battery.value
            color: C.Config.theme.lavender
            font {
                family: root.fontFamily
                pixelSize: root.fontSize
                bold: true
            }
        }
    }
}
