cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_pdflib LANGUAGES C Fortran)

# NANOCERNLIB_TEST_LEGACY=ON links only ${NANOCERNLIB_LIBRARIES} instead of
# nanocernlib::mclibs (the case reported in PR #7)
option(NANOCERNLIB_TEST_LEGACY "Link NANOCERNLIB_LIBRARIES instead of nanocernlib::mclibs" OFF)

find_package(nanocernlib REQUIRED)

set(COMMON ${CMAKE_CURRENT_SOURCE_DIR}/../common)
if(NANOCERNLIB_TEST_LEGACY)
  add_executable(consumer_pdflib main.F ${COMMON}/defs_absent.F)
  target_link_libraries(consumer_pdflib ${NANOCERNLIB_LIBRARIES})
else()
  add_executable(consumer_pdflib main.F ${COMMON}/defs_targets.F)
  target_link_libraries(consumer_pdflib nanocernlib::mclibs)
endif()
