pragma Singleton
import QtQuick 2.15

QtObject{
    signal blankAreaClicked()//空窗口区域被点击
    signal openColorSelectPopup()        //弹出颜色对话框
    readonly property string commFont: "微软雅黑 Light"        //通用默认字体
    readonly property color commGray : "#2d2d37"        //通用灰
    readonly property color fieldTextColor: "#d9d9da"       //输入文本框中的默认字体颜色
    readonly property color fieldBgBordColor: "#303037"        //输入文本框当中的背景边框色
    readonly property color defaultFontNormalColor: "#a1a1a3"        //文字正常状态下的默认颜色
    readonly property color fieldBgColor: "#222"        //输入文本框当中的背景色

    readonly property real wScale : Screen.width/2560                           //控件横向缩放级数

    property color finishedLyricsUpColor: "#ee8784"       // 已播放歌词的上渐变颜色
    property color finishedLyricsDownColor: "#f3b3b1"     // 已播放歌词的下渐变颜色
    property color finishedLyricsBorderColor: "#ffff91"   // 已播放歌词的边框颜色

    property color unFinishedLyricsUpColor: "white"       // 未播放歌词的上渐变颜色
    property color unFinishedLyricsDownColor: "#ddd"      // 未播放歌词的下渐变颜色
    property color unFinishedLyricsBorderColor: "white"   // 未播放歌词的边框颜色
    property bool playFlagState: true //设置界面颜色选择窗口是否是播放

    property var behaviorStack: []          //行为栈\
    property var num: []
}
