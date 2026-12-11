cmake_minimum_required(VERSION 3.0)

project(joueurs)
find_program(CCACHE_PROGRAM ccache)
if(CCACHE_PROGRAM)
    set(CMAKE_CXX_COMPILER_LAUNCHER "${CCACHE_PROGRAM}")
endif()
find_package(Threads)

set(CMAKE_BUILD_TYPE Debug)
set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED on)
set(CMAKE_CXX_EXTENSIONS off)
add_compile_options(-Wall -Wpedantic)

set(SRCS
uploadedbots/juba/JubaYaici.cpp
uploadedbots/a__/JubaYaici.cpp
uploadedbots/jubaa/JubaYaici.cpp
uploadedbots/uhi/JubaYaici.cpp
uploadedbots/juba/JubaYaici.cpp
uploadedbots/a__/JubaYaici.cpp
uploadedbots/jubaa/JubaYaici.cpp
uploadedbots/juba/JubaYaici.cpp
uploadedbots/a__/JubaYaici.cpp
uploadedbots/juba/JubaYaici.cpp
    joueur.cpp
    joueur_random.cpp
    joueur_brutal.cpp
)

set(HEADERS
uploadedbots/juba/JubaYaici.h
uploadedbots/a__/JubaYaici.h
uploadedbots/jubaa/JubaYaici.h
uploadedbots/uhi/JubaYaici.h
uploadedbots/juba/JubaYaici.h
uploadedbots/a__/JubaYaici.h
uploadedbots/jubaa/JubaYaici.h
uploadedbots/juba/JubaYaici.h
uploadedbots/a__/JubaYaici.h
uploadedbots/juba/JubaYaici.h
    joueur.h
    joueur_random.h
    joueur_brutal.h
    joueur_MCTS.h
)

file(GLOB_RECURSE BOT_SOURCES "uploadedbots/*.cpp")

add_library(joueurs ${SRCS} ${HEADERS} ${BOT_SOURCES})
target_include_directories(joueurs PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}) 
target_link_libraries(${PROJECT_NAME} ${CMAKE_THREAD_LIBS_INIT})
