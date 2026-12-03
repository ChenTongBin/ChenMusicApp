import QtQuick 2.15
import QtQuick.Window 2.15
import "../basic"
Window {
    id:window
    width: 1317
    height: 800
    visible: true
    title: qsTr("Hello World")

    //窗口拖动
    MouseArea{
        anchors.fill: parent
        property point clickPos:"0,0"
        onPressed: function(mouse){
            clickPos = Qt.point(mouse.x,mouse.y)
        }
        onPositionChanged:function(mouse){
            let delta = Qt.point(mouse.x-clickPos.x,mouse.y-clickPos.y)
            window.x+=delta.x
            window.y+=delta.y
        }
        onClicked: {
            BasicConfig.blankAreaClicked()
        }
    }

    //设置无属性边框
    flags: Qt.FramelessWindowHint | Qt.Window | Qt.WindowSystemMenuHint |
           Qt.WindowMaximizeButtonHint | Qt.WindowMinimizeButtonHint
}