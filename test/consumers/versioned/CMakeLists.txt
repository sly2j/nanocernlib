cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_versioned LANGUAGES C Fortran)

find_package(nanocernlib 1.0 REQUIRED)
message(STATUS "nanocernlib_VERSION = ${nanocernlib_VERSION}")

add_executable(consumer_versioned main.F)
target_link_libraries(consumer_versioned nanocernlib::packlib)
