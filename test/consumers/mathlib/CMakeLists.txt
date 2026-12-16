cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_mathlib LANGUAGES C Fortran)

find_package(nanocernlib REQUIRED)

add_executable(consumer_mathlib main.F)
target_link_libraries(consumer_mathlib nanocernlib::mathlib)
