cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_subdir LANGUAGES C Fortran)

# nanocernlib built inside the consumer with add_subdirectory, as SIMC does.
# The 1.0 target names give a complete link line and no definitions; the
# nanocernlib:: names add the CERNLIB_ definitions and include directories.
if(NOT NANOCERNLIB_SOURCE_DIR)
  message(FATAL_ERROR "set NANOCERNLIB_SOURCE_DIR to the nanocernlib source tree")
endif()
add_subdirectory(${NANOCERNLIB_SOURCE_DIR} nanocernlib)

set(CONSUMERS ${CMAKE_CURRENT_SOURCE_DIR}/..)
add_executable(consumer_subdir_legacy
  ${CONSUMERS}/pdflib/main.F ${CONSUMERS}/common/defs_absent.F)
target_link_libraries(consumer_subdir_legacy nanocernlib_mclibs)
add_executable(consumer_subdir_targets
  ${CONSUMERS}/pdflib/main.F ${CONSUMERS}/common/defs_targets.F)
target_link_libraries(consumer_subdir_targets nanocernlib::mclibs)

enable_testing()
add_test(NAME subdir_legacy COMMAND consumer_subdir_legacy)
add_test(NAME subdir_targets COMMAND consumer_subdir_targets)
