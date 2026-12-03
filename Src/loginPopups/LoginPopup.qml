import QtQuick 2.15
import QtQuick.Controls
Popup{
    id:loginPopup
    anchors.centerIn: parent
    width: 486
    height: 638
    closePolicy: Popup.NoAutoClose
    //触发信号
    onOpened: {
        showAnimation.restart()
    }
    background: Rectangle{
        anchors.fill: parent
        color: "#1b1b23"
        radius: 10
        border.width: 1
        border.color: "#75777f"
        Image {
            scale: 1.5
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 30
            anchors.rightMargin: 30
            source: "qrc:/img/Resources/title/close.png"
            MouseArea{
                anchors.fill: parent
                onEntered: {
                    cursorShape = Qt.PointingHandCursor
                hoverEnabled: true
                }
                onExited: {
                    cursorShape = Qt.ArrowCursor
                }
                onClicked: {
                    loginPopup.close()
                }
            }
        }
        //标题
        Label{
            id:loginText
            text: "扫码登录"
            color: "white"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 100
            font.bold: true
            font.family: "黑体"
            font.pixelSize: 32
        }
        //二维码下面的文字
        Label{
            visible: qrcode.scale === 0.2 || qrcode.scale === 0.3
            anchors.top: qrcode.bottom
            anchors.topMargin:showAnimation.showFlag? -320:-290
            anchors.horizontalCenter: qrcode.horizontalCenter
            width: qrcode.scale === 0.2?200:300
            wrapMode: Text.WrapAnywhere
            horizontalAlignment: Text.AlignHCenter
            textFormat: Text.RichText
            text: "<span style=\"font-size: 20px;color: #75777f;font-family: '微软雅黑 Light';\">使用</span>" +
                  "<a href=\"https://www.baidu.com\" style=\"text-decoration: none;\">" +
                  "<span style=\"font-size: 20px;color: cornflowerblue;font-family: '微软雅黑 Light';cursor:pointer;\">账号密码</span>" +
                  "</a>" +
                  "<span style=\"font-size: 20px;color: #75777f;font-family: '微软雅黑 Light';\">扫码登录</span>"
        }
        //两张图片
        Image {
            id: pic
            x:30
            y:150
            scale: 0.8
            source: "/img/Resources/mianPopups/ele_001.png"
        }

        Image{
            id:qrcode
            x:-50
            y:0
            scale: 0.2
            source: "/img/Resources/mianPopups/qrcode.jpg"
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    showAnimation.showFlag = true
                    showAnimation.start()
                }
                onExited: {
                    showAnimation.showFlag = false
                    showAnimation.start()
                }
            }
        }
        ParallelAnimation{
            id:showAnimation
            property bool showFlag: false
            NumberAnimation{
                target: pic
                property: "x"
                duration: 500
                from:showAnimation.showFlag ? (loginPopup.width-pic.implicitWidth)/2 : 10
                to:showAnimation.showFlag ? 10 : (loginPopup.width-pic.implicitWidth)/2
            }
            NumberAnimation{
                target: pic
                property: "y"
                duration: 500
                from: showAnimation.showFlag?100:130
                to:showAnimation.showFlag?130:100
            }
            NumberAnimation{
                target: pic
                property: "opacity"
                duration: 500
                from:showAnimation.showFlag?0:1
                to:showAnimation.showFlag?1:0
            }
            NumberAnimation {
                target: qrcode
                property: "y"
                duration: 500
                from: showAnimation.showFlag?(loginPopup.height-qrcode.implicitHeight)/2:-130
                to:showAnimation.showFlag?-130:(loginPopup.height-qrcode.implicitHeight)/2
            }
            NumberAnimation {
                target: qrcode
                property: "x"
                duration: 500
                from:showAnimation.showFlag?-150:-50
                to:showAnimation.showFlag?-50:-150
            }
            NumberAnimation {
                target: qrcode
                property: "scale"
                duration: 500
                from:showAnimation.showFlag? 0.3:0.2
                to:showAnimation.showFlag?0.2:0.3
            }
        }
        //选择登录方式文本
        Text {
            color: "#75777f"
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 50
            anchors.horizontalCenter: parent.horizontalCenter
            text: "选择其他方式登录 >"
            font.pixelSize: 20
            font.family: "微软雅黑 Light"
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    cursorShape = Qt.PointingHandCursor
                }
                onExited: {
                    cursorShape = Qt.ArrowCursor
                }
                onClicked: {
                    loginPopup.close()
                    loginByOtherMeansPopup.open()
                }
            }
        }
    }
}
