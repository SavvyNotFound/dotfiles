import QtQuick
import QtQuick.Layouts

import qs.Config
import qs.Services

Rectangle {
    id: mpris

    radius: Config.layout.radius_lg
    color: "transparent"
    implicitHeight: Config.bar.mpris.height
    implicitWidth: Config.bar.mpris.width

    RowLayout {
        id: layout

        anchors.fill: parent
        spacing: Config.layout.spacing_md
        anchors.leftMargin: Config.layout.margin_lg
        anchors.rightMargin: Config.layout.margin_lg

        Text {
            // Icon
            Layout.alignment: Qt.AlignHCenter | Qt.AlignLeft
            id: dateText
            text: " " + " "
            color: Config.colors.fg_bright

            font.family: Config.bar.clockWidget.fontFamily
            font.pixelSize: Config.font.size_lg
            font.weight: Config.font.weight_bold
        }

        Text {
            // Name
            Layout.alignment: Qt.AlignHCenter | Qt.AlignRight
            property string currentTime: ""

            text: "Title"
            color: Config.colors.fg_bright

            font.family: Config.bar.clockWidget.fontFamily
            font.pixelSize: Config.font.size_lg
            font.weight: Config.font.weight_bold
        }
    }
}
