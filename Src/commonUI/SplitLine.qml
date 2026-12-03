import QtQuick 2.15
import "../basic"
Rectangle{
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: parent.bottom
    anchors.rightMargin: window.width * (36 * BasicConfig.wScale / 1317)*2
    height: 1
    color: "#212127"
}
