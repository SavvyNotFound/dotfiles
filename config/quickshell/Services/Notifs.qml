pragma Singleton

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Notifications

import qs.Config

Singleton {
    id: root

    readonly property int count: history.count
    readonly property var livePopups: server.trackedNotifications
    readonly property var fullHistory: history

    property var historyNotifications: []

    function clearHistory() {
        history.clear()
        historyNotifications = []
    }

    function removeAt(i) {
        if (i < 0 || i >= history.count)
            return

        history.remove(i)
        const notifications = historyNotifications.slice()
        notifications.splice(i, 1)
        historyNotifications = notifications
    }

    function dismissNotification(notification) {
        const index = historyNotifications.indexOf(notification)
        if (index !== -1)
            removeAt(index)

        notification.dismiss()
    }

    ListModel {
        id: history
    }

    NotificationServer {
        id: server
        actionsSupported: true
        bodySupported: true
        imageSupported: true

        onNotification: n => {
            // Logging check
            //console.log("[", Qt.formatDateTime(new Date(), "HH:mm"), "]", "[Notification: ", n.appName, "]:\n", n.summary, "\n", n.body, "\nExpire in: ", n.expireTimeout)
            if (!n.lastGeneration)
            {
                history.insert(0, {
                    image: n.image,
                    summary: n.summary,
                    body: n.body,
                    appName: n.appName,
                    urgency: n.urgency,
                    expireTimeout: n.expireTimeout,
                    time: Qt.formatDateTime(new Date(), "HH:mm")
                })
                const notifications = historyNotifications.slice()
                notifications.unshift(n)
                historyNotifications = notifications
            }
            n.tracked = true
        }
    }
}
