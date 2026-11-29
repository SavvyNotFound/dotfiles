pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    readonly property string time: Qt.formatDateTime(clock.date, "hh:mm")
    readonly property string date: Qt.formatDateTime(clock.date, "ddd d MMM")
    readonly property string seconds: Qt.formatDateTime(clock.date, "ss")

    SystemClock {
        id: clock
        precision: SystemClock.Seconds  // tick once per second
    }
}
