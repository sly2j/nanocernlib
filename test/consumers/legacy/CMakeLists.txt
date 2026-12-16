cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_legacy LANGUAGES C Fortran)

# Old-style consumer using only the variables; must work with 1.0.x and 1.1.x
find_package(nanocernlib REQUIRED)

include_directories(${NANOCERNLIB_INCLUDE_DIR})
add_definitions(${NANOCERNLIB_DEFINITIONS})

add_executable(consumer_legacy main.F)
target_link_libraries(consumer_legacy ${NANOCERNLIB_LIBRARIES})
