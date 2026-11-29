import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick.Layouts

import qs.Config
import qs.Services

Rectangle {
    Layout.preferredHeight: Config.controlPanel.quickActions.height
    color: Config.colors.bg_darkest
    radius: Config.layout.radius_lg

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Config.layout.margin_lg
        spacing: Config.layout.spacing_md

        RowLayout {
            // Network
            Rectangle {
                Text {
                    anchors.centerIn: parent
                    text: ""
                    color: Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_xxl
                }

                radius: Config.layout.radius_md
                Layout.fillWidth: true
                color: Config.colors.bg_surface0
                Layout.preferredHeight: Config.controlPanel.quickActions.module.height
                Layout.preferredWidth: Config.controlPanel.quickActions.module.width
            }

            // Bluetooth
            Rectangle {
                Text {
                    anchors.centerIn: parent
                    text: "󰂯"
                    color: Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_xxl
                }

                radius: Config.layout.radius_md
                Layout.fillWidth: true
                color: Config.colors.bg_surface0
                Layout.preferredHeight: Config.controlPanel.quickActions.module.height
                Layout.preferredWidth: Config.controlPanel.quickActions.module.width
            }

            // Screenshot
            Rectangle {
                Text {
                    anchors.centerIn: parent
                    text: ""
                    color: Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_xxl
                }

                radius: Config.layout.radius_md
                Layout.fillWidth: true
                color: Config.colors.bg_surface0
                Layout.preferredHeight: Config.controlPanel.quickActions.module.height
                Layout.preferredWidth: Config.controlPanel.quickActions.module.width
            }

            // DND
            Rectangle {
                Text {
                    anchors.centerIn: parent
                    text: "󰂛"
                    color: Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_xxl
                }

                radius: Config.layout.radius_md
                Layout.fillWidth: true
                color: Config.colors.bg_surface0
                Layout.preferredHeight: Config.controlPanel.quickActions.module.height
                Layout.preferredWidth: Config.controlPanel.quickActions.module.width
            }
        }

        ColumnLayout {

            // Volume
            RowLayout {

                Text {
                    Layout.preferredWidth: 60
                    text: (Volume.muted || Volume.volume === 0 ? "󰝟 " : (Volume.volume > 75 ? " " : Volume.volume > 50 ? " " : " ")) + Volume.volume + "%"
                    color: Volume.muted ? Config.colors.accent_red : Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_lg
                }

                Rectangle {
                    id: volumeSlider
                    color: Config.colors.bg_surface0
                    radius: Config.layout.radius_md
                    Layout.fillWidth: true
                    Layout.preferredHeight: Config.controlPanel.quickActions.slider.height
                    Layout.preferredWidth: Config.controlPanel.quickActions.slider.width
                    Layout.rightMargin: 10

                    Rectangle {
                        id: volumeSliderHighlight
                        color: Config.colors.fg_muted
                        radius: Config.layout.radius_lg
                        height: Config.controlPanel.quickActions.slider.height
                        width: (Volume.volume / 100) * volumeSlider.width + (volumeSliderThumb.width)
                    }

                    Rectangle {
                        id: volumeSliderThumb
                        x: (Volume.volume / 100) * volumeSlider.width
                        anchors.verticalCenter: parent.verticalCenter
                        radius: Config.layout.radius_sm
                        height: Config.controlPanel.quickActions.slider.height + 6
                        width: 10
                        color: Config.colors.fg_bright
                    }
                }
            }

            // Brightness
            RowLayout {
                Text {
                    Layout.preferredWidth: 60
                    text: {
                        let b = Brightness.brightness;
                        if (b > 85) return "󰃠 " + b + "%";
                        if (b > 70) return "󰃟 " + b + "%";
                        if (b > 55) return "󰃞 " + b + "%";
                        if (b > 40) return "󰃝 " + b + "%";
                        if (b > 25) return "󰃜 " + b + "%";
                        if (b > 10) return "󰃛 " + b + "%";
                        return "󰃚 " + b + "%";
                    }
                    color: Config.colors.fg_bright
                    font.family: Config.font.family_mono
                    font.pixelSize: Config.font.size_lg
                }

                Rectangle {
                    id: brightnessSlider
                    color: Config.colors.bg_surface0
                    radius: Config.layout.radius_md
                    Layout.fillWidth: true
                    Layout.preferredHeight: Config.controlPanel.quickActions.slider.height
                    Layout.preferredWidth: Config.controlPanel.quickActions.slider.width
                    Layout.rightMargin: 10

                    MouseArea {

                    }

                    Rectangle {
                        id: brightnessSliderHighlight
                        color: Config.colors.fg_muted
                        radius: Config.layout.radius_lg
                        height: Config.controlPanel.quickActions.slider.height
                        width: (Brightness.brightness / 100) * brightnessSlider.width + (brightnessSliderThumb.width)
                    }

                    Rectangle {
                        id: brightnessSliderThumb
                        x: (Brightness.brightness / 100) * brightnessSlider.width
                        anchors.verticalCenter: parent.verticalCenter
                        radius: Config.layout.radius_sm
                        height: Config.controlPanel.quickActions.slider.height + 6
                        width: 10
                        color: Config.colors.fg_bright
                    }
                }
            }
        }
    }
}
