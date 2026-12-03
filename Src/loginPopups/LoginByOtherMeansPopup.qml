import QtQuick 2.15
import QtQuick.Controls.Basic 2.15
import "../basic"
import "../commonUI"
Popup {
    anchors.centerIn: parent
    width: 466
    height: 638
    clip:true
    closePolicy: Popup.NoAutoClose
    background: Rectangle{
        anchors.fill: parent
        color:"#1b1b23"
        radius: 10
        border.width: 1
        border.color: "#75777f"
        Image{
            id:qrcode
            scale: 0.15
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.leftMargin: -320
            anchors.topMargin: -320
            source: "/img/Resources/mianPopups/qrcode.jpg"
            MouseArea{
                anchors.left: parent.left
                anchors.top: parent.top
                width: 400
                height: 400
                hoverEnabled: true
                onEntered: {
                    cursorShape = Qt.PointingHandCursor
                }
                onExited: {
                    cursorShape = Qt.ArrowCursor
                }
                onClicked: {
                    loginByOtherMeansPopup.close()
                    loginPopup.open()
                }
            }
        }
        Canvas{
            id:canvas
            anchors.fill: parent
            onPaint: {
                let ctx = canvas.getContext("2d")
                ctx.beginPath()
                ctx.moveTo(180, 1)
                ctx.lineTo(1,180)
                ctx.lineTo(180,180)
                ctx.lineTo(180,1)
                ctx.fillStyle = "#1b1b23"
                ctx.fill()
            }
        }
        //关闭
        Image {
            scale: 1.5
            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 30
            anchors.rightMargin: 30
            source: "qrc:/img/Resources/title/close.png"
            MouseArea{
                anchors.fill: parent
                onEntered: {
                    cursorShape = Qt.PointingHandCursor
                    hoverEnabled: true
                }
                onExited: {
                    cursorShape = Qt.ArrowCursor
                }
                onClicked: {
                    loginByOtherMeansPopup.close()
                }
            }
        }
        //图片跟标题
        Row{
            id:titleRowItems
            spacing: 10
            anchors.topMargin: 100
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            Image{
                source: "qrc:/img/Resources/title/logo.png"
            }
            Label{
                color:"white"
                font.bold: true
                text: "陈易云音乐"
                font.pixelSize: 32
                font.family: BasicConfig.commFont
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        //账号密码输入
        Column{
            id:loginColumnItems
            anchors.top: titleRowItems.bottom
            anchors.topMargin: 40
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.verticalCenter: parent.verticalCenter
            spacing: 40 // ✅ 核心：所有的垂直间距全权交给 Column 的 spacing 来管

            // ================= 账号输入框区域 =================
            Item {
                width: 400
                height: 40

                TextField{
                    id: telNumberTextField
                    anchors.fill: parent
                    font.pixelSize: 18
                    leftPadding: 80
                    font.family: BasicConfig.commFont
                    color: BasicConfig.fieldTextColor
                    placeholderText: "请输入手机号"
                    placeholderTextColor: BasicConfig.defaultFontNormalColor
                    verticalAlignment: Text.AlignVCenter

                    background: Rectangle{
                        anchors.fill: parent
                        radius: telNumberTextField.height/2
                        color: BasicConfig.fieldBgColor
                        border.width: 1
                        border.color: telNumberTextField.focus ? BasicConfig.fieldBgColor : BasicConfig.fieldBgBordColor
                    }
                }

                // +86 前缀覆盖层
                Item{
                    id: countryTelTextItem
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    width: telNumberTextField.leftPadding

                    Row{
                        anchors.centerIn: parent
                        spacing: 10
                        Label{
                            id: countryTelNumText
                            text: "+86"
                            color: "white"
                            font.bold: true
                            font.pixelSize: 20
                            font.family: BasicConfig.commFont
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Label{
                            id: arrowLabel
                            text: ">"
                            color: "white"
                            rotation: 90
                            font.bold: true
                            font.pixelSize: 20
                            font.family: BasicConfig.commFont
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: cursorShape = Qt.PointingHandCursor
                        onExited: cursorShape = Qt.ArrowCursor
                        onClicked: telDatasPop.open()
                    }
                }
            }

            // ================= 密码输入框区域 =================
            Item {
                width: 400
                height: 40

                TextField{
                    id: pwdTextField
                    anchors.fill: parent
                    font.pixelSize: 18
                    font.family: BasicConfig.commFont
                    color: BasicConfig.fieldTextColor
                    placeholderText: "请输入密码"
                    placeholderTextColor: BasicConfig.defaultFontNormalColor
                    echoMode: TextInput.Password
                    verticalAlignment: Text.AlignVCenter

                    background: Rectangle{
                        anchors.fill: parent
                        radius: pwdTextField.height/2
                        color: BasicConfig.fieldBgColor
                        border.width: 1
                        border.color: pwdTextField.focus ? BasicConfig.fieldBgColor : BasicConfig.fieldBgBordColor
                    }
                }

                // 密码可见与不可见 | 删除密码×，覆盖在右侧
                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: 20
                    spacing: 10

                    Image {
                        id: clearPwdImg
                        visible: pwdTextField.text !== ""
                        anchors.verticalCenter: parent.verticalCenter
                        source: "qrc:/img/Resources/mianPopups/clear.png"
                        MouseArea {
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: cursorShape = Qt.PointingHandCursor
                            onExited: cursorShape = Qt.ArrowCursor
                            onClicked: pwdTextField.text = ""
                        }
                    }
                    Image{
                        id: seeEnabledImg
                        source: seeEnabled ? "qrc:/img/Resources/mianPopups/see.png" : "qrc:/img/Resources/mianPopups/nosee.png"
                        anchors.verticalCenter: parent.verticalCenter
                        property bool seeEnabled: false
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: cursorShape = Qt.PointingHandCursor
                            onExited: cursorShape = Qt.ArrowCursor
                            onClicked: {
                                seeEnabledImg.seeEnabled = !seeEnabledImg.seeEnabled
                                pwdTextField.echoMode = seeEnabledImg.seeEnabled ? TextInput.Normal : TextInput.Password
                            }
                        }
                    }
                }
            }

            // ================= 记住密码 / 忘记密码 =================
            Item{
                width: 400
                height: 25

                // 记住密码
                CheckBox{
                    text: "记住密码"
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                }

                // 忘记密码与验证码登录
                Row{
                    height: 25
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 10

                    Label{
                        color: "#818186"
                        text: "忘记密码"
                        font.pixelSize: 20
                        font.family: BasicConfig.commFont
                        anchors.verticalCenter: parent.verticalCenter
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: cursorShape = Qt.PointingHandCursor
                            onExited: cursorShape = Qt.ArrowCursor
                        }
                    }
                    Rectangle{
                        width: 1
                        height: 20
                        color: "#818186"
                        anchors.verticalCenter: parent.verticalCenter
                    }
                    Label{
                        color: "#818186"
                        text: "验证码登录"
                        font.pixelSize: 20
                        font.family: BasicConfig.commFont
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

            // ================= 登录按键 =================
            Rectangle{
                id: loginBtn
                width: 400
                height: 50
                radius: height/2
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{ color: "#e93b63"; position: 0 }
                    GradientStop{ color: "#e84f50"; position: 1 }
                }
                Label{
                    color: "white"
                    text: "登录"
                    font.pixelSize: 24
                    font.family: BasicConfig.commFont
                    anchors.centerIn: parent
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        loginBtn.opacity = 0.8
                        cursorShape = Qt.PointingHandCursor
                    }
                    onExited: {
                        loginBtn.opacity = 1
                        cursorShape = Qt.ArrowCursor
                    }
                }
            }

            // ================= 注册按键 =================
            Label{
                id: registBtn
                color: "#818186"
                text: "注册"
                font.pixelSize: 20
                font.family: BasicConfig.commFont
                anchors.horizontalCenter: parent.horizontalCenter // ✅ 水平居中交给这里
            }

            // ================= 底部其他登录方式图片 =================
            Row{
                id: otherMothodRow
                spacing: 30
                anchors.horizontalCenter: parent.horizontalCenter // ✅ 水平居中交给这里
                Repeater{
                    model:[
                        "qrc:/img/Resources/mianPopups/wx_normal.png",
                        "qrc:/img/Resources/mianPopups/QQ_normal.png",
                        "qrc:/img/Resources/mianPopups/sina_normal.png",
                        "qrc:/img/Resources/mianPopups/wy_normal.png"
                    ]
                    Rectangle{
                        width: 40
                        height: width
                        radius: width/2
                        color: "transparent"
                        border.width: 1
                        border.color: BasicConfig.fieldBgBordColor
                        Image{
                            id: loginMethodIcon
                            scale: index === 3 ? 0.6 : 1
                            anchors.centerIn: parent
                            source: modelData
                        }
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: cursorShape = Qt.PointingHandCursor
                            onExited: cursorShape = Qt.ArrowCursor
                        }
                    }
                }
            }

            // ================= 同意条款 =================
            Item{
                width: 400
                height: 25

                Row{
                    anchors.fill: parent
                    spacing: 5

                    // 自定义的圆形复选框
                    Rectangle{
                        width: 24
                        height: width
                        radius: width/2
                        border.width: 1
                        color: selected ? "#eb4d44" : "transparent"
                        border.color: selected ? "#eb4d44" : BasicConfig.fieldBgBordColor
                        property bool selected: false

                        Label{
                            visible: parent.selected
                            color: "white"
                            font.bold: true
                            text: "√"
                            font.pixelSize: 18
                            font.family: BasicConfig.commFont
                            anchors.centerIn: parent
                        }

                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: parent.selected = !parent.selected
                        }
                    }

                    // 动态生成右侧的条款文字
                    Repeater{
                        model: 4
                        Label{
                            font.bold: true
                            text: if(index === 0) "同意"
                                  else if(index === 1) "《服务条款》"
                                  else if(index === 2) "《隐私政策》"
                                  else if(index === 3) "《儿童隐私政策》"
                            color: index > 0 ? "#5d72aa" : "#8e8e92"
                            font.pixelSize: 15
                            font.family: BasicConfig.commFont
                            anchors.verticalCenter: parent.verticalCenter // ✅ 内部的文字行可以垂直居中

                            MouseArea{
                                anchors.fill: parent
                                hoverEnabled: true
                                onEntered: {
                                    cursorShape = Qt.PointingHandCursor
                                    parent.opacity = 0.8
                                }
                                onExited: {
                                    parent.opacity = 1
                                    cursorShape = Qt.ArrowCursor
                                }
                            }
                        }
                    }
                }
            }
        }

        ListModel{
            id:nationFlagsModel
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/china.png";country:"中国";tel:"+86"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/hk.png";country:"中国香港";tel:"+852"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/am.png";country:"中国澳门";tel:"+853"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/kor.png";country:"韩国";tel:"+82"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/amarican.png";country:"美国";tel:"+1"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/Germany.png";country:"德国";tel:"+49"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/canada.png";country:"加拿大";tel:"+1"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/ita.png";country:"意大利";tel:"+39"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/Netherland.png";country:"荷兰";tel:"+31"}
            ListElement{src:"qrc:/img/Resources/mianPopups/nationFlags/england.png";country:"英国";tel:"+44"}
        }
        Image{
            id:nationFlagRange
            visible: false
            source: "/img/Resources/mianPopups/nationFlags/amarican.png"
        }
        //国家号码前缀下拉框
        Popup{
            id:telDatasPop
            width: telNumberTextField.width
            x:40
            y:230
            height: 370
            background: Rectangle{
                anchors.fill: parent
                radius: 10
                color:"#2d2d37"
                clip: true
                ListView{
                    id:listView
                    anchors.fill: parent
                    anchors.topMargin: 15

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

                    model: nationFlagsModel

                    delegate: Rectangle{
                        id:rec
                        height: 50
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.rightMargin: 12
                        color: "transparent"

                        Image{
                            id: nationFlagImg
                            anchors.left: parent.left
                            anchors.leftMargin: 20
                            anchors.verticalCenter: parent.verticalCenter
                            width: nationFlagRange.implicitWidth
                            height: nationFlagRange.implicitHeight
                            source: src
                        }
                        Text {
                            text: country
                            color:"#b7b7ba"
                            font.bold: true
                            font.pixelSize: 20
                            font.family: BasicConfig.commFont
                            anchors.left: nationFlagImg.right
                            anchors.leftMargin: 8
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Text {
                            text: tel
                            color:"#b7b7ba"
                            font.bold: true
                            font.pixelSize: 20
                            font.family: BasicConfig.commFont
                            anchors.right: parent.right
                            anchors.rightMargin: 50
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            onEntered: {
                                rec.color = "#393943"
                                cursorShape = Qt.PointingHandCursor
                            }
                            onExited: {
                                rec.color = "transparent"
                                cursorShape = Qt.ArrowCursor
                            }
                            onClicked: {
                                countryTelNumText.text = tel
                                telDatasPop.close()
                            }
                        }

                    }
                }
            }
        }
    }
}