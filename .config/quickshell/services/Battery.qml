pragma Singleton
import Quickshell
import Quickshell.Services.UPower
import QtQuick
import qs.common

Singleton {
    id: root

    readonly property var dev: UPower.displayDevice
    readonly property bool available: dev ? (dev.isLaptopBattery === true) : false
    readonly property real percent: {
        const p = dev ? dev.percentage : 0
        return p > 1 ? p / 100 : p
    }
    readonly property bool charging: dev
        ? (dev.state === UPowerDeviceState.Charging || dev.state === UPowerDeviceState.FullyCharged)
        : false
    readonly property bool low: !charging && percent <= 0.15

    readonly property string glyph: {
        if (charging) return "\uf0e7"
        if (percent > 0.875) return "\uf240"
        if (percent > 0.625) return "\uf241"
        if (percent > 0.375) return "\uf242"
        if (percent > 0.125) return "\uf243"
        return "\uf244"
    }

    readonly property color tint: {
        if (charging) return Theme.green
        if (percent <= 0.15) return Theme.red
        if (percent <= 0.30) return Theme.peach
        return Theme.green
    }

    readonly property string status: {
        if (!dev) return ""
        if (dev.state === UPowerDeviceState.FullyCharged) return "Full"
        return charging ? "Charging" : "On battery"
    }

    readonly property string remaining: {
        if (!dev) return ""
        const s = charging ? dev.timeToFull : dev.timeToEmpty
        if (!s || s <= 0) return ""
        const h = Math.floor(s / 3600)
        const m = Math.round((s % 3600) / 60)
        return (h > 0 ? h + "h " : "") + m + "m"
    }
}
