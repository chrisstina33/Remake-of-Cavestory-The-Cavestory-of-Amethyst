cmake_minimum_required(VERSION 3.21)

project(CavestoryCPP LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(SDL3 CONFIG REQUIRED COMPONENTS SDL3-shared)

add_executable(CavestoryCPP
    source/src/main.cpp
    source/src/game.cpp
    source/src/graphics.cpp
)

target_include_directories(CavestoryCPP PRIVATE source/headers)
target_link_libraries(CavestoryCPP PRIVATE SDL3::SDL3)

if(WIN32 AND TARGET SDL3::SDL3-shared)
    add_custom_command(TARGET CavestoryCPP POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            $<TARGET_FILE:SDL3::SDL3-shared>
            $<TARGET_FILE_DIR:CavestoryCPP>
        VERBATIM
    )
endif()

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/CaveStory/data")
    add_custom_command(TARGET CavestoryCPP POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_directory
            "${CMAKE_CURRENT_SOURCE_DIR}/CaveStory/data"
            "$<TARGET_FILE_DIR:CavestoryCPP>/CaveStory/data"
        VERBATIM
    )
endif()
