import QtQuick 2.15
import QtQuick.Effects
//窗口大小化
Item{
    anchors.top: parent.top
    //anchors.left: parent.left
    anchors.right:parent.right
    height:60
    width:165
    //第一排窗口的设置
    Row{
        id:miniRow
        spacing: 15
        anchors.verticalCenter: parent.verticalCenter
        anchors.right:parent.right
        anchors.rightMargin: 0.02*window.width
        //投屏
        Image {
            id: miniImg
            anchors.verticalCenter: parent.verticalCenter
            source: "qrc:/img/Resources/title/mini.png"
            layer.enabled: true
            layer.effect: MultiEffect {
                id: miniEffect
                // 💡 注意：千万不要写 source: miniImg
                // 💡 只要鼠标在区域内，直接设为 1.0，移开就变回 0.0
                colorization: miniArea.containsMouse ? 1.0 : 0.0
                colorizationColor: "white"
            }
            MouseArea {
                id: miniArea // 给个 id 方便上面引用
                anchors.fill: parent
                hoverEnabled: true // 必须开启悬浮检测
            }
        }
        //最小化
        Rectangle{
            id:miniRec
            anchors.verticalCenter: parent.verticalCenter
            width: 20
            height: 2
            color: "#75777f"
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered:{
                    miniRec.color = "white"
                }
                onExited:{
                    miniRec.color = "#75777f"
                }
                onClicked: {
                    window.showMinimized()
                }
            }
        }
        //最大化
        Rectangle{
            id:maxRec
            anchors.verticalCenter: parent.verticalCenter
            width: 20
            height: width
            radius: 2
            border.width: 1.5
            border.color: "#75777f"
            color: "transparent"
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered:{
                    maxRec.border.color = "white"
                }
                onExited:{
                    maxRec.border.color = "#75777f"
                }
                onClicked: {
                    window.showFullScreen()
                }
            }
        }
        //关闭
        Image {
            id: closeImg
            anchors.verticalCenter: parent.verticalCenter
            source: "qrc:/img/Resources/title/close.png"
            layer.enabled: true
            layer.effect: MultiEffect {
                id: closeEffect
                // 💡 同理，删掉 source: closeImg
                colorization: closeArea.containsMouse ? 1.0 : 0.0
                colorizationColor: "white"
            }
            MouseArea {
                id: closeArea
                anchors.fill: parent
                hoverEnabled: true
                onClicked: window.close()
            }
        }
    }
}
