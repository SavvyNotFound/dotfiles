import QtQuick
import Quickshell
import QtQuick.Layouts

import qs.Config
import "./Widgets"

Scope {
    id: root

    PanelWindow {
        color: Config.colors.bg_main
        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: Config.bar.height

        RowLayout {
            anchors.fill: parent
            spacing: Config.layout.spacing_md
            anchors.margins: Config.layout.margin_sm

            Workspaces {
                Layout.alignment: Qt.AlignVCenter | Qt.AlignLeft
            }

            Item {
                Layout.fillWidth: true
            }

            ClockWidget{
                Layout.alignment: Qt.AlignVCenter | Qt.AlignHCenter
            }

            //MprisWidget {
            //    Layout.alignment: Qt.AlignVCenter | Qt.AlignHCenter
            //}

            Item {
                Layout.fillWidth: true
            }
        }
    }
}
