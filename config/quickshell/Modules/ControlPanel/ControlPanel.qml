import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick.Layouts

import qs.Config
import qs.Services

import "./Modules"

Scope {
    id: controlPanel
    property bool panelOpen: false

    IpcHandler {
        target: "controlPanel"
        function toggleControlPanel(): void {
            controlPanel.panelOpen = !controlPanel.panelOpen
        }

        function showControlPanel(): void {
            controlPanel.panelOpen = true
        }

        function hideControlPanel(): void {
            controlPanel.panelOpen = false
        }
    }

    PanelWindow {
        color: "transparent"
        visible: controlPanel.panelOpen
        WlrLayershell.layer: WlrLayer.Overlay
        implicitWidth: Config.controlPanel.width
        implicitHeight: Config.controlPanel.height

        anchors {
            top: true
            right: true
        }

        Rectangle {
            anchors.fill: parent
            color: Config.colors.bg_main
            bottomLeftRadius: Config.layout.radius_lg
            topLeftRadius: Config.layout.radius_lg
            y: -Config.layout.radius_lg

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: Config.layout.margin_lg
                spacing: Config.layout.spacing_md

                Text {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignTop | Qt.AlignLeft
                    Layout.bottomMargin: 10
                    text: "Control Panel"
                    color: Config.colors.accent_blue
                    font.family: Config.font.family_ui
                    font.pixelSize: Config.font.size_lg + 2
                    font.weight: Config.font.weight_bold
                }

                QuickActions {
                    Layout.fillWidth: true
                }

                NotificationPanel {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }
            }

        }
    }
}
