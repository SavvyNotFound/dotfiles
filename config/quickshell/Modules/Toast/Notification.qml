import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Services.Notifications

import qs.Config
import qs.Services

Scope {
    id: toast

    PanelWindow {
        color: "transparent"
        visible: Notifs.livePopups.values.length > 0
        WlrLayershell.layer: WlrLayer.Overlay
        implicitWidth: Config.notification.toast.width
        implicitHeight: Math.max(1, listView.contentHeight) + 2 * Config.layout.margin_lg

        anchors {
            top: true
            right: true
        }

        Rectangle {
            anchors.fill: parent
            color: Config.colors.bg_main
            bottomLeftRadius: Config.layout.radius_lg
            topLeftRadius: Config.layout.radius_lg
            implicitHeight: listView.contentHeight
            implicitWidth: listView.contentWidth

            ListView {
                id: listView

                model: Notifs.livePopups

                anchors.fill: parent
                verticalLayoutDirection: ListView.BottomToTop
                implicitWidth: Config.notification.toast.width
                spacing: Config.layout.spacing_md

                anchors {
                    margins: Config.layout.margin_lg
                }

                delegate: Rectangle {
                    id: toastCard
                    required property var modelData

                    color: Config.colors.bg_darkest
                    radius: Config.layout.radius_lg

                    height: Config.notification.toast.height
                    width: ListView.view.width

                    Timer {
                        running: !((toastCard.modelData.urgency === NotificationUrgency.Critical) || (toastCard.modelData.expireTimeout === 0))
                        interval: toastCard.modelData.expireTimeout === -1 ? Config.notification.timeout : toastCard.modelData.expireTimeout
                        onTriggered: toastCard.modelData.dismiss()
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Notifs.dismissNotification(toastCard.modelData)
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        anchors.fill: parent
                        anchors.margins: Config.layout.margin_lg
                        spacing: Config.layout.spacing_md

                        Image {
                            source: toastCard.modelData.image
                            visible: status === Image.Ready & toastCard.modelData.image !== ""
                            fillMode: Image.PreserveAspectFit
                            clip: true
                            cache: true

                            Layout.maximumWidth: Config.notification.toast.icon.width
                            Layout.maximumHeight: Config.notification.toast.icon.height
                            Layout.alignment: Qt.AlignVCenter | Qt.AlignHCenter
                        }

                        ColumnLayout {
                            Layout.alignment: Qt.AlignVCenter
                            Layout.fillWidth: true
                            spacing: Config.layout.spacing_md

                            Text {
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignVCenter
                                text: toastCard.modelData.summary
                                color: Config.colors.accent_blue
                                maximumLineCount: 1
                                elide: Text.ElideRight
                                font.family: Config.font.family_ui
                                font.pixelSize: Config.font.size_lg
                                font.weight: Config.font.weight_bold
                            }

                            Text {
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignVCenter

                                text: toastCard.modelData.body
                                color: Config.colors.fg_muted
                                font.family: Config.font.family_ui
                                font.pixelSize: Config.font.size_md
                                font.weight: Config.font.weight_bold
                                wrapMode: Text.Wrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                            }
                        }
                    }
                }
            }
        }
    }
}
