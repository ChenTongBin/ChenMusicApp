import QtQuick 2.15
import QtQuick.Controls 2.15

//底部边框
Rectangle{
    id:bottomRect
    height: 100
    anchors.bottom:parent.bottom
    anchors.left:parent.left
    anchors.right: parent.right
    color:"#2d2d37"

    //左边音乐
Item{
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: middle.left
    height: parent.height
    Image {
        id:image1
        scale: 1
        anchors.left: parent.left
        anchors.leftMargin: 89
        // anchors.rightMargin: 50
        source: "qrc:/Resources/playMusic/smallRecord.png"
        anchors.verticalCenter: parent.verticalCenter
    }

    Image{
        id:image2
        anchors.left: image1.right
        anchors.leftMargin: 20
        source: "qrc:/Resources/playMusic/fenxiang.png"
        anchors.verticalCenter: parent.verticalCenter
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: cursorShape = Qt.PointingHandCursor
            onExited: cursorShape = Qt.ArrowCursor
        }
    }
    Image{
        id:image3
        anchors.left: image2.right
        anchors.leftMargin: 20
        source: "qrc:/Resources/playMusic/comment.png"
        anchors.verticalCenter: parent.verticalCenter
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: cursorShape = Qt.PointingHandCursor
            onExited: cursorShape = Qt.ArrowCursor
        }
    }
    Image{
        id:image4
        anchors.left: image3.right
        anchors.leftMargin: 20
        source: "qrc:/Resources/playMusic/together.png"
        anchors.verticalCenter: parent.verticalCenter
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: cursorShape = Qt.PointingHandCursor
            onExited: cursorShape = Qt.ArrowCursor
        }
    }
}

    //中间部分
    Item{
        id:middle
        //anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 500
        anchors.top: parent.top
        anchors.topMargin: 15
        height: parent.height
        width: 450
        //顶部小标图
        Item{
            id:smallImage
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            height: 40
            Row{
                spacing:50
                Repeater{
                    model: ["qrc:/Resources/playMusic/like.png",
                        "qrc:/Resources/playMusic/pre.png",
                        "qrc:/Resources/cherryPick/recentMusic/play.png",
                        "qrc:/Resources/playMusic/next.png",
                        "qrc:/Resources/playMusic/recycle.png"]
                    Image{
                        scale: index === 2 ? 0.6 : 1.3
                        source: modelData
                        anchors.verticalCenter: parent.verticalCenter
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: cursorShape = Qt.PointingHandCursor
                            onExited: cursorShape = Qt.ArrowCursor
                        }
                    }
                }
            }


        }

        //滑槽
        Rectangle{
            id:progressSlider
            color: "#4d4d56"
            height: 8
            width:350
            radius: height/2
            anchors.top: smallImage.bottom
            anchors.topMargin: 20
            property real value: 0.1
            property real maxValue: 1
            Label{
                id:currentTimeLabel
                text: "02:02"
                color: "white"
                font.pixelSize: 12
                font.family: '黑体'
                anchors.right: progressSlider.left
                anchors.rightMargin: 5
                anchors.verticalCenter: progressContentRect.verticalCenter
            }
            Label{
                id:maxTimeLabel
                text: "03:52"
                color: "white"
                font.pixelSize: 12
                font.family: '黑体'
                anchors.left: progressSlider.right
                anchors.leftMargin: 5
                anchors.verticalCenter: progressContentRect.verticalCenter
            }
            //已经播放的部分
            Rectangle{
                id:progressContentRect
                anchors.left: parent.left
                anchors.top: parent.top
                radius: height/2
                anchors.bottom: parent.bottom
                color: "#b94d51"
                width: progressSlider.width * (progressSlider.value/progressSlider.maxValue)
            }
            //滑块
            Rectangle{
                id:currentPosRect
                height: parent.height+ 6
                width: height
                radius: width/2
                visible: false
                anchors.right: progressContentRect.right
                anchors.rightMargin: -width/2
                anchors.verticalCenter: progressContentRect.verticalCenter
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    currentPosRect.visible = true
                }
                onExited: {
                    currentPosRect.visible = false
                }
                onPositionChanged: {
                    if(pressed){
                        // 1. 算出当前的百分比 (0.0 到 1.0 之间，但越界时可能超出)
                        let percent = mouseX / progressSlider.width

                        // 2. 将百分比强制限制在 0 到 1 之间
                        percent = Math.max(0, Math.min(percent, 1.0))

                        // 3. 根据 maxValue 算出最终的值
                        progressSlider.value = percent * progressSlider.maxValue
                    }
                }
            }
        }

    }

    //右边部分
    Item{
        id:rightPart
        anchors.right: parent.right
        anchors.left: middle.right
        anchors.top:parent.top
        height: parent.height
        Row{
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            anchors.rightMargin: 80
            spacing:50
            Repeater{
                model: ["qrc:/Resources/playMusic/whale.png",
                    "qrc:/Resources/playMusic/volumn.png",
                    "qrc:/Resources/playMusic/playList.png",
                    "qrc:/Resources/playMusic/fullScreen.png"]
                Image{
                    scale: 1.3
                    source: modelData
                    anchors.verticalCenter: parent.verticalCenter
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: cursorShape = Qt.PointingHandCursor
                        onExited: cursorShape = Qt.ArrowCursor
                    }
                }
            }
        }
    }
}

