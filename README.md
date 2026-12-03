# MusicApp · QML 桌面音乐客户端 UI

> 一个基于 **Qt 6 / Qt Quick(QML)** 的桌面端音乐应用界面实现，以网易云音乐 PC 客户端为参照，完整还原主界面三栏布局、精选内容、多级导航、设置中心、登录弹窗与桌面歌词配色等交互。
>
> 纯声明式前端实现：**零业务后端、零图片编辑**，全部布局、动效、自绘控件与着色器均由 QML / GLSL 手写完成。

- **技术栈**：Qt 6.11 · Qt Quick · QML · Qt Quick Controls 2 · Qt Quick Effects · GLSL / QSB · Qt.labs.platform
- **代码规模**：40 个 QML 文件，6,189 行 QML 源码，125 张切图资源，1 个自定义片元着色器
- **运行平台**：Windows（MinGW 64-bit），主窗口 1317 × 800，支持无边框自绘标题栏

---

## 一、功能特性

### 主框架
- **三栏自适应布局**：左侧导航栏（255px）+ 顶部标题栏（60px）+ 中部内容区 + 底部播放栏（100px），完全由锚点与相对约束驱动，不使用绝对像素定位的主结构。
- **无边框窗口**：`Qt.FramelessWindowHint` + 自绘标题栏，通过 `MouseArea` 计算鼠标增量实现任意区域拖拽，最小化 / 全屏 / 关闭按钮复用原生 `window.showMinimized()` 等接口。
- **统一返回栈**：标题栏左侧返回按钮可跨层级回退，Tab 选中态、页面栈、索引堆栈同步还原。

### 内容页（精选）
- **轮播图**：`Timer` 驱动 + `ListModel` 首尾轮转（`append(get(0))` / `remove(0)`），配合 `ListView` 的 `remove` / `removeDisplaced` 转场实现无缝滑动；底部 7 点指示器用 `ParallelAnimation` 做"放大—位移—复位"协同动画。
- **横向内容流**：官方歌单、最近播放、热门播客、有声书四个横滑模块，箭头翻页采用 `NumberAnimation` + `Easing.InOutQuad`，并根据容器宽度动态计算卡片缩放比与偏移量。
- **歌单 / 排行榜 / 歌手 / 歌单广场**：内嵌二级 `StackView` 的子页面路由，Tab 与页面栈双向同步。

### 搜索与登录
- **搜索浮层**：输入框获得焦点即弹出，内含搜索历史（`Flow` 自动换行 + 展开/收起阈值控制）、热搜榜（前三名高亮）、`Flickable` 虚拟滚动与自绘 `ScrollBar`。
- **登录弹窗**：扫码登录 ⇄ 账号密码登录双向过渡，使用 `ParallelAnimation` 同时驱动 6 个属性（位置、缩放、透明度、偏移）实现形变转场；手机号国家区号下拉、密码可见性切换、第三方登录图标矩阵。
- **Canvas 自绘**：用 `Canvas` 2D API 绘制弹窗切角，避免额外切图。

### 设置中心
十大模块完整还原：账号、常规、系统、播放、消息与隐私、快捷键、音质与下载、桌面歌词、工具、关于。整体为 `Flickable` + `Column` 分组，每组独立 QML 组件。

其中**桌面歌词**模块是技术密度最高的部分：
- 已播放 / 未播放双色渐变歌词预览，通过 **GLSL 片元着色器** 将垂直渐变"贴"到文字轮廓上；
- 支持字体、字号、字粗、描边、单行/并排、横排/竖排、对齐方式等 10 余项参数；
- 内置 8 套配色方案，自定义配色走 `ColorDialog` 原生取色器，确认后写回全局单例，预览区实时联动。

### 自研控件库
`CheckBox`、`RadioButton`、`ComBox`（ComboBox 全量重绘：圆角背景 + Popup + ListView + 自绘滚动条）、`ShotCutTextField`（无限循环 `SequentialAnimation` 模拟光标呼吸）、`SplitLine`、`FolderSet`（`FolderDialog` 原生目录选择）、`ColorSelect`。

