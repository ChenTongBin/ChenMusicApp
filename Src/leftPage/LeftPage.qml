import QtQuick 2.15
import QtQuick.Controls.Basic
import "../basic"
//左边边框
Rectangle{
    id:leftRect
    width: 255
    anchors.top: parent.top
    anchors.bottom:bottomRect.top
    color: "#1a1a21"
    Item{
        id:main
        anchors.fill: parent
        anchors.topMargin: 20
        anchors.leftMargin: 20
        anchors.rightMargin: 20

        property int selectIndex: 0

        //顶部logo和APP名
        Item{
            id:logoTitle
            height: 40
            width:parent.width
            Image{
                id:image
                source: "qrc:/img/Resources/title/logo.png"
            }
            Label{
                id:title
                anchors.left: image.right
                anchors.leftMargin: 10
                text: "陈易云音乐"
                anchors.verticalCenter: image.verticalCenter
                color: "white"
                font.pixelSize: 23
                font.bold: true
                font.family: BasicConfig.commFont
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: cursorShape = Qt.PointingHandCursor
                onExited: cursorShape = Qt.ArrowCursor
            }
        }

        //精选播客动态
        Item{
            id:cherryPick
            height: 150
            width:parent.width
            anchors.top: logoTitle.bottom
            anchors.topMargin: 50
            Column{

                spacing:10
                ListModel{
                    id:listModel
                    ListElement{image:"qrc:/Resources/leftBar/datasource.png";name:"精选"}
                    ListElement{image:"qrc:/Resources/leftBar/boke.png";name:"播客"}
                    ListElement{image:"qrc:/Resources/leftBar/social.png";name:"动态"}
                }
                Repeater{
                    model:listModel
                    Rectangle{
                        id:rect1
                        radius: 5
                        color:main.selectIndex === index ? "#eb4d44" : (hoverArea.containsMouse ? "#2d2d37" : "transparent")
                        height: 40
                        width: cherryPick.width
                        Rectangle{
                            id:innerRect
                            anchors.leftMargin: 10
                            anchors.left: rect1.left
                            color: "transparent"
                            height: label.implicitHeight
                            width: smallImage.implicitWidth+label.implicitWidth+20
                            anchors.verticalCenter: rect1.verticalCenter
                            Image{
                                id:smallImage
                                source:image
                                anchors.verticalCenter: innerRect.verticalCenter
                            }
                            Label{
                                id:label
                                text: name
                                anchors.verticalCenter: smallImage.verticalCenter
                                anchors.left: smallImage.right
                                anchors.leftMargin: 10
                                font.pixelSize: 20
                                color: main.selectIndex === index ? "black" : BasicConfig.fieldTextColor
                            }

                        }
                        MouseArea{
                            id:hoverArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                cursorShape = Qt.PointingHandCursor
                                //rect1.color = "#2d2d37"//"#eb4d44"
                            }
                            onExited: {
                                cursorShape = Qt.ArrowCursor
                                //rect1.color = "transparent"
                            }
                            onClicked: {
                                main.selectIndex = index
                            }
                        }
                    }
                  }
            }
        }

        //分割线
        Rectangle{
            id:line
            color: BasicConfig.fieldTextColor
            width: leftRect.width-60
            height: 1
            anchors.top: cherryPick.bottom
            anchors.topMargin: 30
        }

        //喜欢|最新|下载|本地
        Item{
            id:select2
            anchors.top: line.bottom
            anchors.topMargin: 50
            height: 180
            width:parent.width

            Column{
                spacing:10
                ListModel{
                    id:listModel2
                    ListElement{image:"qrc:/Resources/leftBar/likeLeft.png";name:"我喜欢的音乐"}
                    ListElement{image:"qrc:/Resources/leftBar/recent.png";name:"最近播放"}
                    ListElement{image:"qrc:/Resources/leftBar/downLoad.png";name:"下载管理"}
                    ListElement{image:"qrc:/Resources/leftBar/datasource.png";name:"本地音乐"}
                }
                Repeater{
                    model:listModel2
                    Rectangle{
                        id:rect2
                        radius: 5
                        color:main.selectIndex === (index + 100)?"#eb4d44" : (hoverArea2.containsMouse ? "#2d2d37" : "transparent")
                        height: 40
                        width: select2.width
                        Rectangle{
                            id:innerRect2
                            color: "transparent"
                            anchors.leftMargin: 10
                            anchors.left: rect2.left
                            height: label2.implicitHeigh
                            width: smallImage2.implicitWidth+label2.implicitWidth+20
                            anchors.verticalCenter: rect2.verticalCenter
                            Image{
                                id:smallImage2
                                source:image
                                anchors.verticalCenter: innerRect2.verticalCenter
                            }
                            Label{
                                id:label2
                                text: name
                                anchors.verticalCenter: smallImage2.verticalCenter
                                anchors.left: smallImage2.right
                                anchors.leftMargin: 10
                                font.pixelSize: 20
                                color: main.selectIndex === (index + 100) ? "black" : BasicConfig.fieldTextColor
                            }

                        }
                        MouseArea{
                            id:hoverArea2
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                cursorShape = Qt.PointingHandCursor
                                //rect2.color = "#2d2d37"//"#eb4d44"
                            }
                            onExited: {
                                cursorShape = Qt.ArrowCursor
                                //rect2.color = "transparent"
                            }
                            onClicked: {
                                main.selectIndex = index + 100
                            }
                        }
                    }

                }
            }


        }

        //分割线
        Rectangle{
            id:line2
            color: BasicConfig.fieldTextColor
            width: leftRect.width-60
            height: 2
            anchors.top: select2.bottom
            anchors.topMargin: 50
        }

        //创建歌单
        Item{
            id:creatSinge
            width: parent.width
            height: 50
            anchors.top: line2.bottom
            anchors.topMargin: 50
            Rectangle{
                id:rect3
                radius: 5
                color:main.selectIndex ===  200 ?"#eb4d44" : (hoverArea3.containsMouse ? "#2d2d37" : "transparent")
                height: 40
                width: creatSinge.width
                Label{
                    id:creatText
                    text: "创建的歌单(0)"
                    font.pixelSize: 20
                    anchors.leftMargin: 10
                    anchors.left: rect3.left
                    color: main.selectIndex === 200 ? "black" : BasicConfig.fieldTextColor
                    anchors.verticalCenter: parent.verticalCenter
                }
                Image{
                    source: "qrc:/Resources/leftBar/add.png"
                    anchors.left: creatText.right
                    anchors.leftMargin: 30
                    anchors.verticalCenter: parent.verticalCenter
                }
                MouseArea{
                    id:hoverArea3
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        cursorShape = Qt.PointingHandCursor
                        //rect3.color = "#2d2d37"//"#eb4d44"
                    }
                    onExited: {
                        cursorShape = Qt.ArrowCursor
                        //rect3.color = "transparent"
                    }
                    onClicked: {
                        main.selectIndex =   200
                    }
                }
            }


        }
    }


}