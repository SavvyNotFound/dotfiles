import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Hyprland

import qs.Config
import qs.Services

Rectangle {
    id: workspaces

    radius: Config.layout.radius_lg
    color: Config.colors.bg_surface1
    implicitHeight: Config.bar.workspaces.height

    RowLayout {
        id: workspacesLayout

        Repeater {
            model: 9

            Rectangle {
                id: icon
                property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
                property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)

                property bool show: ws !== undefined || (index < 5)

                visible: show
                Layout.preferredWidth: Config.bar.workspaces.icon.width
                Layout.preferredHeight: Config.bar.workspaces.icon.height
                radius: Config.layout.radius_md
                border.width: Config.layout.border_sm
                border.color: Config.colors.bg_darkest

                color: Config.colors.bg_surface2

                Text {
                    anchors.centerIn: parent

                    text: index + 1
                    color: icon.isActive ? Config.colors.fg_main : Config.colors.fg_muted
                    font.family: Config.bar.workspaces.fontFamily
                    font.pixelSize: icon.isActive ? Config.bar.workspaces.fontSize + 4 : Config.bar.workspaces.fontSize
                    font.weight: icon.isActive ? Config.font.weight_boldest : Config.font.weight_bold
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (ws)
                            ws.activate()
                    }
                }
            }
        }
    }
}
