import QtQuick 2.15
import QtQuick.Controls
import "../basic"
//CheckBox
Item{
    id:checkBox
    property string text: ""
    property color textColor: "#ddd"
    property int textFormat : 0 //0表示正常 1表示富文本
    height:25
    width:rect.width + label.implicitWidth + 10
    // 把内部的 selected 暴露出来
    property alias selected: rect.selected
    Row{
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: 10
        Rectangle{
            id:rect
            width: 20
            height: width
            radius: 2
            color: selected?"#eb4d44":"transparent"
            border.color:selected?"#7a7a7f":"#2f2f34"
            border.width: 1
            property bool selected: false
            Label{
                id:selectedLabel
                visible: parent.selected
                color:"white"
                font.bold: true
                text: "√"
                font.pixelSize: 18
                font.family: BasicConfig.commFont
                anchors.centerIn: parent
            }

        }
        Label{
            id:label
            color:checkBox.enabled? checkBox.textColor:"#2f2f34"
            font.bold: true
            text: checkBox.text
            font.pixelSize: 20
            font.family: BasicConfig.commFont
            anchors.verticalCenter: rect.verticalCenter
            anchors.top: rect.top
            textFormat: checkBox.textFormat === 0?Text.Normal:Text.RichText
        }
    }
    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            cursorShape = checkBox.enabled?Qt.PointingHandCursor:Qt.ForbiddenCursor
        }
        onExited: {
            cursorShape = Qt.ArrowCursor
        }
        onClicked: {
            rect.selected = !rect.selected
        }
    }
}