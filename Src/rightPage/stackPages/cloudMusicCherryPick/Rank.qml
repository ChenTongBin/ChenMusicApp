import QtQuick 2.15

Rectangle{
    property string pageUrl: "qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/Rank.qml"

    Text {
        id: name
        text: qsTr("排行榜")
        color: "black"
        font.pixelSize: 32
        anchors.centerIn: parent
    }
}
