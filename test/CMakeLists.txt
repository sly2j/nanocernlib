# Consumer tests for an installed nanocernlib.
#
# Standalone project, independent of the main build. Install nanocernlib
# first, then:
#
#   cmake -S test -B build-test -DCMAKE_PREFIX_PATH=<install prefix>
#   ctest --test-dir build-test --output-on-failure   # CMake >= 3.20
#   (cd build-test && ctest --output-on-failure)      # older CMake
#
# Each directory under test/consumers is configured, built and run as a
# separate project against the installed package. The user package registry
# is ignored, so only the given prefix is tested.
cmake_minimum_required(VERSION 3.5...3.31)
project(nanocernlib_consumer_tests LANGUAGES NONE)

enable_testing()

set(CONSUMERS_DIR "${CMAKE_CURRENT_SOURCE_DIR}/consumers")

# add_consumer(<test name> <consumer dir> [extra -D options...])
function(add_consumer name dir)
  add_test(NAME ${name}
    COMMAND ${CMAKE_CTEST_COMMAND}
      --build-and-test "${CONSUMERS_DIR}/${dir}" "${CMAKE_CURRENT_BINARY_DIR}/${name}"
      --build-generator "${CMAKE_GENERATOR}"
      --build-options -DCMAKE_PREFIX_PATH=${CMAKE_PREFIX_PATH}
        -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON ${ARGN}
      --test-command "${CMAKE_CURRENT_BINARY_DIR}/${name}/consumer_${dir}")
endfunction()

add_consumer(hbook hbook)
add_consumer(mathlib mathlib)
add_consumer(geant geant)
add_consumer(pdflib pdflib)
add_consumer(pdflib_legacy pdflib -DNANOCERNLIB_TEST_LEGACY=ON)
add_consumer(legacy legacy)
add_consumer(versioned versioned)

# installed geant321 headers (FLUKA include files absent)
list(GET CMAKE_PREFIX_PATH 0 NANOCERNLIB_TEST_PREFIX)
add_test(NAME headers COMMAND ${CMAKE_COMMAND}
  -DPREFIX=${NANOCERNLIB_TEST_PREFIX} -P ${CMAKE_CURRENT_SOURCE_DIR}/check_headers.cmake)

# nanocernlib built with add_subdirectory inside the consumer (old and new
# target names); this builds the libraries again
set(NANOCERNLIB_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/.." CACHE PATH
  "nanocernlib source tree for the add_subdirectory test")
add_test(NAME subdir
  COMMAND ${CMAKE_CTEST_COMMAND}
    --build-and-test "${CONSUMERS_DIR}/subdir" "${CMAKE_CURRENT_BINARY_DIR}/subdir"
    --build-generator "${CMAKE_GENERATOR}"
    --build-options -DNANOCERNLIB_SOURCE_DIR=${NANOCERNLIB_SOURCE_DIR}
    --test-command ${CMAKE_CTEST_COMMAND} --output-on-failure)