---

## 二、技术栈

| 分类 | 技术 / 模块 | 用途 |
| --- | --- | --- |
| 语言 | QML、JavaScript(ES6)、GLSL | UI 声明、逻辑脚本、自定义着色器 |
| 框架 | Qt 6.11.1、Qt Quick | 声明式 UI 与渲染框架 |
| 容器 | `Window`、`Item`、`Rectangle`、`Row/Column/Flow/Grid`、`StackView`、`Flickable`、`ListView`、`Repeater` | 布局、页面栈、滚动与列表虚拟化 |
| 控件 | Qt Quick Controls 2（`Popup`、`ComboBox`、`TextField`、`ScrollBar`、`TapHandler`） | 控件基座，全部样式重写 |
| 图形特效 | Qt Quick Effects（`MultiEffect`）、`ShaderEffect`、`layer.effect`、`Gradient` | 图标悬停着色、渐变文字、遮罩合成 |
| 着色器工具链 | `qsb`（Qt Shader Baker）→ `.frag.qsb`，`std140` uniform block | 着色器跨后端编译与资源内嵌 |
| 原生集成 | `Qt.labs.platform`（`ColorDialog`、`FolderDialog`）、`Qt.openUrlExternally` | 系统对话框与外部跳转 |
| 动画 | `NumberAnimation`、`PropertyAnimation`、`ParallelAnimation`、`SequentialAnimation`、`ScriptAction`、`Transition` | 转场、指示器、光标、翻页 |
| 绘图 | `Canvas` 2D Context | 自绘切角 |
| 构建 | qmake（`.pro`）、Qt Resource System（3 个 `.qrc`）、MinGW 64-bit | 构建与资源打包 |
| 架构模式 | Singleton 全局状态、闭包命令栈、URL 路由守卫、组件化分组 | 状态管理与导航 |

---

## 三、目录结构

```text
MusicApp/
├── main.qml                       # 根窗口装配：左栏 / 右栏 / 播放栏 / 弹窗
├── main.cpp                       # QQmlApplicationEngine 启动 + 单例类型注册
├── MusicApp.pro                   # qmake 工程（QT += quick widgets）
├── qml.qrc                        # QML 源码资源
├── res.qrc                        # 图片资源（prefix=/img）
├── resources.qrc                  # 着色器资源（prefix=/shaders）
├── Resources/                     # 切图（图标、封面、封面墙、国旗等）
└── Src/
    ├── basic/                     # BasicConfig.qml：全局单例（主题色 / 字体 / 信号 / 行为栈）
    ├── commonUI/                  # 自研通用控件：CheckBox、ComBox、ColorSelect、FolderSet...
    ├── musicApp/                  # MusicApp.qml：无边框窗口 + 拖拽 + 窗口标志
    ├── leftPage/                  # 左侧导航（Logo、精选/播客/动态、我的音乐、创建歌单）
    ├── rightPage/
    │   ├── RightPage.qml          # 右侧容器 + 一级 StackView
    │   ├── TopTitle.qml           # 顶部标题栏装配
    │   ├── stackPages/
    │   │   ├── CloudMusicCherryPick.qml   # 精选页 + 二级 StackView + 顶部 Tab
    │   │   ├── settings.qml               # 设置页（Flickable + 10 个分组）
    │   │   ├── gradient_mask.frag(.qsb)   # 自定义渐变遮罩着色器
    │   │   ├── CherryPickItems/           # 轮播、官方歌单、最近播放、热门播客、有声书
    │   │   ├── cloudMusicCherryPick/      # 精选 / 歌单广场 / 排行榜 / 歌手
    │   │   └── settingItems/              # 设置中心 10 个业务分组
    ├── playPage/                  # 底部播放栏（唱片、控制键、进度条、音量/播放列表）
    ├── loginPopups/               # 扫码登录、账号密码登录
    └── title/                     # 搜索框、用户区、窗口控制按钮
```

