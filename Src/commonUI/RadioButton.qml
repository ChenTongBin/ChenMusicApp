import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import "../basic"

RadioButton {
    id: control
    indicator: Rectangle {
        implicitWidth: 24
        implicitHeight: 24
        radius: 12
        color: "transparent"
        border.color: "#eb4d44"
        border.width: 1
        x: control.leftPadding
        y: parent.height / 2 - height / 2

        Rectangle {
            anchors.fill: parent
            anchors.margins: 5
            radius: width / 2
            color: "#eb4d44"
            visible: control.checked
        }
    }

    contentItem: Text {
        text: control.text
        font.pixelSize: 18
        font.family: BasicConfig.commFont
        color: "white"
        verticalAlignment: Text.AlignVCenter
        leftPadding: control.indicator.width + control.spacing
    }

    HoverHandler {
            cursorShape: Qt.PointingHandCursor
    }
}