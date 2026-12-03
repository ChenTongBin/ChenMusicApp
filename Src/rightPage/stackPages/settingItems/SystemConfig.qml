import QtQuick 2.15
import QtQuick.Controls.Basic
import "../../../commonUI"
Item{
    id:system
    anchors.left: parent.left
    anchors.right: parent.right
    height: 210

    Label{
        id: sysTitleLabel
        text: "系统"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color:"white"
    }

    //定时关闭
    Item{
        id:timerCloseItems
        anchors.left: sysTitleLabel.right
        anchors.right: parent.right
        height: 150
        anchors.leftMargin: 150

        Column{
            anchors.fill: parent
            spacing: 20

            CheckBox{
                id:sysCbx
                width: 100
                height: 30
                textColor: "white"
                anchors.left: parent.left
                text: "开启定时关闭软件"
            }
            Row{
                spacing: 10
                anchors.left: parent.left

                Label{
                    text: "剩余关闭时间"
                    font.pixelSize: 18
                    font.bold: true
                    font.family: "黑体"
                    color:"#ddd"
                    verticalAlignment: Text.AlignVCenter
                    anchors.verticalCenter: parent.verticalCenter
                }

                ComBox{
                    text: "0"
                    height: 30
                    width: 150
                    model: ListModel{}
                        anchors.verticalCenter: parent.verticalCenter
                        Component.onCompleted: {
                            for(let i = 0; i < 24 ;++i){
                                model.append({"modelData":i})
                            }
                        }

                }

                Label{
                    text: "小时"
                    font.pixelSize: 18
                    font.bold: true
                    font.family: "黑体"
                    color:"#ddd"
                    verticalAlignment: Text.AlignVCenter
                    anchors.verticalCenter: parent.verticalCenter
                }

                ComBox{
                    text: "0"
                    height: 30
                    width: 150
                    model: ListModel{}
                        anchors.verticalCenter: parent.verticalCenter
                        Component.onCompleted: {
                            for(let i = 0; i < 60 ;++i){
                                model.append({"modelData":i})
                            }
                        }

                }

                Label{
                    text: "分钟"
                    font.pixelSize: 18
                    font.bold: true
                    font.family: "黑体"
                    color:"#ddd"
                    verticalAlignment: Text.AlignVCenter
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            CheckBox{
                id:sysShutDownCbx
                width: 100
                height: 30
                textColor: "white"
                anchors.left: parent.left
                enabled: false
                text: "关闭软件同时关机"
            }
        }
    }

    //单选
    Row{
        id:closePanRow
        anchors.left: timerCloseItems.left
        anchors.top: timerCloseItems.bottom
        spacing: 30

        Label{
            id:closeLabel
            text: "关闭主面板"
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 20
            font.bold: true
            font.family: "黑体"
            color:"#ddd"
        }

        ButtonGroup{
            id:btnGroup
        }

        // 第一个单选按钮
        RadioButton {
            text: "最小化到系统托盘"
            ButtonGroup.group: btnGroup
        }

        // 第二个单选按钮
        RadioButton {
            text: "退出云音乐"
            ButtonGroup.group: btnGroup
        }
    }

    //分割线
    SplitLine{}
}