---

## 四、架构设计

### 4.1 页面骨架：三层布局 + 双级 StackView

```text
Window (1317×800, Frameless)
├── LeftPage      anchors: top / bottom(leftRect.bottom = bottomRect.top) / width 255
├── RightPage     anchors: left = leftRect.right, right/bottom = parent
│   ├── TopTitle  (搜索 / 用户 / 窗口按钮)
│   └── StackView #1  ← 一级路由（精选、设置…）
│        └── StackView #2  ← 二级路由（精选页内 4 个 Tab）
└── PlayPage      anchors: bottom / left / right, height 100
```

兄弟组件通过根级 `id`（`leftRect`、`bottomRect`）互相锚定，避免了硬编码尺寸；`StackView` 只负责视图切换，页面实例按需创建、返回自动销毁。

### 4.2 全局状态：`pragma Singleton` + qmldir

`Src/basic/BasicConfig.qml` 是唯一的状态中枢，通过两种方式注册为单例：

```qml
// Src/basic/qmldir
singleton BasicConfig BasicConfig.qml
```

```cpp
// main.cpp
qmlRegisterSingletonType(QUrl("qrc:/Src/basic/BasicConfig.qml"),
                         "BasicConfig", 1, 0, "BasicConfig");
```

它承载四类职责：

| 职责 | 内容 |
| --- | --- |
| 设计令牌 | 通用字体 `commFont`、通用灰 `commGray`、输入框 / 文字默认色 |
| 主题变量 | 歌词"已播放 / 未播放"各 3 个颜色（上渐变、下渐变、描边），被 `ColorSelect` 读写 |
| 跨组件信号 | `blankAreaClicked()`、`openColorSelectPopup()` |
| 导航状态 | `behaviorStack`（返回动作栈）、`num`（Tab 索引栈） |

### 4.3 导航：闭包命令栈（本项目的核心设计）

`StackView` 只记录"哪些页面在栈里"，但真实业务返回还需要**恢复 Tab 选中态、恢复指示器位置**。项目把"返回时要做什么"封装成闭包压入全局栈，由唯一的返回入口统一执行：

```qml
// 进入设置页：同时记录"回去怎么做"
mainStackView.push("qrc:/Src/rightPage/stackPages/settings.qml")
BasicConfig.behaviorStack.push(() => mainStackView.pop())
```

```qml
// 二级 Tab 切换：视图前进 + 索引快照 + 动作入栈
cloudMusicChrryPickStackView.push(src)
BasicConfig.behaviorStack.push(function () {
    cloudMusicChrryPickStackView.pop(src)
    selectorRep.selectedIndex = BasicConfig.num.pop()   // 红线回退到上一个 Tab
})
```

```qml
// 唯一的返回入口
if (BasicConfig.behaviorStack.length > 0)
    BasicConfig.behaviorStack.pop()()
```

**收益**：新增任意深度的页面，只要在跳转处入栈一个闭包，就自动获得正确的返回语义，无需修改任何返回按钮代码；视图与返回策略解耦。

### 4.4 路由守卫：按 `pageUrl` 去重

重复点击同一个 Tab 不应重复 push。每个页面声明自身 URL，导航前比对当前页：

```qml
// 页面内部
property string pageUrl: "qrc:/Src/rightPage/stackPages/settings.qml"

// 导航处
if (stackView.currentItem && stackView.currentItem.pageUrl === src)
    return    // 已是当前页，忽略本次点击
```

### 4.5 资源三级分包

| 文件 | prefix | 内容 |
| --- | --- | --- |
| `qml.qrc` | `/` | 40 个 QML 源文件（全部编译进二进制） |
| `res.qrc` | `/img` | 125 张切图 |
| `resources.qrc` | `/shaders` | `gradient_mask.frag.qsb` |

