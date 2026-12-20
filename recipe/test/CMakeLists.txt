cmake_minimum_required(VERSION 3.15)
project(ftgl_test LANGUAGES CXX)

find_package(FTGL CONFIG REQUIRED)
find_package(Freetype REQUIRED)
find_package(OpenGL REQUIRED)

add_executable(ftgl_test test.cpp)
target_include_directories(ftgl_test PRIVATE ${FTGL_INCLUDE_DIR})
target_link_libraries(ftgl_test PRIVATE ftgl Freetype::Freetype ${OPENGL_LIBRARIES})
