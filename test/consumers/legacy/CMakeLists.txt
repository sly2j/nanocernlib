cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_legacy LANGUAGES C Fortran)

# Old-style consumer using only the variables; must work with 1.0.x and 1.1.x
find_package(nanocernlib REQUIRED)

# NANOCERNLIB_DEFINITIONS keeps its 1.0 content
if(CMAKE_SYSTEM_NAME STREQUAL "Linux" AND NOT NANOCERNLIB_DEFINITIONS STREQUAL
    "-DCERNLIB_LINUX;-DCERNLIB_UNIX;-DCERNLIB_LNX;-DCERNLIB_QMGLIBC;-DLinux;-DCERNLIB_TYPE")
  message(FATAL_ERROR "NANOCERNLIB_DEFINITIONS changed: ${NANOCERNLIB_DEFINITIONS}")
endif()

include_directories(${NANOCERNLIB_INCLUDE_DIR})
# definitions applied by hand to main.F only; defs_absent.F checks that
# linking the libraries adds none
string(REPLACE ";" " " DEFINITION_FLAGS "${NANOCERNLIB_DEFINITIONS}")
set_source_files_properties(main.F PROPERTIES COMPILE_FLAGS "${DEFINITION_FLAGS}")

add_executable(consumer_legacy main.F
  ${CMAKE_CURRENT_SOURCE_DIR}/../common/defs_absent.F)
target_link_libraries(consumer_legacy ${NANOCERNLIB_LIBRARIES})
