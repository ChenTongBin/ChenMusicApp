import QtQuick 2.15
import QtQuick.Controls.Basic
import "../basic"
ComboBox{
    id:fontSelectorCbx
    width: 150
    height: 30
    leftPadding: 10
    // anchors.left: counterDescriptionLabel.left
    // anchors.top: counterDescriptionLabel.bottom
    anchors.topMargin: 20
    property real indicatorRotation: 90
    property int aveHeight: count < 8 ? count * 50 : 210
    property string text : "默认"
    background: Rectangle{
        anchors.fill: parent
        radius: parent.height/2
        border.width: 1
        border.color: "#28282e"
        color: "#1a1a20"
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
                fontSelectorCbx.popup.open()
            }
        }
    }

    indicator: Label{
        text: ">"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.verticalCenter: parent.verticalCenter
        rotation: fontSelectorCbx.indicatorRotation
        color: "#e9e9e9"
    }

    contentItem: Text {
        text: fontSelectorCbx.text
        color: "white"
        font.pixelSize: 16
        font.family: BasicConfig.commFont
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    model: ["默认","仿宋","华文中宋","华文仿宋","华文宋体","华文新魏","华文楷体","华文细黑",
        "华文行书","华文楷书","宋体","幼圆","微软雅黑","微软雅黑 Light","新宋体","方正姚体","方正舒体"]

    popup: Popup{
        id:ppp
        y:parent.height + 5
        width: parent.width
        height: fontSelectorCbx.aveHeight
        onOpened:{
            fontSelectorCbx.indicatorRotation = -90
        }
        onClosed:{
            fontSelectorCbx.indicatorRotation = 90
        }
        background: Rectangle{
            anchors.fill: parent
            radius: 10
            color:"#2d2d37"
            clip:true

        }
        ListView{
            clip: true
            anchors.fill: parent
            model:fontSelectorCbx.model
            ScrollBar.vertical: ScrollBar{//自定义ScrollView滚动条，不然访问不到
                id:cusScrollBar
                width: 10
                policy:ScrollBar.AsNeeded
                contentItem: Rectangle {
                    visible: parent.active
                    color: "#42424b"
                }
            }
            delegate: Rectangle{
                width: fontSelectorCbx.width -20
                height: 40
                color:"transparent"
                Text {
                    color:"#d6d6d8"
                    text: modelData
                    font.pixelSize: 16
                    anchors.left: parent.left
                    anchors.leftMargin: 10
                    anchors.verticalCenter: parent.verticalCenter
                    font.family: BasicConfig.commFont
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        parent.color = "#393943"
                        cursorShape = Qt.PointingHandCursor
                    }
                    onExited: {
                        parent.color = "transparent"
                        cursorShape = Qt.ArrowCursor
                    }
                    onClicked: {
                        fontSelectorCbx.text = modelData
                        fontSelectorCbx.popup.close()
                    }
                }
            }
        }

    }
}