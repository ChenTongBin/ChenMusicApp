import QtQuick 2.15
import QtQuick.Controls.Basic
import "../../../commonUI"
Item{
    id:broadcasst
    anchors.left: parent.left
    anchors.right: parent.right
    height: 620
    Label{
        id: broadcastLabel
        text: "播放"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color:"white"
    }

    Item{
        id:selectItem
        anchors.left: broadcastLabel.right
        anchors.right: parent.right
        height: 150
        anchors.leftMargin: 150

        Column{
            anchors.fill: parent
            spacing: 30

            CheckBox{
                textFormat: 1
                text: "程序启动时自动播放"
            }

            CheckBox{
                textFormat: 1
                text:"<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">首次进入播客时自动播放</span><span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">（不播歌时）</span>"
            }
            CheckBox{
                textFormat: 1
                text: "程序启动时记住上一次播放进度"
            }

            CheckBox{
                textFormat: 1
                text: "开启音乐淡入淡出"
            }

            CheckBox{
                textFormat: 1
                text: "平衡不同音频之间的音量大小"
            }

            //输出设备复选框
            Item{
                height: 70
                width:60
                Label{
                    id:deviceLabel
                    text: "输出设备"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    anchors.left: parent.left
                    color:"white"
                }

                ComBox{
                    anchors.top: deviceLabel.bottom
                    anchors.topMargin: 15
                    text: "DirectSound:主声音驱动程序"
                    height: 30
                    width: 250
                    model: ListModel{
                        ListElement{name:"DirectSound:主声音驱动程序"}
                        ListElement{name:"AYHB蓝牙"}
                        ListElement{name:"BIUN播放设备"}
                        ListElement{name:"系统音响"}
                        ListElement{name:"IHNBN"}
                    }
                }
            }

            //两个单选按钮
            Item{
                height: 120
                width:60
                Label{
                    id:broadcastList
                    text: "播放列表"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    anchors.left: parent.left
                    color:"white"
                }

                ButtonGroup{
                    id:btnGroup
                }

                // 第一个单选按钮
                RadioButton {
                    id:radioButton1
                    anchors.top: broadcastList.bottom
                    anchors.topMargin: 15
                    checked:true
                    text: "双击播放单曲时，用当前单曲所在的歌曲列表替换播放列表"
                    ButtonGroup.group: btnGroup
                }

                // 第二个单选按钮
                RadioButton {
                    id:radioButton2
                    anchors.top: radioButton1.bottom
                    anchors.topMargin: 15
                    text: "双击播放单曲时，仅把当前单曲添加到播放列表中"
                    ButtonGroup.group: btnGroup
                }
            }

            //播放记录
            Item{
                height: 70
                width:60
                Label{
                    id:latestLabel
                    text: "最近播放记录"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    anchors.left: parent.left
                    color:"white"
                }

                CheckBox{
                    textFormat: 1
                    anchors.top: latestLabel.bottom
                    anchors.topMargin: 15
                    text:"开启后，同步当前账号所在设备名称的最近播放记录"
                }
            }
        }

    }

    //分割线
    SplitLine{}
}
