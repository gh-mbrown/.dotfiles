pragma Singleton
import Quickshell
import QtQuick

Singleton {
    readonly property date now: clock.date

    function format(fmt) {
        return Qt.formatDateTime(clock.date, fmt)
    }

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }
}
