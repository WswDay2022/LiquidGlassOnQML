cmake_minimum_required(VERSION 4.0)
project(LiquidGlassOnQML)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_PREFIX_PATH "Qt6.9.0 Mingw_64路径")
add_definitions(-DQT_IMPORT_PATH="${CMAKE_PREFIX_PATH}/qml")

find_package(Qt6 COMPONENTS
    Core
    Quick
    Qml
    QuickControls2
    ShaderTools
    REQUIRED
)

qt6_add_executable(LiquidGlassOnQML
    "assets.qrc"
    main.cpp
)

target_link_libraries(LiquidGlassOnQML PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    Qt6::Qml
    Qt6::QuickControls2
)

set(qml_files
    "LiquidGlass.qml"
    "MainWindow.qml"
)

qt6_add_qml_module(LiquidGlassOnQML
    URI "LiquidGlass"
    VERSION 1.0
    QML_FILES ${qml_files}
    RESOURCES "assets.qrc"
)

qt6_add_shaders(LiquidGlassOnQML
    PREFIX "/"
    FILES
    shaders/liquidGlass.frag
    shaders/liquidGlass.vert
)