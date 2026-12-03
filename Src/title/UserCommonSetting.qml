import QtQuick 2.15
import QtQuick.Effects
import QtQuick.Controls
import "../basic"
//登录
Row{
    id:othersRow
    spacing: 5
    anchors.verticalCenter: maxAndmin.verticalCenter
    anchors.right: maxAndmin.left
    anchors.rightMargin: 10
    //VIP
    Item{
        width:140
        height: 30
        anchors.verticalCenter: parent.verticalCenter
        Row{
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8
            //圆形图标
            Rectangle{
                id:userIconRect
                width: 25
                height: width
                radius: width/2
                color:"#2d2d37"
                Image{
                    scale: 0.7
                    anchors.centerIn: parent
                    source: "qrc:/img/Resources/title/user.png"
                }
            }
            //未登录文本
            Text{
                id:loadStateText
                text:"未登录"
                color:"#75777f"
                font.pixelSize: 14
                font.family: "微软雅黑 Light"
                anchors.verticalCenter: userIconRect.verticalCenter
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered:{
                        loadStateText.color = "white"
                        cursorShape =  Qt.PointingHandCursor
                    }
                    onExited:{
                        loadStateText.color = "#75777f"
                        cursorShape = Qt.ArrowCursor
                    }
                    onClicked: {
                        loginPopup.open()
                    }
                }
            }
            //会员标识
            Item{
                height: userIconRect.height
                width: loadStateText.implicitWidth * 1.2
                anchors.verticalCenter: parent.verticalCenter
                Rectangle{
                    id:vipRect
                    width: parent.width
                    height: 12
                    radius: height/2
                    color:"#dadada"
                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                    Label{
                        text: "VIP开通"
                        anchors.left: parent.left
                        anchors.leftMargin: parent.radius * 2 + 5
                        color:"#f8f9f9"
                        font.pixelSize: parent.height/2 + 2
                        font.family: "微软雅黑 Light"
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
                Rectangle{
                    id:bgBordRect
                    width:vipRect.height + 4
                    height: width
                    radius: width/2
                    color: "#dadada"
                    border.width: 1
                    border.color: "#13131a"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
    //登录下拉
    Image{
        id:loginImg
        anchors.verticalCenter: parent.verticalCenter
        source: "qrc:/img/Resources/title/arrow.png"
        rotation:-90
        layer.enabled: true
        layer.effect: MultiEffect {
            id: loginEffect
            colorization: loginArea.containsMouse ? 1.0 : 0.0
            colorizationColor: "white"
        }
        MouseArea {
            id: loginArea // 给个 id 方便上面引用
            anchors.fill: parent
            hoverEnabled: true // 必须开启悬浮检测
        }
    }
    //消息中心
    Image{
        id:messageImg
        scale:0.7
        anchors.verticalCenter: parent.verticalCenter
        source: "qrc:/img/Resources/title/message.png"
        layer.enabled: true
        layer.effect: MultiEffect {
            id: messageEffect
            colorization: messageArea.containsMouse ? 1.0 : 0.0
            colorizationColor: "white"
        }
        MouseArea {
            id: messageArea // 给个 id 方便上面引用
            anchors.fill: parent
            hoverEnabled: true // 必须开启悬浮检测
        }
    }
    //设置
    Image{
        id:settingImg
        scale:0.7
        anchors.verticalCenter: parent.verticalCenter
        source: "qrc:/img/Resources/title/setting.png"
        layer.enabled: true
        layer.effect: MultiEffect {
            id: settingEffect
            colorization: settingArea.containsMouse ? 1.0 : 0.0
            colorizationColor: "white"
        }
        MouseArea {
            id: settingArea // 给个 id 方便上面引用
            anchors.fill: parent
            hoverEnabled: true // 必须开启悬浮检测

            onEntered: cursorShape = Qt.PointingHandCursor
            onExited: cursorShape = Qt.ArrowCursor

            onClicked: {
                mainStackView.push("qrc:/Src/rightPage/stackPages/settings.qml")
                BasicConfig.behaviorStack.push(()=>mainStackView.pop() ) //function aaa(){mainStackView.pop()}
            }
        }
    }
    //换肤
    Image{
        id:skinImg
        scale:0.7
        anchors.verticalCenter: parent.verticalCenter
        source: "qrc:/img/Resources/title/skin.png"
        layer.enabled: true
        layer.effect: MultiEffect {
            id: skinEffect
            colorization: skinArea.containsMouse ? 1.0 : 0.0
            colorizationColor: "white"
        }
        MouseArea {
            id: skinArea // 给个 id 方便上面引用
            anchors.fill: parent
            hoverEnabled: true // 必须开启悬浮检测
        }
    }
    //分割线
    Rectangle{
        height: 24
        width: 1
        color:"#2d2d37"
        anchors.verticalCenter: parent.verticalCenter
    }
}