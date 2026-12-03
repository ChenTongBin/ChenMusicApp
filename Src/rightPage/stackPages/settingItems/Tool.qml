import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import "../../../basic"
import "../../../commonUI"
Item{
    anchors.left: parent.left
    anchors.right: parent.right
    height: 180
    Label{
        id: counterTitleLabel
        text: "工具"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color:"white"
    }

    Item{
        id:http
        anchors.left: counterTitleLabel.right
        anchors.top: parent.top
        anchors.leftMargin: 100
        Row{
            spacing: 40
            Label{
                id: httpAgent
                text: "http代理"
                font.pixelSize: 20
                font.bold: true
                font.family: "黑体"
                //anchors.left: parent.left
                color:"white"
            }
            Row{
                anchors.verticalCenter: httpAgent.verticalCenter
                spacing:10
                Repeater{
                    model: ["不适用代理","使用IE代理设置","自定义代理"]
                    RadioButton{
                        text:modelData
                        // autoExclusive: false //关掉自动分组
                    }
                }
            }

            Row{
                anchors.verticalCenter: httpAgent.verticalCenter
                spacing:20
                Repeater{
                    model: ["测试","确定"]
                    Rectangle{
                        height: 30
                        width: 100
                        radius: 15
                        color: "transparent"
                        border.width: 1
                        border.color: BasicConfig.fieldBgBordColor

                        Label{
                            text: modelData
                            font.pixelSize: 20
                            font.family: "黑体"
                            anchors.centerIn: parent
                            anchors.topMargin: 20
                            color:"white"
                        }

                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                parent.color = BasicConfig.commGray
                                cursorShape = Qt.PointingHandCursor
                            }
                            onExited: {
                                parent.color = "transparent"
                                cursorShape = Qt.ArrowCursor
                            }
                        }
                    }
                }
            }

        }
    }

    Item{
        anchors.top: http.bottom
        anchors.topMargin: 70
        anchors.left: http.left
        Column{
            spacing:20
            Label{
                id: musicSet
                text: "音乐云盘设置"
                font.pixelSize: 20
                font.bold: true
                font.family: "黑体"
                //anchors.left: parent.left
                color:"white"
            }

            CheckBox{
                text:"本地音乐添加到歌单后，将文件上传至云盘，可多端同步歌单，播放下载"
                selected: true
            }
        }
    }
    //分割线
    SplitLine{}
}
