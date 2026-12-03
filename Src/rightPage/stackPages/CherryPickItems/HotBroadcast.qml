import QtQuick 2.15
import QtQuick.Controls.Basic
import "../../../basic"
Item{
    id:hotBroadcast
    anchors.left: parent.left
    anchors.right: parent.right
    height: 380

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
        text:"热门播客"
        font.bold: true
        color: "white"
        font.family: "黑体"
        font.pixelSize: 24
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.topMargin: -20
        anchors.leftMargin: 36
    }

    Item{
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: titleLabel.bottom
        anchors.topMargin: 10
        height: parent.height
        property real yOffset: (2 * ((singerRect.width - 966)/1243*1.6 +1))
    }

    Image {
        id:leftIniImg
        visible: false
        enabled: false
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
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
        enabled: true
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        source: "qrc:/img/Resources/cherryPick/leftArrow.png"
        MouseArea{
            anchors.fill: parent
            onClicked:{
                slideToAni.start()
            }
        }
    }

    NumberAnimation {
        id:slideToAni
        target: singerGrid
        property: "x"
        duration: 500
        easing.type: Easing.InOutQuad
        from:singerGrid.x
        to:singerGrid.x < 0? 0 : 0 - 226*4 - 60
        alwaysRunToEnd: true
        onStopped:{
            rightIniImg.enabled = singerGrid.x === 0
            leftIniImg.enabled = !rightIniImg.enabled
        }
    }

    Item{
        id:singerRect
        anchors.left: leftIniImg.right
        anchors.right: rightIniImg.left
        anchors.top: titleLabel.bottom
        anchors.topMargin: 10
        height: 350
        anchors.leftMargin: 36
        clip: true
        property real offset : ((singerRect.width - 966)/1243*0.5 +1)


        Grid{
            id:singerGrid
            width: parent.width
            height: parent.height
            spacing: 20
            ListModel{
                id:listModel
                ListElement{singName:"青花瓷（粤语）";description:"";singer:"王力宏";sviplabel:"沉浸声";origin:"原唱";playNum:"";playTime:"";score:""}
                ListElement{singName:"抖音最火歌曲（DJ版）";description:"";singer:"Yozee Music";sviplabel:"沉浸声";origin:"";playNum:"";playTime:"";score:""}
                ListElement{singName:"王权篇OP《梦回还》完整版";description:"";singer:"呆呆破";sviplabel:"高清臻音";origin:"";playNum:"";playTime:"";score:""}
                ListElement{singName:"大香蕉";description:"";singer:"Lady Gaga/Bruno Mars";sviplabel:"高清臻音";origin:"mv";playNum:"";playTime:"";score:""}
                ListElement{singName:"广西大师《赛马娘》";description:"";singer:"容祖儿";sviplabel:"Hi-Res";origin:"";playNum:"";playTime:"";score:""}
                ListElement{singName:"海阔天空";description:"";singer:"粉一叮El";sviplabel:"高清臻音";origin:"";playNum:"";playTime:"";score:""}
                ListElement{singName:"讲不出再见";description:"";singer:"游戈/听潮阁";sviplabel:"沉浸声";origin:"";playNum:"";playTime:"";score:""}
                ListElement{singName:"爱你的话说不出口";description:"";singer:"Karencici";sviplabel:"超声母带";origin:"原唱";playNum:"";playTime:"";score:""}
                ListElement{singName:"真的爱你";description:"";singer:"排骨教主";sviplabel:"高清臻音";origin:"原唱";playNum:"";playTime:"";score:""}
                ListElement{singName:"Dancing in the Dark";description:"";singer:"Jasmine Kelly/Lushroom/sanjay";sviplabel:"高清臻音";origin:"原唱";playNum:"";playTime:"";score:""}
                ListElement{singName:"揽胜进行曲（抖音热门）";description:"";singer:"杉木";sviplabel:"高清臻音";origin:"原唱";playNum:"";playTime:"";score:""}
                ListElement{singName:"巴林塔";description:"";singer:"Y.Z.H于哲浩/李晨曦chrislous";sviplabel:"沉浸声";origin:"";playNum:"";playTime:"";score:""}
            }
            Repeater{
                id:rep
                model:listModel

                Rectangle{
                    width: 470
                    height: 100
                    radius: 10
                    color: "transparent"

                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: {
                            parent.color = "#212127"
                            playImg.visible = true
                            alternativeRow.visible = true
                            cursorShape = Qt.PointingHandCursor
                        }
                        onExited: {
                            parent.color = "transparent"
                            playImg.visible = false
                            alternativeRow.visible = false
                            cursorShape = Qt.ArrowCursor
                        }
                    }

                    Image{
                        id:img
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        anchors.verticalCenter: parent.verticalCenter
                        scale: 1.1
                        source: `qrc:/Resources/cherryPick/hotPodcast/pic${index+1}.png`
                        Image{
                            id:playImg
                            visible: false
                            scale: 0.6
                            opacity: 0.8
                            source: `qrc:/Resources/cherryPick/recentMusic/play.png`
                            anchors.centerIn: parent
                        }
                    }

                    Item{
                        anchors.left: img.right
                        anchors.leftMargin: 10
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        Column{
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 20
                            Label{
                                text: singName
                                font.bold: true
                                font.pixelSize: 20
                                font.family: '黑体'
                                color: 'white'
                            }
                            Row{
                                spacing: 5
                                Rectangle{
                                    width: sviplabelLabel.implicitWidth + 8
                                    height: sviplabelLabel.implicitHeight
                                    color: "transparent"
                                    border.width: 1
                                    border.color: "lightblue"
                                    visible: sviplabel != ''
                                    Label{
                                        id:sviplabelLabel
                                        text: sviplabel
                                        color: "white"
                                        font.bold: true
                                        font.pixelSize: 10
                                        font.family: BasicConfig.commFont
                                        anchors.centerIn: parent
                                    }
                                }
                                Rectangle{
                                    width: originLabel.implicitWidth + 8
                                    height: originLabel.implicitHeight
                                    color: "transparent"
                                    border.width: 1
                                    border.color: "#eb402b"
                                    visible: origin != ''
                                    Label{
                                        id:originLabel
                                        text: origin
                                        color: "#eb402b"
                                        font.bold: true
                                        font.pixelSize: 10
                                        font.family: BasicConfig.commFont
                                        anchors.centerIn: parent
                                    }
                                }

                                Label{
                                    text: singer
                                    font.bold: true
                                    font.pixelSize: 15
                                    font.family: '黑体'
                                    color: 'white'
                                }
                            }
                        }
                        Row{
                            id:alternativeRow
                            visible: false
                            spacing: 20
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.right: parent.right
                            anchors.rightMargin: 20
                            Image {
                                source: "qrc:/Resources/cherryPick/recentMusic/download.png"
                            }
                            Image {
                                source: "qrc:/Resources/cherryPick/recentMusic/like.png"
                            }
                            Image {
                                source: "qrc:/Resources/cherryPick/recentMusic/more.png"
                            }
                        }
                    }
                }
            }
        }
    }
}
