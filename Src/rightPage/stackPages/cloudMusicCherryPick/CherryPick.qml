import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import "../CherryPickItems"
import "../../../basic"
Item {

    property string pageUrl: "qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/CherryPick.qml"

    Flickable{
        id:flick
        contentHeight: 1900
        anchors.fill: parent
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
        Column{
            anchors.fill: parent
            anchors.topMargin: 30
            clip: true
            spacing: 40

            //轮播图
            CarouselImage{
                id:carouselImage
            }

            //官方歌单
            OfficeSing{
                id:officeSing
            }

            //最新音乐
            RecentMusic{
                id:recentMusic
            }

            //热门播客
            HotBroadcast{
                id:hotBroadcast
            }

            //精选有声书
            SelectSoundBook{
                id:selectSoundBook
            }
        }
    }
}
