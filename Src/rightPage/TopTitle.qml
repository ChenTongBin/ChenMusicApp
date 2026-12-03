import QtQuick 2.15
import "../title"
Item {

    //引擎搜索
    Search{
        id:search
    }

    //登录
    UserCommonSetting{
        id:userCommonSetting
    }

    //窗口大小化
    MaxAndMin{
        id:maxAndmin
    }
}
