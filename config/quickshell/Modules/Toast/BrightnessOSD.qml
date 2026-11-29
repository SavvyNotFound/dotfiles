import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

import qs.Config
import qs.Services

Scope {
    id: root
    property bool visible: false

    Timer {
        id: hideTimer
        interval: Config.brightness.timeout
        repeat: false
        onTriggered: {
            root.visible = false;
        }
    }

    function showOsd() {
        root.visible = true;
        hideTimer.restart();
    }

    IpcHandler {
        target: "brightnessOSD"
        function brightnessUp(): void { 
            Brightness.brightnessUp()
            root.showOsd()
        }
        function brightnessDown(): void { 
            Brightness.brightnessDown()
            root.showOsd()
        }
    }

    PanelWindow {
        visible: root.visible

        anchors {
            bottom: true
        }

        margins {
            bottom: Config.brightness.marginBottom
        }

        WlrLayershell.layer: WlrLayer.Overlay

        implicitWidth: Config.brightness.width
        implicitHeight: Config.brightness.height
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore

        Rectangle {
            anchors.fill: parent
            color: Config.colors.bg_darkest
            border.color: Config.colors.bg_surface1
            border.width: Config.layout.border_sm
            radius: Config.layout.radius_lg

            RowLayout {
                anchors.fill: parent
                anchors.margins: Config.layout.padding_md
                spacing: Config.layout.spacing_md

                // Icons
                Text {
                    text: {
                        let b = Brightness.brightness;
                        if (b > 85) return "󰃠 ";
                        if (b > 70) return "󰃟 ";
                        if (b > 55) return "󰃞 ";
                        if (b > 40) return "󰃝 ";
                        if (b > 25) return "󰃜 ";
                        if (b > 10) return "󰃛 ";
                        return "󰃚 ";
                    }
                    color: Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_lg
                }

                // track
                Rectangle {
                    id: track
                    Layout.fillWidth: true
                    Layout.preferredHeight: 20
                    color: Config.colors.bg_surface1
                    radius: Config.layout.radius_md

                    // unfilled text
                    Text {
                        anchors.centerIn: parent
                        text: Brightness.brightness + "%"
                        color: Config.colors.fg_bright
                        font.family: Config.font.family_mono
                        font.pixelSize: Config.font.size_sm
                        font.weight: Config.font.weight_bold
                    }

                    // filling bar
                    Rectangle {
                        id: fillBar
                        width: parent.width * (Brightness.brightness / 100)
                        height: parent.height
                        color: Config.colors.fg_bright
                        radius: Config.layout.radius_md
                        clip: true

                        // inverted text
                        Text {
                            x: (track.width - width) / 2
                            y: (parent.height - height) / 2
                            text: Brightness.brightness + "%"
                            color: Config.colors.bg_darkest
                            font.family: Config.font.family_mono
                            font.pixelSize: Config.font.size_sm
                            font.weight: Config.font.weight_bold
                        }
                    }
                }
            }
        }
    }
}
