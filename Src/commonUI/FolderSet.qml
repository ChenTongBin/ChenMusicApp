import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
 import Qt.labs.platform
import "../basic"
Item{
    property string text: ""
    Label{
        id: downCataLabel
        //textFormat: floderItemRoot.textFormat
        text: parent.text
        anchors.left: parent.left
        color:"white"
        font.pixelSize: 20
        font.family: "黑体"
    }

    Label{
        id: cataLabel
        text: "E:\\CloudMusic"
        font.pixelSize: 20
        font.family: "黑体"
        width: 200
        anchors.left: downCataLabel.left
        anchors.top: downCataLabel.bottom
        anchors.topMargin: 20
        color:"white"
        elide: Text.ElideRight
    }

    Rectangle{
        id: openFloderRect
        height: 30
        width: 100
        radius: 15
        anchors.left: cataLabel.right
        anchors.leftMargin: 10 //(cataLabel.implicitWidth > 200 ? 200 : cataLabel.implicitWidth)
        anchors.verticalCenter: cataLabel.verticalCenter
        color: "transparent"
        border.width: 1
        border.color: BasicConfig.fieldBgBordColor

        Label{
            text: "更改目录"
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
            onClicked:{
                folderDialog.open();
            }
        }
    }

    FolderDialog{
        id:folderDialog
        onAccepted: {
            let s = String(folderDialog.currentFolder)
            let sl = s.slice(8)
            cataLabel.text = sl
        }
    }
}
