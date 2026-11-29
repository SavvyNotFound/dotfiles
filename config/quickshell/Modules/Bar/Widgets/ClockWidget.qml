import QtQuick
import QtQuick.Layouts

import Quickshell

import qs.Config
import qs.Services

Rectangle {
    id: clockWidget

    radius: Config.layout.radius_md
    color: "transparent"
    implicitHeight: Config.bar.clockWidget.height
    implicitWidth: Config.bar.clockWidget.width

    RowLayout {
        id: layout

        anchors.fill: parent
        spacing: Config.layout.spacing_md
        anchors.leftMargin: Config.layout.margin_lg
        anchors.rightMargin: Config.layout.margin_lg

        Text {
            Layout.alignment: Qt.AlignHCenter | Qt.AlignLeft
            id: dateText
            text: Time.date
            color: Config.colors.fg_bright

            font.family: Config.bar.clockWidget.fontFamily
            font.pixelSize: Config.font.size_lg
            font.weight: Config.font.weight_bold
        }

        Text {
            Layout.alignment: Qt.AlignHCenter | Qt.AlignRight
            property string currentTime: ""

            text: Time.time
            color: Config.colors.fg_bright

            font.family: Config.bar.clockWidget.fontFamily
            font.pixelSize: Config.font.size_lg
            font.weight: Config.font.weight_bold
        }
    }
}
