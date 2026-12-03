import QtQuick 2.15

Rectangle{
    property string pageUrl: "qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/SingSquare.qml"

    Text {
        id: name
        text: qsTr("歌手广场")
        color: "black"
        font.pixelSize: 32
        anchors.centerIn: parent
    }
}
