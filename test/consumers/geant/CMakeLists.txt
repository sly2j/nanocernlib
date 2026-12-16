cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_geant LANGUAGES C Fortran)

find_package(nanocernlib REQUIRED)

add_executable(consumer_geant main.F)
target_link_libraries(consumer_geant nanocernlib::geant321)
