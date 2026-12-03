import QtQuick 2.15
import QtQuick.Controls.Basic
import "../../../basic"
Item{
    anchors.left: parent.left
    anchors.right: parent.right
    height: 320

    //鼠标移入移出出现左右箭头
    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            leftIniImg.visible = true
            rightIniImg.visible = true
        }
        onExited: {
            leftIniImg.visible = false
            rightIniImg.visible = false
        }
    }

    Label{
        id:titleLabel
        text:"官方歌单>"
        font.bold: true
        color: "white"
        font.family: "黑体"
        font.pixelSize: 24
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: -20
        anchors.leftMargin: 36
    }

    //左右箭头图片
    Image {
        id:leftIniImg
        visible: false
        enabled: false
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        //y: (singerRect.height-(implicitHeight))/(2 * ((singerRect.width - 966)/1243*0.5 +1))
        source: "qrc:/img/Resources/cherryPick/leftArrow.png"
        MouseArea{
            anchors.fill: parent
            onClicked:{
                slideToAni.start()
            }
        }
    }
    Image {
        id:rightIniImg
        mirror: true
        visible: false
        //右边一开始不能设置，否则死锁
        enabled: true
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        //y: (singerRect.height-(implicitHeight))/(2 * ((singerRect.width - 966)/1243*0.5 +1))
        source: "qrc:/img/Resources/cherryPick/leftArrow.png"
        MouseArea{
            anchors.fill: parent
            onClicked:{
                slideToAni.start()
            }
        }
    }

    Item{
        anchors.left: leftIniImg.right
        anchors.right: rightIniImg.left
        anchors.rightMargin: 36
        anchors.leftMargin: 36
        anchors.top: titleLabel.bottom
        anchors.topMargin: 10
        anchors.bottom: parent.bottom


        //点击箭头动画效果
        NumberAnimation {
            id:slideToAni
            target: singerRep
            property: "x"
            duration: 500
            easing.type: Easing.InOutQuad
            from:singerRep.x < 0? 0 - 226 * singerRect.offset*2 - 40 : singerRep.x
            to:singerRep.x < 0? 0 : 0 - 226 * singerRect.offset*2 - 40
            alwaysRunToEnd: true
            onStopped:{
                rightIniImg.enabled = singerRep.x === 0
                leftIniImg.enabled = !rightIniImg.enabled
            }
        }

        //整体图片范围的Item
        Item {
            id:singerRect
            anchors.left: parent.left
            anchors.right: parent.right
            height: parent.height
            clip: true
            property real offset : ((singerRect.width - 966)/1243*0.5 +1)



            //横向放置图片的Row
            Row{
                id:singerRep
                width: parent.width
                //anchors.fill: parent
                height: parent.height
                spacing: 20

                Repeater{
                    model:ListModel{
                        id:singerDataModel
                        ListElement{src:"qrc:/Resources/cherryPick/officalSing/pic1.png";gColor:"#ff937b5f";titleText:"欧美热播2004|和Alicia Keys重温2004流行经典";sing1:"1 REAL GANGSTALOVE";sing2:"2 Devuelve...";sing3:"3 Soy No"}
                        ListElement{src:"qrc:/Resources/cherryPick/officalSing/pic2.png";gColor:"#ff7c6362";titleText:"Waterbomb音乐节|夏日女王珠莲激情开唱";sing1:"1 POP1";sing2:"2 ABCD";sing3:"3 Love Count"}
                        ListElement{src:"qrc:/Resources/cherryPick/officalSing/pic3.png";gColor:"#ff468c9c";titleText:"K-Pop新歌到|The BOYZ歌声《浪漫这...";sing1:"1 Neverland";sing2:"2 123Music";sing3:"3 Soy No"}
                        ListElement{src:"qrc:/Resources/cherryPick/officalSing/pic4.png";gColor:"#ff31588d";titleText:"Air奖|澳洲宝藏歌手Jem Cassar-Daley获...";sing1:"1 King of disappointment";sing2:"2 And the rain";sing3:"3 Say ya"}
                        ListElement{src:"qrc:/Resources/cherryPick/officalSing/pic5.png";gColor:"#ff912d44";titleText:"Sumer Sonic|2024夏日之声再次临近";sing1:"1 恋";sing2:"2 不可逆";sing3:"3 他」"}
                        ListElement{src:"qrc:/Resources/cherryPick/officalSing/pic6.png";gColor:"#ff4763a9";titleText:"Pentaport音乐节|韩国摇滚乐队Jannabi海...";sing1:"1 We fell in love";sing2:"2 I loved you";sing3:"3 aha"}
                    }

                    //Delegate
                    Rectangle{
                        id:root
                        height:singerRep.height
                        radius: 10
                        width: (singerRep.width-30) / 4 -7
                        color:gColor

                        //移入移出触发效果
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                cursorShape = Qt.PointingHandCursor
                                playImg.visible = true
                                bottomRect.endColor =  bottomRect.endColor.replace("ff", "00")
                                showaAni.start()
                            }
                            onExited: {
                                cursorShape = Qt.ArrowCursor
                                playImg.visible = false
                                closeAni.start()
                            }
                        }

                        NumberAnimation {
                            id: showaAni
                            target: bottomRect
                            property: "height"
                            duration: 200
                            from: parent.height - imgRect.height
                            to: 300 * ((root.parent.width - 966)/1243*0.5 + 1)
                            easing.type: Easing.InOutQuad
                            onStarted: {
                                singsCol.visible = true
                                titleLabel2.anchors.bottomMargin = 10 * ((root.parent.width - 966)/1243*0.5 + 1)
                            }
                        }

                        NumberAnimation {
                            id: closeAni
                            target: bottomRect
                            property: "height"
                            duration: 200
                            from: 300 * ((root.parent.width - 966)/1243*0.5 + 1)
                            to: parent.height - imgRect.height
                            easing.type: Easing.InOutQuad
                            onStarted: {
                                singsCol.visible = false
                                titleLabel2.anchors.bottomMargin = -58
                            }
                            onStopped: {
                                bottomRect.endColor = gColor
                            }
                        }

                        //图片
                        Rectangle{
                            id:imgRect
                            clip: true
                            width: parent.width
                            height: parent.width
                            radius: 10
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.right: parent.right
                            Image {
                                anchors.fill: parent
                                source: src
                            }
                        }

                        Rectangle{
                            id:bottomRect
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.right: parent.right
                            //anchors.top: imgRect.bottom
                            height: parent.height - imgRect.height
                            property string startColor : gColor
                            property string endColor: gColor
                            gradient: Gradient{
                                GradientStop{
                                    position: 0.8
                                    color:bottomRect.startColor
                                }
                                GradientStop{
                                    position: 0
                                    color:bottomRect.endColor
                                }
                            }

                            Image {
                                id:playImg
                                visible: false
                                anchors.right: parent.right
                                anchors.rightMargin: 10
                                anchors.bottom: parent.bottom
                                anchors.bottomMargin: 10 * ((root.parent.width - 966)/1243*0.5 +1)
                                source: "qrc:/Resources/cherryPick/officalSing/play.png"
                            }

                            Label{
                                id:titleLabel2
                                font.pixelSize: 15
                                color: "white"
                                width: parent.width-80
                                font.bold: true
                                font.family: BasicConfig.commFont
                                text: titleText
                                wrapMode: Text.WordWrap
                                anchors.left:parent.left
                                anchors.leftMargin: 10
                                anchors.bottom: singsCol.top
                                //anchors.centerIn: parent
                                anchors.bottomMargin: -58//10 * ((singerRect.width - 966)/1243*0.5 +1)
                            }

                            Column{
                                id:singsCol
                                anchors.left: titleLabel2.left
                                anchors.right: titleLabel2.right
                                anchors.bottom: parent.bottom
                                anchors.bottomMargin: 10
                                spacing: 5
                                visible: false
                                Label{
                                    text:sing1
                                    font.pixelSize: 12
                                    color:"white"
                                    font.family: BasicConfig.commFont
                                }
                                Label{
                                    text:sing2
                                    font.pixelSize: 12
                                    color:"white"
                                    font.family: BasicConfig.commFont
                                }
                                Label{
                                    text:sing3
                                    font.pixelSize: 12
                                    color:"white"
                                    font.family: BasicConfig.commFont
                                }
                            }
                        }
                    }


                }
            }
        }
    }
}
