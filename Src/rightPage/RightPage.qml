import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Effects

//右边边框
Rectangle{
    id:rightRect
    anchors.left: leftRect.right
    anchors.right: parent.right
    anchors.top: parent.top
    anchors.bottom:bottomRect.top
    color: "#13131a"

    //标题区域
    TopTitle{
        id:titleArea
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 60
    }

    //栈
    StackView{
        id:mainStackView
        anchors.top: titleArea.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom:parent.bottom
        anchors.bottomMargin: 30
        clip: true
        initialItem:"qrc:/Src/rightPage/stackPages/CloudMusicCherryPick.qml"
    }
}