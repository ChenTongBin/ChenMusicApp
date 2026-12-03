import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import Qt.labs.platform
import "../../../basic"
import "../../../commonUI"
Item{
    anchors.left: parent.left
    anchors.right: parent.right
    height: 830 // 如果内容多，建议改成 implicitHeight，或者配合 Flickable 使用

    Label{
        id: toneTitleLabel
        text: "音质与下载"
        font.pixelSize: 22
        font.bold: true
        font.family: "黑体"
        anchors.left: parent.left
        color: "white"
    }

    //音质播放设置与音质下载顺序
    Column{
        id: toneCol1
        anchors.left: toneTitleLabel.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.leftMargin: 150
        //anchors.topMargin: 30
        spacing: 40

        Repeater{
            model: ["音质播放设置", "音质下载设置"]

            Item{
                anchors.left: parent.left
                anchors.right: parent.right
                height: 150 // 高度视你的 Grid 行数而定，3行大概 150 够用
                // 这样外层循环两次，就会生成两个互不干扰的单选组
                ButtonGroup { id: localGroup }

                Label{
                    id: tonePlayLabel
                    text: modelData
                    font.pixelSize: 20
                    font.bold: true
                    font.family: "黑体"
                    anchors.left: parent.left
                    anchors.top: parent.top // 建议以顶部对齐
                    color: "white"
                }

                // 右侧的单选框网格
                Grid{
                    rows: 3
                    columns: 3
                    rowSpacing: 20
                    columnSpacing: 40
                    anchors.left: tonePlayLabel.right
                    anchors.leftMargin: 40
                    anchors.top: parent.top // 顶部和左侧标题对齐

                    Repeater{
                        model: ["沉静环绕声", "超声母带", "高清晰音", "高解析度无损", "无损", "极高", "标准"]

                        RadioButton{
                            text: modelData
                            ButtonGroup.group: localGroup
                            checked: index === 0 // 默认选中第一个
                            // 可选：如果你有 textColor 属性，可以设为 "#ddd"
                        }
                    }
                }
            }
        }

        Label{
            id: knowToneLabel
            text: "了解音质>"
            font.pixelSize: 20
            anchors.left: parent.left
            color:"#647bb8"
            font.family: BasicConfig.commFont

            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    cursorShape = Qt.PointingHandCursor
                }
                onExited: {
                    cursorShape = Qt.ArrowCursor
                }
                onClicked: Qt.openUrlExternally("http://www.baidu.com")
            }
        }

        //下载目录
        FolderSet{
            id: floderItemRoot
            anchors.left: parent.left
            anchors.right: parent.right
            height: 60
            text:"下载目录"
        }

        //缓存目录
        FolderSet{
            id: floderItemRoot2
            anchors.left: parent.left
            anchors.right: parent.right
            height: 60
            text:"缓存目录"
        }

        //缓存进度条
        Row{
            id:maxMemoryRow
            anchors.left: parent.left
            anchors.right: parent.right
            spacing: 20

            Label{
                id: maxMemoryLabel
                text: "缓存最大占用"
                font.pixelSize: 20
                color:"#ddd"
                font.family: BasicConfig.commFont
            }

            Slider{
                id:memorySlider
                //初始化为1G
                value: 1
                from:0
                to:10
                width: 300
                height: 14
                anchors.verticalCenter: maxMemoryLabel.verticalCenter
                // 1. 自定义轨道（Background）
                background: Rectangle {
                    x: memorySlider.leftPadding
                    y: memorySlider.topPadding + memorySlider.availableHeight / 2 - height / 2
                    width: memorySlider.availableWidth
                    height: 4 // 轨道的高度
                    radius: height / 2
                    color: "#2b2b30"
                    clip: true

                    // 进度条的高亮部分（红色）
                    Rectangle {
                        width: parent.width * memorySlider.visualPosition // 👈 visualPosition 自动计算进度比例(0.0-1.0)
                        height: parent.height
                        color: "#eb4d44"
                        radius: parent.radius
                    }
                }

                // 2. 自定义滑块圆点（Handle）
                handle: Rectangle {
                    x: memorySlider.leftPadding + memorySlider.visualPosition * (memorySlider.availableWidth - width)
                    y: memorySlider.topPadding + memorySlider.availableHeight / 2 - height / 2
                    width: 16 // 圆点的宽度
                    height: 16 // 圆点的高度
                    radius: 8
                    color: "#ffffff" // 圆点颜色
                }
            }

            Label{
                text: memorySlider.value.toFixed(2) + "G"
                font.pixelSize: 20
                color:"#ddd"
                font.family: BasicConfig.commFont
            }

            //清除缓存
            Rectangle{
                id:clearMemoryRect
                height: 30
                width: 100
                radius: 15
                anchors.verticalCenter: maxMemoryLabel.verticalCenter
                color: "transparent"
                border.width: 1
                border.color: BasicConfig.fieldBgBordColor
                Label{
                    text: "清除缓存"
                    font.pixelSize: 20
                    font.family: "黑体"
                    anchors.centerIn: parent
                    color:"white"
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        parent.color = BasicConfig.commGray
                        cursorShape = Qt.PointingHandCursor
                    }
                    onExited: {
                        parent.color = "transparent"
                        cursorShape = Qt.ArrowCursor
                    }
                    onClicked:{
                        memorySlider.value = 0
                    }
                }
            }
        }

        //歌曲选择按钮
        Column{
            spacing: 30
            anchors.left: parent.left
            anchors.right: parent.right

            Repeater{
                model: ["音乐命名格式","文件智能分类"]
                Item{
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 25

                    Label{
                        id: subTitleLabel
                        text: modelData
                        font.pixelSize: 20
                        font.family: "黑体"
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        color: "white"
                    }

                    ButtonGroup{id:singGroup}

                    Row{
                        anchors.left: subTitleLabel.right
                        anchors.verticalCenter: subTitleLabel.verticalCenter
                        anchors.leftMargin: 15
                        spacing: 20 // 选项之间的间距
                        Repeater{
                            model: index === 0 ? ["不分文件夹", "按歌手分文件夹", "按歌手/专辑分文件夹"] : ["歌曲名", "歌曲-歌手名", "歌曲-专辑..."] // 截图末尾有截断

                            RadioButton{
                                text: modelData
                                ButtonGroup.group: singGroup
                                checked: index === 0
                            }
                        }
                    }
                }
            }
        }
    }

    //分割线
    SplitLine{}
}
