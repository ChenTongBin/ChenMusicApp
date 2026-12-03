import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import "../../../basic"
import "../../../commonUI"
Item{
    anchors.left: parent.left
    anchors.right: parent.right
    height: 180
    Label{
        id: chenMusic
        text: "关于陈易云音乐"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color:"white"
    }
    Item{
        anchors.left: chenMusic.right
        anchors.top: chenMusic.bottom
        Column{
            spacing:30

            //版本更新
            Row{
                spacing: 20
                Row{
                    id:editionRow
                    spacing: 20
                    Label{
                        id: edition
                        font.pixelSize: 18 // 这个属性在 RichText 模式下其实会被 HTML 里的 font-size 覆盖
                        font.family: BasicConfig.commFont
                        color:"#e8e8e8"
                        textFormat: Text.RichText
                        text:"<span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">(当前版本3.0.1)(64位)(Build：123236)Pathc:123456</span>"
                    }
                }
                Row{
                    anchors.verticalCenter: editionRow.verticalCenter
                    spacing:20
                    Repeater{
                        model: ["检查更新","意见反馈","版本记录"]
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

            //两个按钮
            Row{
                spacing:100
                Repeater{
                    model: ["自动更新","有版本时提醒我"]
                    RadioButton{
                        text:modelData
                        checked: true
                        autoExclusive: false
                    }
                }
            }

            //下载客户端
            Row{
                spacing: 20
                Label{
                    id: load
                    text: "下载移动客户端"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                }
                Repeater{
                    model: ["iPhone版","iPad版","Andriod版","WP版"]
                    Rectangle{
                        width: 100
                        height: 30
                        radius: 15
                        color: "#e84d5f"
                        anchors.verticalCenter: load.verticalCenter
                        Label{
                            text: modelData
                            font.pixelSize: 18
                            font.family: BasicConfig.commFont
                            anchors.centerIn: parent
                            color:"white"
                        }

                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                parent.opacity = 0.8
                                cursorShape = Qt.PointingHandCursor
                            }
                            onExited: {
                                parent.opacity = 1
                                cursorShape = Qt.ArrowCursor
                            }
                        }
                    }
                }
            }

            //底部的条款说明
            Row{
                spacing: 15
                Repeater{
                    model: ["《陈易云音乐官网》","《陈易云音乐社区管理细则》","《服务条款》","《隐私政策》","《儿童隐私政策》"]
                    Label{
                        text: modelData
                        color:"white"
                        font.pixelSize: 15
                        font.bold: true
                        font.family: "黑体"
                        Rectangle{
                            width: parent.implicitWidth
                            anchors.top: parent.bottom
                            height: 1
                            color: "white"
                        }
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                parent.opacity = 0.8
                                cursorShape = Qt.PointingHandCursor
                            }
                            onExited: {
                                parent.opacity = 1
                                cursorShape = Qt.ArrowCursor
                            }
                        }
                    }
                }
            }
        }
    }
}
