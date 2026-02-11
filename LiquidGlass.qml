//
// Created by WswDay2022.
//

pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Shapes

Item {
    id: liquidGlass

    property var source
    property real radius: 5
    property int angle: 90
    property int glowMode: 1
    property real powFactor: 16
    property real factor: 0.6
    property real noise: 0.06
    property real glowWeight: 0.38
    property real glowBias: -0.097
    property real glowEdge0: 0.5
    property real glowEdge1: -0.5
    property real glowFocus: 0
    property vector4d color: Qt.vector4d(1.0, 1.0, 1.0, 1.0);
    property vector4d glowColor: Qt.vector4d(1.0, 1.0, 1.0, 0.5)
    property size sourceSize: Qt.size(liquidGlass.width, liquidGlass.height)
    property rect sourceRect: Qt.rect(x, y, width, height)

    ShaderEffectSource {
        id: sceneSource
        live: true
        anchors.fill: parent
        sourceItem: liquidGlass.source
        textureSize: liquidGlass.sourceSize
        sourceRect: liquidGlass.sourceRect
        // 如果你设置了这个，那么除了MainWindow中的backImg将会被隐藏
        // hideSource: true
        visible: false
    }

    ShaderEffect {
        anchors.fill: parent

        property var u_in: sceneSource;
        property real u_noise: liquidGlass.noise
        property real u_glowWeight: liquidGlass.glowWeight
        property real u_glowBias: liquidGlass.glowBias
        property real u_glowEdge0: liquidGlass.glowEdge0
        property real u_glowEdge1: liquidGlass.glowEdge1
        property real u_glowFocus: liquidGlass.glowFocus
        property real u_glowAngle: liquidGlass.angle * 180 / 3.1415926;
        property real u_powFactor: liquidGlass.powFactor
        property real u_factor: liquidGlass.factor
        property int u_cornerRadius: liquidGlass.radius
        property int u_glowPattern: liquidGlass.glowMode
        property size u_resolution: liquidGlass.sourceSize
        property vector4d u_color: liquidGlass.color
        property vector4d u_glowColor: liquidGlass.glowColor

        fragmentShader: "qrc:/shaders/liquidGlass.frag.qsb";
        vertexShader: "qrc:/shaders/liquidGlass.vert.qsb";
    }
}