QML 与图片分离分包，便于后续单独替换皮肤资源而不触碰源码。

---

## 五、关键技术实现

### 5.1 无边框窗口 + 任意区域拖拽

```qml
Window {
    flags: Qt.FramelessWindowHint | Qt.Window
         | Qt.WindowSystemMenuHint
         | Qt.WindowMaximizeButtonHint | Qt.WindowMinimizeButtonHint

    MouseArea {
        anchors.fill: parent
        property point clickPos: "0,0"
        onPressed:        function (m) { clickPos = Qt.point(m.x, m.y) }
        onPositionChanged: function (m) {
            window.x += m.x - clickPos.x
            window.y += m.y - clickPos.y
        }
        onClicked: BasicConfig.blankAreaClicked()   // 点击空白 → 收起输入态 / 浮层
    }
}
```

`blankAreaClicked` 被搜索框（重置渐变）、快捷键输入框（失焦）等多处 `Connections` 订阅，实现"点空白即收起"的一致性体验。

### 5.2 渐变歌词文字：自定义 GLSL 片元着色器

`ShaderEffect` 通过 `layer.effect` 把文字图层的 `alpha` 当作遮罩，与一个垂直渐变源做合成——这是把"渐变"从背景搬到文字轮廓上的关键。

```glsl
// Src/rightPage/stackPages/gradient_mask.frag
#version 440

layout(location = 0) in  vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(binding = 1) uniform sampler2D colorSource;   // 渐变源（隐藏的 Rectangle）
layout(binding = 2) uniform sampler2D maskSource;    // 文字图层（layer 自身）

layout(std140, binding = 0) uniform buf {
    mat4  qt_Matrix;
    float qt_Opacity;
};

void main() {
    vec4 color = texture(colorSource, qt_TexCoord0);
    vec4 mask  = texture(maskSource,  qt_TexCoord0);
    fragColor  = color * mask.a * qt_Opacity;        // 用文字 alpha 裁出渐变
}
```

```qml
Label {
    id: titleLabel
    text: "陈易云音乐"; color: "white"; font.pixelSize: 64; font.bold: true
    layer.enabled: true
    layer.samplerName: "maskSource"                  // 自身作为遮罩采样器
    layer.effect: ShaderEffect {
        property var colorSource: gradientFinishedContentRect   // 渐变源作为第二输入
        fragmentShader: "qrc:/shaders/Src/rightPage/stackPages/gradient_mask.frag.qsb"
    }
}
```

配套细节：
- 渐变源是一个 `visible: false` 但 `layer.enabled: true` 的 10×10 `Rectangle`，靠 `Gradient` 生成纹理，避免额外图片；
- 文字左右两半分别用"已播放 / 未播放"两套配色裁剪，并通过 `clip: true` 的 `Item` 分割，形成卡拉 OK 式进度着色；
- 描边效果由同尺寸、偏移 1px 的 `Label` 垫底实现，成本远低于位图描边。

着色器用 Qt Shader Baker 预编译为 `.qsb`，同时携带 GLSL / HLSL / MSL 变体，保证跨图形后端可用：

```bash
qsb --glsl "100 es,120,150" --hlsl 50 --msl 12 \
    -o Src/rightPage/stackPages/gradient_mask.frag.qsb \
       Src/rightPage/stackPages/gradient_mask.frag
```

### 5.3 图标悬停着色：`MultiEffect`

125 张切图中大量图标需要"悬停转白"，若为每个状态各切一张图，资源量翻倍。项目统一用 `MultiEffect.colorization` 在 GPU 上重着色，悬停只改一个 0→1 的浮点：

```qml
Image {
    layer.enabled: true
    layer.effect: MultiEffect {
        colorization: area.containsMouse ? 1.0 : 0.0
        colorizationColor: "white"
    }
}
```

### 5.4 无限轮播：模型首尾轮转 + 转场动画

