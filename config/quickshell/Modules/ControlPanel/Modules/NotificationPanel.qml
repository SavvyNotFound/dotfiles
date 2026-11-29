import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

import Quickshell
import Quickshell.Io
import Quickshell.Wayland

import qs.Config
import qs.Services

Rectangle {
    color: Config.colors.bg_darkest
    radius: Config.layout.radius_lg

    ColumnLayout {
        id: notificationPanel
        anchors.fill: parent
        anchors.margins: Config.layout.margin_sm
        spacing: Config.layout.spacing_md

        RowLayout {
            Layout.fillWidth: true
            anchors.margins: Config.layout.margin_sm
            spacing: Config.layout.spacing_md

            Text {
                Layout.fillWidth: true
                text: "Notifications"
                color: Config.colors.accent_blue
                font.family: Config.font.family_ui
                font.pixelSize: Config.font.size_lg + 2
                font.weight: Config.font.weight_bold
            }

            Rectangle {
                Layout.alignment: Qt.AlignRight

                color: "transparent"
                height: Config.controlPanel.notification.clearButton.height
                width: Config.controlPanel.notification.clearButton.width
                visible: Notifs.count !== 0

                Text {
                    anchors.right: parent.right
                    font.weight: Config.font.weight_normal
                    text: "󰩺 "
                    color: Config.colors.accent_red
                    font.pixelSize: Config.font.size_xl
                    font.family: Config.font.family_ui
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        Notifs.clearHistory()
                    }
                }
            }
        }

        ListView {
            id: listView
            Layout.fillWidth: true
            Layout.fillHeight: true
            visible: Notifs.count > 0
            clip: true
            spacing: Config.layout.spacing_sm
            boundsBehavior: Flickable.StopAtBounds
            model: Notifs.fullHistory

            delegate: Rectangle {
                id: card

                required property int index
                required property string summary
                required property string body
                required property string appName
                required property string time
                required property string image
                required property int urgency

                readonly property int pad: Config.layout.padding_md

                width: ListView.view.width
                height: cardLayout.implicitHeight + 2 * pad
                radius: Config.layout.radius_md
                color: Config.colors.bg_main

                RowLayout {
                    id: cardLayout
                    anchors.fill: parent
                    anchors.margins: card.pad
                    spacing: Config.layout.spacing_md

                    Image {
                        source: card.image
                        visible: status === Image.Ready
                        fillMode: Image.PreserveAspectFit
                        asynchronous: true
                        cache: true
                        clip: true
                        Layout.preferredWidth: 72
                        Layout.preferredHeight: 72
                        Layout.maximumWidth: 72
                        Layout.maximumHeight: 72
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: Config.layout.spacing_sm

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: Config.layout.spacing_sm

                            Text {
                                Layout.fillWidth: true
                                text: card.appName
                                color: Config.colors.fg_subtle
                                font.family: Config.font.family_mono
                                font.pixelSize: Config.font.size_sm
                                elide: Text.ElideRight
                            }

                            Text {
                                text: card.time
                                color: Config.colors.fg_muted
                                font.family: Config.font.family_mono
                                font.pixelSize: Config.font.size_sm
                            }

                            Item {
                                Layout.preferredWidth: 24
                                Layout.preferredHeight: 24

                                Text {
                                    anchors.centerIn: parent
                                    text: "×"
                                    color: Config.colors.fg_muted
                                    font.family: Config.font.family_ui
                                    font.pixelSize: Config.font.size_lg
                                    font.weight: Config.font.weight_bold
                                }

                                MouseArea {
                                    anchors.fill: parent
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: Notifs.removeAt(card.index)
                                }
                            }
                        }

                        Text {
                            Layout.fillWidth: true
                            text: card.summary
                            color: Config.colors.fg_bright
                            font.family: Config.font.family_ui
                            font.pixelSize: Config.font.size_md
                            font.weight: Config.font.weight_bold
                            wrapMode: Text.Wrap
                        }

                        Text {
                            Layout.fillWidth: true
                            visible: card.body !== ""
                            text: card.body
                            color: Config.colors.fg_main
                            font.family: Config.font.family_mono
                            font.pixelSize: Config.font.size_sm
                            wrapMode: Text.Wrap
                            maximumLineCount: 3
                            elide: Text.ElideRight
                        }
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            visible: Notifs.count === 0
            color: "transparent"

            ColumnLayout {
                anchors.fill: parent
                Layout.fillWidth: true
                Layout.fillHeight: true

                Text {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.rightMargin: 28
                    horizontalAlignment: Text.AlignHCenter
                    text: ""
                    fontSizeMode: Text.Fit
                    font.pixelSize: 9999
                    font.family: Config.font.family_mono
                    font.weight: Config.font.weight_bolder
                    color: Config.colors.fg_muted
                }

                Text {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: Config.font.size_lg
                    font.family: Config.font.family_ui
                    font.weight: Config.font.weight_normal
                    text: "It's Peaceful at the moment"
                    color: Config.colors.fg_muted
                }
            }
        }
    }
}
