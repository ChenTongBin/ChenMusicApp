import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import Qt.labs.platform
import "../../basic"
import "./settingItems"
import "../../commonUI"
Item {

    property string pageUrl: "qrc:/Src/rightPage/stackPages/settings.qml"

    Connections {
        target: BasicConfig
        function onOpenColorSelectPopup() {
            colorSelect.open()
        }
    }

    Item{
        anchors.fill: parent
        anchors.leftMargin: 40
        anchors.topMargin: 30
        //设置
        Label{
            id:settingMainTitle
            color:"white"
            font.bold: true
            text: "设置"
            font.pixelSize: 32
            font.family: BasicConfig.commFont
            anchors.left: parent.left
            anchors.top: parent.top
        }
        //各设置名称
        Flow{
            id:settingTileFlow
            anchors.left: settingMainTitle.left
            anchors.top: settingMainTitle.bottom
            anchors.topMargin: 25
            height: 25
            spacing: 20
            Repeater{
                id:selectorRep
                anchors.fill: parent
                model:["账号","常规","系统","播放","消息与隐私","快捷键","音质与下载","桌面歌词","工具","关于周易云音乐"]
                property int selectedIndex: 0
                Item{
                    height: 40
                    width: selectorLabel.implicitWidth
                    Label{
                        id: selectorLabel
                        text: modelData
                        font.pixelSize: 20
                        font.bold: true
                        font.family: BasicConfig.commFont
                        color: selectorRep.selectedIndex === index ? "white" :
                                                                     (mouseArea.containsMouse ? "#b9b9ba" : "#a1a1a3")
                        anchors.centerIn: parent
                    }
                    //设置下面的红线
                    Rectangle{
                        visible: selectorRep.selectedIndex === index
                        anchors.left: selectorLabel.left
                        anchors.right: selectorLabel.right
                        anchors.top: selectorLabel.bottom
                        anchors.leftMargin: selectorLabel.implicitWidth/selectorLabel.font.pixelSize * 2
                        anchors.rightMargin: selectorLabel.implicitWidth/selectorLabel.font.pixelSize * 2
                        anchors.topMargin: 3
                        height: 3
                        color: "#eb4d44"
                    }
                    MouseArea{
                        id:mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered:cursorShape = Qt.PointingHandCursor
                        onExited:cursorShape = Qt.ArrowCursor
                        onClicked: {
                            selectorRep.selectedIndex = index
                        }
                    }
                }
            }
        }

        //分割线
        SplitLine{
            id:cutLine01
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: settingTileFlow.bottom
            anchors.topMargin: 20
        }

        //设置详情区域
        Flickable{
            id:flick
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: cutLine01.bottom
            anchors.bottom: parent.bottom
            anchors.topMargin: 10
            contentHeight: 4850
            clip: true
            ScrollBar.vertical: ScrollBar{
                anchors.right: parent.right
                anchors.rightMargin: 5
                width: 10
                contentItem: Rectangle{
                    visible: parent.active
                    implicitWidth: 10
                    radius: 4
                    color: "#42424b"
                }
            }

            //列布局 设置的详细内容
            Column{
                anchors.fill: parent
                anchors.topMargin: 30
                spacing: 30

                //账号
                Counter{
                    id:counter
                }

                //常规
                Common{
                    id:common
                }

                //系统
                SystemConfig{
                    id:systemConfig
                }

                //播放
                Broadcast{
                    id:broadcast
                }

                //消息与隐私
                MessageAndPrivate{
                    id:messageAndPrivate
                }

                //快捷键
                ShotCut{
                    id:shotCut
                }

                //音质与下载
                MusicLoad{
                    id:musicLoad
                }

                //桌面歌词
                DesktopSing{
                    id:desktopSing
                }

                //工具
                Tool{
                    id:tool
                }

                //关于陈易云音乐
               AboutMusic{
                   id:aboutMusic
               }
            }
        }
    }
}