```qml
Timer {
    repeat: true; interval: 2000; running: true
    onTriggered: {
        carouselModel.append(carouselModel.get(0))   // 首元素复制到末尾
        carouselModel.remove(0)                      // 删除首元素
    }
}

ListView {
    orientation: ListView.Horizontal
    remove: Transition {
        NumberAnimation { property: "x"; from: 0; to: -460; duration: 930 * (2 - m_scale) }
    }
    removeDisplaced: Transition {
        NumberAnimation { property: "x"; duration: 1000 }
    }
    property real m_scale: (width / 950 - 1) * 0.4 + 1   // 宽度驱动的响应式缩放
}
```

模型层做"轮转"，视图层只负责动画——因此无需手写越界判断，也不需要无限宽 `ListView`。指示器同样不是静态圆点：7 个点的宽度数组为 `[0,6,8,10,8,6,0]`，`ParallelAnimation` 同步驱动所有点的 `x` 与 `width/height`，动画结束后用 `ScriptAction` 复位坐标，形成"焦点圆点随内容流动"的效果。

### 5.5 窗口切换过渡：6 属性并行编排

扫码面板与账密面板的形态切换，是 6 条 `NumberAnimation` 在一个 `ParallelAnimation` 内的同步演出（位置、缩放、透明度同时变化），配合一个 `showFlag` 布尔值双向复用同一组动画（`from`/`to` 由标志位取反），避免写两套动画。

---

## 六、构建与运行

### 环境要求

- **Qt 6.5 及以上**（开发环境：Qt 6.11.1 · MinGW 64-bit；`MultiEffect` 需 Qt 6.5+）
- 必需模块：`Qt Quick`、`Qt Quick Controls 2`、`Qt Quick Effects`、`Qt.labs.platform`
- 构建工具：qmake

### Qt Creator

1. 打开 `MusicApp.pro`；
2. 选择 `Desktop Qt 6.x MinGW 64-bit` 套件；
3. 构建并运行。

### 命令行

```bash
qmake MusicApp.pro
mingw32-make -j8
```

> 修改过 `gradient_mask.frag` 后，需重新执行 `qsb` 生成 `.frag.qsb`（见 5.2），否则运行的仍是旧着色器。

---

## 七、已知限制与后续规划

诚实记录当前边界，也是后续迭代的入口：

1. **数据层为静态 Mock**：所有内容来自 `ListModel` 硬编码，无网络请求、无本地持久化、无登录态校验。后续可接入 `QNetworkAccessManager` + JSON 模型，或引入 C++ `QAbstractListModel` 承载大数据量列表。
2. **播放器未接入音频**：底部播放条为完整交互壳（进度条可拖拽、有 hover 滑块），但未挂接 `QMediaPlayer`，进度由静态值驱动。
3. **响应式覆盖不完整**：`BasicConfig.wScale = Screen.width / 2560` 已建立缩放基准，但部分页面仍使用硬编码高度（如设置页 `contentHeight: 4850`）。后续应改为 `implicitHeight` 逐层收敛，并按 DP 单位统一。
4. **主题色未完全收敛**：颜色仍分散在各组件内联声明，仅歌词配色与通用色进了单例。可引入 `QtObject` 主题对象或 Qt 6 的 `qmltc` 类型主题。
5. **组件耦合**：部分子组件直接引用根级 `id`（`leftRect`、`bottomRect`、`mainStackView`）。可抽取为 `required property` 显式依赖，提升复用性与可测试性。
6. **无自动化测试**：可通过 `Qt Quick Test` 为自研控件补充 QML 单元测试，用 `qmltestrunner` 纳入 CI。

---

## 八、许可与声明

本项目为个人 UI 复刻练习，界面文案中的"陈易云音乐"及布局参考自网易云音乐 PC 客户端，**仅用于前端实现能力展示，不含任何原始素材的商业授权**；切图资源请勿商用。代码仅供学习与交流。
