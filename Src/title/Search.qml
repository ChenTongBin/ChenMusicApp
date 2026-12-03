import QtQuick 2.15
import QtQuick.Effects
import QtQuick.Controls
import QtQuick.Controls.Basic // 强制使用纯净基础样式
import "../basic"
//引擎搜索
Row{
    id:searchRow
    spacing:10
    anchors.left: parent.left
    anchors.leftMargin: 36
    anchors.verticalCenter: userCommonSetting.verticalCenter
    //回退图标
    Rectangle{
        id:backForwardRect
        height: 35
        width:24
        radius: 4
        color: "transparent"
        border.width: 1
        border.color: "#2b2b31"
        Image{
            anchors.centerIn: parent
            source: "qrc:/img/Resources/title/arrow.png"
        }
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                cursorShape = Qt.pointingHandCursor
            }
            onExited:{
                cursorShape = Qt.ArrowCursor
            }
            onClicked: {
                if (BasicConfig.behaviorStack.length > 0) {
                BasicConfig.behaviorStack.pop()()
                }
            }
        }
    }
    //输入框
    TextField{

        // BasicConfig{
        //     id:test
        // }

        Connections{
            target:BasicConfig
            function onBlankAreaClicked(){
                innerRect.gradientPos = 1
            }
        }

        id:searchTextField
        height: backForwardRect.height
        width: 280
        placeholderText:"海阔天空"
        font.pixelSize: 20
        font.family: "微软雅黑 Light"
        leftPadding:40
        color: "white"
        background: Rectangle{  //外部矩形
            anchors.fill: parent
            radius:8
            gradient:Gradient{
                orientation: Gradient.Horizontal
                GradientStop{color:"#21283d";position:0}
                GradientStop{color:"#382635";position:1}
            }
            Rectangle{  //内部边框
                id:innerRect
                anchors.fill: parent
                anchors.margins: 1
                property real gradientPos: 1
                gradient:Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color:"#1a1d29";position:0}
                    GradientStop{color:"#241c26";position:innerRect.gradientPos}
                }
            }
        }
        MouseArea{
            anchors.fill: parent
            onClicked: {
                innerRect.gradientPos = 0
                searchPop.open()
                //singModel.append({singName:searchTextField.text})
            }
        }

        Image{
            id:searchIcon
            scale: 0.7
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 8
            source: "qrc:/img/Resources/title/search.png"
        }

        onActiveFocusChanged: {
            if (!activeFocus && !searchPop.visible) {
                innerRect.gradientPos = 1
            }
        }
    }
    //历史歌曲数据模型
    ListModel{
        id:singModel
        ListElement{singName:"海阔天空"}
        ListElement{singName:"冷雨夜"}
        ListElement{singName:"我们的天空"}
        ListElement{singName:"大地"}
        ListElement{singName:"红日"}
        ListElement{singName:"不再犹豫"}
        ListElement{singName:"灰色轨迹"}
        ListElement{singName:"情人"}
        ListElement{singName:"喜欢你"}
        ListElement{singName:"讲不出再见"}
        ListElement{singName:"真的爱你"}
    }
    //热搜歌曲数据模型
    ListModel{
        id:hostSearch
        ListElement{singName:"海阔天空"}
        ListElement{singName:"冷雨夜"}
        ListElement{singName:"我们的天空"}
        ListElement{singName:"大地"}
        ListElement{singName:"红日"}
        ListElement{singName:"不再犹豫"}
        ListElement{singName:"灰色轨迹"}
        ListElement{singName:"情人"}
        ListElement{singName:"喜欢你"}
        ListElement{singName:"讲不出再见"}
        ListElement{singName:"真的爱你"}
    }
    //下拉框
    Popup{
        id:searchPop
        width: searchRow.width
        height: 600
        clip: true
        y:searchTextField.height + 10
        background: Rectangle{
            anchors.fill: parent
            radius: 10
            color: "#2d2d37"
            clip: true
            Flickable{
                anchors.fill: parent
                contentHeight: 1000
                ScrollBar.vertical: ScrollBar{
                    anchors.right: parent.right
                    anchors.rightMargin: 5
                    width: 10
                    background: Rectangle {
                        implicitWidth: 10
                        color: "transparent"
                    }
                    contentItem: Rectangle{
                        visible:parent.active
                        implicitWidth: 10
                        radius: 4
                        color: "#42424b"
                    }
                }
                ScrollBar.horizontal: ScrollBar{
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 5
                    height: 10
                    background: Rectangle {
                        implicitWidth: 10
                        color: "transparent"
                    }
                    contentItem: Rectangle{
                        visible:parent.active
                        implicitWidth: 10
                        radius: 4
                        color: "#42424b"
                    }
                }
                Column{
                    anchors.fill: parent
                    spacing: 40
                    Item{
                        id:historyTotalItem
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: historyItem.implicitHeight + singFlow.implicitHeight + 50
                        //搜索历史+图片
                        Item{
                            id:historyItem
                            anchors.top: parent.top
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.topMargin: 20
                            anchors.leftMargin: 20
                            Label{
                                id:searchLabel
                                color: "#7f7f85"
                                text: "搜索历史"
                                font.pixelSize: 18
                                font.family: "微软雅黑 Light"
                            }
                            Image{
                                id:removeImg
                                scale: 0.8
                                source: "qrc:/img/Resources/searchBox/remove.png"
                                anchors.right: parent.right
                                anchors.rightMargin: 20
                                anchors.verticalCenter: searchLabel.verticalCenter
                                MouseArea{
                                    anchors.fill: parent
                                    onClicked: {
                                        singModel.clear()
                                    }
                                }
                            }
                        }
                        //历史歌曲记录
                        Flow{
                            id:singFlow
                            anchors.top:historyItem.bottom
                            anchors.left: historyItem.left
                            anchors.right: historyItem.right
                            anchors.topMargin: 40
                            spacing: 10
                            Repeater{
                                id:historyRep
                                anchors.fill: parent
                                model: singModel
                                property bool showAll: true
                                delegate: Rectangle{
                                    width: dateLabel.implicitWidth + 20
                                    height: 40
                                    border.width: 1
                                    border.color: "#45454e"
                                    color: "#2d2d37"
                                    radius: 15
                                    visible: index < (historyRep.showAll ? singModel.count : 6)
                                    Label{
                                        id:dateLabel
                                        text: singName //historyRep.showAll ? (index === 10 ? ">" : singName) : (index === 6 ? ">" : singName)
                                        //rotation: historyRep.showAll ? (index === 10 ? -90 : 0) : (index === 6 ? 90 : 0)
                                        font.pixelSize: 20
                                        anchors.centerIn: parent
                                        color: "#ddd"
                                        font.family: "微软雅黑 Light"
                                        height: 25
                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        onEntered:{
                                            dateLabel.color = "white"
                                            parent.color = "#393943"
                                            cursorShape = Qt.ArrowCursor
                                        }
                                        onExited:{
                                            dateLabel.color = "#ddd"
                                            parent.color = "#2d2d37"
                                            cursorShape = Qt.ArrowCursor
                                        }
                                        onClicked:{
                                            searchTextField.text = singName
                                            searchPop.close()
                                        }
                                    }
                                }
                            }
                            // 单独放一个展开/收起的按钮（只有当数据超过7个时才显示）
                            Rectangle{
                                visible: singModel.count > 6 // 如果数据只有5个，就不需要这个按钮
                                width: 40
                                height: 40
                                border.width: 1
                                border.color: "#45454e"
                                color: "#2d2d37"
                                radius: 15

                                Label{
                                    id: moreLabel
                                    // 展开时显示 "<"，收起时显示 ">"
                                    text: ">"
                                    rotation: historyRep.showAll ? -90 : 90
                                    font.pixelSize: 20
                                    anchors.centerIn: parent
                                    color: "#ddd"
                                }
                                MouseArea{
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    onEntered:{
                                        moreLabel.color = "white"
                                        parent.color = "#393943"
                                    }
                                    onExited:{
                                        moreLabel.color = "#ddd"
                                        parent.color = "#2d2d37"
                                    }
                                    onClicked:{
                                        // 切换状态
                                        historyRep.showAll = !historyRep.showAll
                                    }
                                }
                            }

                        }
                    }
                    Item{
                        id:singListItem
                        anchors.left: parent.left
                        anchors.right: parent.right
                        height: searchPop.height - historyTotalItem.implicitHeight
                        Label{
                            id:hostSearchLabel
                            color: "#7f7f85"
                            text:"热搜榜"
                            anchors.left: parent.left
                            anchors.leftMargin: 30
                            font.pixelSize: 18
                            font.family: "微软雅黑 Light"
                        }
                        Column{
                            anchors.top: hostSearchLabel.bottom
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            anchors.topMargin: 20
                            Repeater{
                                model: hostSearch
                                delegate: Rectangle{
                                    width: searchPop.width
                                    height: 40
                                    color: "transparent"
                                    Label{
                                        id:hostSearchIndexLabel
                                        color: index < 3 ? "#eb4d44" : "#818187"
                                        text: String(index + 1)
                                        anchors.left: parent.left
                                        anchors.leftMargin: 20
                                        anchors.verticalCenter: parent.verticalCenter
                                        font.pixelSize: 18
                                        font.family: "微软雅黑 Light"
                                    }
                                    Label{
                                        id:hostSearchNameLabel
                                        color: "#ddd"
                                        text: singName
                                        anchors.left: hostSearchIndexLabel.right
                                        anchors.leftMargin: 30
                                        anchors.verticalCenter: parent.verticalCenter
                                        font.pixelSize: 18
                                        font.family: "微软雅黑 Light"
                                    }
                                    MouseArea{
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        onEntered: {
                                            parent.color = "#393943"
                                            cursorShape = Qt.PointingHandCursor
                                        }
                                        onExited: {
                                            parent.color = "transparent"
                                            cursorShape = Qt.ArrowCursor
                                        }
                                        onClicked:{
                                            searchTextField.text = singName
                                            searchPop.close()
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        onClosed: {
            innerRect.gradientPos = 1
        }
    }
    //麦克风
    Rectangle{
        id:soundRect
        radius: 8
        height: backForwardRect.height
        width: height
        color:"#241726"
        border.width: 1
        border.color:"#36262f"
        Image{
            anchors.centerIn: parent
            source: "qrc:/img/Resources/title/record.png"
            layer.enabled: true
            layer.effect: MultiEffect {
                id: soundEffect
                // 💡 注意：千万不要写 source: miniImg
                // 💡 只要鼠标在区域内，直接设为 1.0，移开就变回 0.0
                colorization: soundArea.containsMouse ? 1.0 : 0.0
                colorizationColor: "white"
            }
            MouseArea {
                id: soundArea // 给个 id 方便上面引用
                anchors.fill: parent
                hoverEnabled: true // 必须开启悬浮检测
            }
        }
    }
}