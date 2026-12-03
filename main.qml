import QtQuick 2.15
import QtQuick.Controls
import Qt.labs.platform
import "./Src/musicApp"
import "./Src/leftPage"
import "./Src/rightPage"
import "./Src/playPage"
import "./Src/loginPopups"
import "./Src/basic"
import "./Src/commonUI"
MusicApp {

    id:window

    //左边边框
    LeftPage{
        id:leftRect
    }

    //右边边框
    RightPage{
        id:rightRect
    }

    //底部边框
    PlayPage{
        id:bottomRect
    }

    LoginPopup{
        id:loginPopup
    }

    LoginByOtherMeansPopup{
        id:loginByOtherMeansPopup
    }

    ColorSelect{
        id:colorSelect
    }

}
