//
// Created by WswDay2022.
//

pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Shapes
import Qt5Compat.GraphicalEffects

Window {
    id: window
    width: 1600
    height: 1000

    Component.onCompleted: {
        x = (Screen.width - width) / 2;
        y = (Screen.height - height) / 2
    }

    visible: true
    flags: Qt.Window
    modality: Qt.NonModal
    color: "transparent"

    Rectangle {
        id: content
        anchors.fill: parent
        color: "black"

        Image {
            id: backImg
            anchors.fill: parent
            source: "qrc:/assets/image_1.png"
            fillMode: Image.PreserveAspectCrop
        }

        // 这个测试面板由ai生成，懒得写了╮(╯▽╰)╭
        Rectangle {
            id: panel
            clip: true
            width: 300
            height: parent.height
            color: "#1a1a1a"
            border.color: "#333"
            border.width: 1

            Column {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "调试面板"
                        color: "white"
                        width: 60
                        font.pixelSize: 16
                        font.bold: true
                    }

                    Button {
                        width: (parent.width - 80) * 0.5
                        height: 30
                        text: "折叠/展开"
                        onClicked: {
                            panel.height = panel.height === content.height ? 50 : content.height
                        }
                    }

                    Button {
                        width: (parent.width - 80) * 0.5
                        height: 30
                        text: "重置设置"
                        onClicked: {
                            liquidGlass.radius = 250;
                            liquidGlass.angle = 90;
                            liquidGlass.glowMode = 1;
                            liquidGlass.powFactor = 16;
                            liquidGlass.factor = 0.6;
                            liquidGlass.noise = 0.06;
                            liquidGlass.glowWeight = 0.38;
                            liquidGlass.glowBias = -0.097;
                            liquidGlass.glowEdge0 = 0.5;
                            liquidGlass.glowEdge1 = -0.5;
                            liquidGlass.glowFocus = 0;
                            liquidGlass.color = Qt.vector4d(1.0, 1.0, 1.0, 1.0);
                            liquidGlass.glowColor = Qt.vector4d(1.0, 1.0, 1.0, 0.5);

                            radiusSlider.value = 250;
                            angleSlider.value = 90;
                            glowModeCombo.currentIndex = 0;
                            powSlider.value = 16;
                            factorSlider.value = 0.6;
                            noiseSlider.value = 0.06;
                            glowWidthSlider.value = 0.38;
                            glowBiasSlider.value = -0.097;
                            glowEdge0Slider.value = 0.5;
                            glowEdge1Slider.value = -0.5;
                            glowFocusSlider.value = 0;
                            colorRSlider.value = 1.0;
                            colorGSlider.value = 1.0;
                            colorBSlider.value = 1.0;
                            colorASlider.value = 1.0;
                            glowColorRSlider.value = 1.0;
                            glowColorGSlider.value = 1.0;
                            glowColorBSlider.value = 1.0;
                            glowColorASlider.value = 0.5;
                        }
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "半径"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: radiusSlider
                        width: parent.width - 70
                        height: parent.height
                        from: 0
                        to: 300
                        value: liquidGlass.radius
                        onValueChanged: liquidGlass.radius = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "角度"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: angleSlider
                        width: parent.width - 70
                        height: parent.height
                        from: 0
                        to: 360
                        value: liquidGlass.angle
                        onValueChanged: liquidGlass.angle = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "发光模式"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    ComboBox {
                        id: glowModeCombo
                        width: parent.width - 70
                        height: parent.height
                        model: ["模式1", "模式2", "模式3"]
                        currentIndex: liquidGlass.glowMode - 1
                        onCurrentIndexChanged: liquidGlass.glowMode = currentIndex + 1
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "Pow因子"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: powSlider
                        width: parent.width - 70
                        height: parent.height
                        from: 1
                        to: 32
                        value: liquidGlass.powFactor
                        onValueChanged: liquidGlass.powFactor = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "因子"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: factorSlider
                        width: parent.width - 70
                        height: parent.height
                        from: 0
                        to: 1
                        stepSize: 0.01
                        value: liquidGlass.factor
                        onValueChanged: liquidGlass.factor = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "噪点"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: noiseSlider
                        width: parent.width - 70
                        height: parent.height
                        from: 0
                        to: 0.5
                        stepSize: 0.01
                        value: liquidGlass.noise
                        onValueChanged: liquidGlass.noise = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "发光宽度"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: glowWidthSlider
                        width: parent.width - 70
                        height: parent.height
                        from: 0
                        to: 1
                        stepSize: 0.01
                        value: liquidGlass.glowWeight
                        onValueChanged: liquidGlass.glowWeight = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "发光偏置"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: glowBiasSlider
                        width: parent.width - 70
                        height: parent.height
                        from: -1
                        to: 1
                        stepSize: 0.01
                        value: liquidGlass.glowBias
                        onValueChanged: liquidGlass.glowBias = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "发光边缘0"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: glowEdge0Slider
                        width: parent.width - 70
                        height: parent.height
                        from: -1
                        to: 1
                        stepSize: 0.01
                        value: liquidGlass.glowEdge0
                        onValueChanged: liquidGlass.glowEdge0 = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "发光边缘1"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: glowEdge1Slider
                        width: parent.width - 70
                        height: parent.height
                        from: -1
                        to: 1
                        stepSize: 0.01
                        value: liquidGlass.glowEdge1
                        onValueChanged: liquidGlass.glowEdge1 = value
                    }
                }

                Row {
                    width: parent.width
                    height: 30
                    spacing: 10

                    Text {
                        text: "发光聚焦"
                        color: "white"
                        width: 60
                        verticalAlignment: Text.AlignVCenter
                        height: parent.height
                    }

                    Slider {
                        id: glowFocusSlider
                        width: parent.width - 70
                        height: parent.height
                        from: -1
                        to: 1
                        stepSize: 0.01
                        value: liquidGlass.glowFocus
                        onValueChanged: liquidGlass.glowFocus = value
                    }
                }

                Column {
                    width: parent.width
                    spacing: 5

                    Text {
                        text: "颜色 (RGBA)"
                        color: "white"
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "red"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: colorRSlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.color.x
                            onValueChanged: liquidGlass.color = Qt.vector4d(value, liquidGlass.color.y, liquidGlass.color.z, liquidGlass.color.w)
                        }
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "green"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: colorGSlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.color.y
                            onValueChanged: liquidGlass.color = Qt.vector4d(liquidGlass.color.x, value, liquidGlass.color.z, liquidGlass.color.w)
                        }
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "blue"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: colorBSlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.color.z
                            onValueChanged: liquidGlass.color = Qt.vector4d(liquidGlass.color.x, liquidGlass.color.y, value, liquidGlass.color.w)
                        }
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "white"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: colorASlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.color.w
                            onValueChanged: liquidGlass.color = Qt.vector4d(liquidGlass.color.x, liquidGlass.color.y, liquidGlass.color.z, value)
                        }
                    }
                }

                Column {
                    width: parent.width
                    spacing: 5

                    Text {
                        text: "发光颜色 (RGBA)"
                        color: "white"
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "red"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: glowColorRSlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.glowColor.x
                            onValueChanged: liquidGlass.glowColor = Qt.vector4d(value, liquidGlass.glowColor.y, liquidGlass.glowColor.z, liquidGlass.glowColor.w)
                        }
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "green"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: glowColorGSlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.glowColor.y
                            onValueChanged: liquidGlass.glowColor = Qt.vector4d(liquidGlass.glowColor.x, value, liquidGlass.glowColor.z, liquidGlass.glowColor.w)
                        }
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "blue"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: glowColorBSlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.glowColor.z
                            onValueChanged: liquidGlass.glowColor = Qt.vector4d(liquidGlass.glowColor.x, liquidGlass.glowColor.y, value, liquidGlass.glowColor.w)
                        }
                    }

                    Row {
                        width: parent.width
                        height: 30
                        spacing: 5

                        Rectangle {
                            width: 30
                            height: 30
                            color: "white"
                            border.color: "white"
                            border.width: 1
                        }

                        Slider {
                            id: glowColorASlider
                            width: parent.width - 35
                            height: 30
                            from: 0
                            to: 1
                            stepSize: 0.01
                            value: liquidGlass.glowColor.w
                            onValueChanged: liquidGlass.glowColor = Qt.vector4d(liquidGlass.glowColor.x, liquidGlass.glowColor.y, liquidGlass.glowColor.z, value)
                        }
                    }
                }
            }
        }

        Button {
            id: _1
            anchors.top: parent.top
            anchors.right: parent.right
            height: 30
            width: 100
            text: "图1"
            onClicked: {
                backImg.source = "qrc:/assets/image_1.png";
            }
        }

        Button {
            id: _2
            anchors.top: _1.bottom
            anchors.right: parent.right
            height: 30
            width: 100
            text: "图2"
            onClicked: {
                backImg.source = "qrc:/assets/image_2.png";
            }
        }

        Button {
            anchors.top: _2.bottom
            anchors.right: parent.right
            height: 30
            width: 100
            text: "图3"
            onClicked: {
                backImg.source = "qrc:/assets/image_3.png";
            }
        }

        LiquidGlass {
            id: liquidGlass

            width: 500
            height: 500
            radius: 250

            source: backImg

            MouseArea {
                id: dragger
                property bool dragging: true
                property point dragStartPos: Qt.point(0, 0)
                acceptedButtons: Qt.LeftButton
                anchors.fill: parent
                onPositionChanged: {
                    if (dragger.dragging) {
                        parent.x += mouseX - dragger.dragStartPos.x;
                        parent.y += mouseY - dragger.dragStartPos.y;
                    }
                }
                onPressed: {
                    dragger.dragStartPos = Qt.point(mouseX, mouseY);
                    dragger.dragging = true;
                }
                onReleased: dragger.dragging = false
            }
        }
    }
}