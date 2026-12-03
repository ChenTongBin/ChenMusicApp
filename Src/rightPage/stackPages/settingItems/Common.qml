import QtQuick 2.15
import QtQuick.Controls.Basic
import "../../../basic"
import "../../../commonUI"
Item{
    anchors.left: parent.left
    anchors.right: parent.right
    height: 420

    Label{
        id: counterTitleLabel
        text: "常规"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color:"white"
    }

    Label{
        id: counterDescriptionLabel
        font.pixelSize: 18 // 这个属性在 RichText 模式下其实会被 HTML 里的 font-size 覆盖
        font.family: BasicConfig.commFont
        anchors.verticalCenter: counterTitleLabel.verticalCenter
        anchors.left: counterTitleLabel.right
        anchors.leftMargin: 150
        color:"#e8e8e8"
        textFormat: Text.RichText

        text: "<span style=\"font-size: 20px;color: white;font-family:'黑体';font-bold:true;\">字体选择</span>" +
              "<span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">(如果字体显示不清晰，请在控制面板-字体设置中启动系统ClearType设置)</span>"
    }

    //字体选择
    ComBox{
        id:fontSelectorCbx
        anchors.left: counterDescriptionLabel.left
        anchors.top: counterDescriptionLabel.bottom
    }

    //选项
    Column{
        id:commonOtherSettingsColumn
        anchors.left: fontSelectorCbx.left
        anchors.right: parent.right
        anchors.top: fontSelectorCbx.bottom
        anchors.topMargin: 40
        anchors.bottom: parent.bottom
        spacing: 30
        Repeater{
            model: [
                "<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">开机自动运行</span>",
                "<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">将网易云音乐设置为默认播放器</span>",
                "<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">开启GPU加速</span><span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">(若软件黑屏，请关闭GPU加速尝试解决)</span>",
                "<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">禁用动画效果</span><span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">(减少部分资源占用)</span>",
                "<span style=\"font-size: 20px;color: #ddd;font-family:'黑体';font-bold:true;\">禁用系统缩放比例</span><span style=\"font-size: 20px;color: #89898c;font-family:'黑体';\">(减少部分资源占用)</span><br><span>*高清屏适配，禁用后建议重启软件</span>"
            ]

            CheckBox{
                text: modelData
                textFormat: 1
            }
        }
    }

    //分割线
    SplitLine{}
}
