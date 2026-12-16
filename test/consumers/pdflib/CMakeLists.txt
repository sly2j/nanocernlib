cmake_minimum_required(VERSION 3.5...3.31)
project(consumer_pdflib LANGUAGES C Fortran)

# NANOCERNLIB_TEST_LEGACY=ON links the legacy variable instead of the target
# (the case reported in PR #7)
option(NANOCERNLIB_TEST_LEGACY "Link ${NANOCERNLIB_LIBRARIES} instead of nanocernlib::mclibs" OFF)

find_package(nanocernlib REQUIRED)

add_executable(consumer_pdflib main.F)
if(NANOCERNLIB_TEST_LEGACY)
  include_directories(${NANOCERNLIB_INCLUDE_DIR})
  add_definitions(${NANOCERNLIB_DEFINITIONS})
  target_link_libraries(consumer_pdflib ${NANOCERNLIB_LIBRARIES})
else()
  target_link_libraries(consumer_pdflib nanocernlib::mclibs)
endif()
