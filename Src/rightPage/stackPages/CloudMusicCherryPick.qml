import QtQuick 2.15
import QtQuick.Controls 2.15
import "../../basic"
Item {
    id: cloudMusicCherryPickRoot

    Item {
        anchors.fill: parent
        anchors.leftMargin: 36
        anchors.topMargin: 24

        //顶部标题导航
        Flow {
            id: titleFlow
            anchors.left: parent.left
            anchors.top: parent.top
            height: 25
            spacing: 20

            ListModel{
                id:listModel
                ListElement{name:"精选";src:"qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/CherryPick.qml"}
                ListElement{name:"歌单广场";src:"qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/SingSquare.qml"}
                ListElement{name:"排行榜";src:"qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/Rank.qml"}
                ListElement{name:"歌手";src:"qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/Singer.qml"}
            }

            Repeater {
                id: selectorRep
                anchors.fill: parent
                model: listModel//["精选", "歌单广场", "排行榜", "歌手"]
                property int selectedIndex: 0

                Item {
                    height: 40 // 子项高度是 40
                    width: selectorLabel.implicitWidth + 10

                    Label {
                        id: selectorLabel
                        text: name
                        font.pixelSize: 20
                        font.bold: true
                        font.family: "黑体"
                        anchors.centerIn: parent
                        color: selectorRep.selectedIndex === index ? "white" :
                                                                     (mouseArea.containsMouse ? "#b9b9ba" : "#a1a1a3")
                    }

                    Rectangle {
                        visible: selectorRep.selectedIndex === index
                        anchors.left: selectorLabel.left
                        anchors.right: selectorLabel.right
                        anchors.top: selectorLabel.bottom
                        // anchors.leftMargin: selectorLabel.implicitWidth / selectorLabel.font.pixelSize * 2
                        // anchors.rightMargin: selectorLabel.implicitWidth / selectorLabel.font.pixelSize * 2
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

                            //保存索引（为后续返回时红线能够正常回退到当前页面导航下）
                            if(selectorRep.selectedIndex === index){
                                console.log("已经是当前index，不再添加")
                            }
                            else{
                                BasicConfig.num.push(selectorRep.selectedIndex)
                            }

                            //这个是点击时红线跟随点击的导航
                            selectorRep.selectedIndex = index

                            // 核心判断：如果当前页面存在，且它记下的 url 刚好等于你要 push 的 src，就不跳转
                            if (cloudMusicChrryPickStackView.currentItem && cloudMusicChrryPickStackView.currentItem.pageUrl === src) {
                                console.log("已经是当前页面，忽略本次点击")
                                return // 直接结束，不执行 push
                            }

                            // 否则，正常 push
                            cloudMusicChrryPickStackView.push(src)
                            console.log("添加页面")

                            //将这个函数存入数组栈，后续方便出栈执行
                            BasicConfig.behaviorStack.push(function(){
                                cloudMusicChrryPickStackView.pop(src);
                                selectorRep.selectedIndex = BasicConfig.num.pop()
                            })
                        }
                    }
                }
            }
        }

        //标题导航下部的StackView
        StackView{
            id:cloudMusicChrryPickStackView
            anchors.top: titleFlow.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.topMargin: 20
            anchors.leftMargin: -36
            clip: true
            initialItem: "qrc:/Src/rightPage/stackPages/cloudMusicCherryPick/CherryPick.qml"
        }
    }
}
