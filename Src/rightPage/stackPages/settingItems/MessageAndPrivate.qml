import QtQuick 2.15
import QtQuick.Controls
import "../../../basic"
import "../../../commonUI"
Item{
    id:messageAndPrivate
    anchors.left: parent.left
    anchors.right: parent.right
    height: 310
    Label{
        id: messageAndPrivateLabel
        text: "消息与隐私"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color:"white"
    }
    Item{
        anchors.left: messageAndPrivateLabel.right
        anchors.right: parent.right
        height: 150
        anchors.leftMargin: 100
        Column{
            anchors.fill: parent
            spacing: 30

            //私信
            Row{
                spacing: 20
                Label{
                    id:privateMessage
                    text: "私信"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                    anchors.verticalCenter: parent.verticalCenter
                }

                ButtonGroup{
                    id:btnGroup
                }

                // 第一个单选按钮
                RadioButton {
                    checked: true
                    text: "所有人"
                    ButtonGroup.group: btnGroup
                    anchors.verticalCenter: parent.verticalCenter
                }

                // 第二个单选按钮
                RadioButton {
                    text: "我关注的人"
                    ButtonGroup.group: btnGroup
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            //我的听歌排行榜
            Row{
                spacing: 20
                Label{
                    id:rankLabel
                    text: "我的听歌排行榜"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                    anchors.verticalCenter: parent.verticalCenter
                }

                ButtonGroup{
                    id:btnGroup2
                }

                // 第一个单选按钮
                RadioButton {
                    checked: true
                    text: "所有人可见"
                    ButtonGroup.group: btnGroup2
                    anchors.verticalCenter: parent.verticalCenter
                }

                // 第二个单选按钮
                RadioButton {
                    text: "我关注的人可见"
                    ButtonGroup.group: btnGroup2
                    anchors.verticalCenter: parent.verticalCenter
                }

                // 第三个单选按钮
                RadioButton {
                    text: "仅自己可见"
                    ButtonGroup.group: btnGroup2
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            //个性化服务
            Row{
                spacing: 20
                Label{
                    id:server
                    text: "个性化服务"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                    anchors.verticalCenter: parent.verticalCenter
                }

                ButtonGroup{
                    id:btnGroup3
                }

                // 第一个单选按钮
                RadioButton {
                    checked: true
                    text: "开启"
                    ButtonGroup.group: btnGroup3
                    anchors.verticalCenter: parent.verticalCenter
                }

                // 第二个单选按钮
                RadioButton {
                    text: "<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">关闭</span><span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">（关闭后，即不会使用你的个性化信息提供个性化功能 ）</span>"
                    ButtonGroup.group: btnGroup3
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            //通知
            Row{
                spacing: 20
                Label{
                    id:info
                    text: "通知"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                    anchors.verticalCenter: parent.verticalCenter
                }

                CheckBox{
                    selected:true
                    textFormat: 1
                    text: "歌单被收藏"
                }
                CheckBox{
                    selected:true
                    textFormat: 1
                    text: "收到赞"
                }
                CheckBox{
                    selected:true
                    textFormat: 1
                    text: "新粉丝"
                }
                CheckBox{
                    selected:true
                    textFormat: 1
                    text: "每日推荐"
                }
            }

            //通知 | 黑名单
            Row{
                spacing: 20
                Label{
                    id:info2
                    text: "通知"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Label{
                    id:black
                    text: "黑名单"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"white"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Label{
                    id:look
                    text: "查看"
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    color:"#7a7a7f"
                    anchors.verticalCenter: parent.verticalCenter
                }

            }
        }
    }

    //分割线
    SplitLine{}
}
