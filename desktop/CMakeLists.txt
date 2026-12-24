cmake_minimum_required(VERSION 3.21)
project(AdityaDesktop VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(Qt6 6.4 REQUIRED COMPONENTS Widgets)
qt_standard_project_setup()

qt_add_executable(aditya-desktop
    src/main.cpp
    src/desktopwindow.cpp
    src/desktopwindow.h
)
target_link_libraries(aditya-desktop PRIVATE Qt6::Widgets)

if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    target_compile_options(aditya-desktop PRIVATE -Wall -Wextra -Wpedantic)
endif()

install(TARGETS aditya-desktop RUNTIME DESTINATION bin)
