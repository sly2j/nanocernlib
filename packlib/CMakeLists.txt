################################################################################
## CMAKE Settings
################################################################################
set (LIBRARY "nanocernlib_packlib")
set (TARGETS ${TARGETS} ${LIBRARY} PARENT_SCOPE)

################################################################################
## Sources and install headers
################################################################################
include ("cmake/cspack.cmake")
include ("cmake/epio.cmake")
include ("cmake/ffread.cmake")
include ("cmake/hbook.cmake")
include ("cmake/kernlib.cmake")
include ("cmake/zebra.cmake")

################################################################################
## Compile and Link
################################################################################
add_library(${LIBRARY} STATIC 
  ${CSPACK_SOURCES}
  ${EPIO_SOURCES}
  ${FFREAD_SOURCES}
  ${HBOOK_SOURCES}
  ${KERNLIB_SOURCES}
  ${ZEBRA_SOURCES})
set_target_properties(${LIBRARY} PROPERTIES 
  VERSION ${NANOCERNLIB_VERSION} 
  SOVERSION ${NANOCERNLIB_SOVERSION})
set_target_properties(${LIBRARY} PROPERTIES EXPORT_NAME packlib)
target_compile_definitions(${LIBRARY} PUBLIC ${NANOCERNLIB_COMPILE_DEFINITIONS})
target_include_directories(${LIBRARY} PUBLIC
    $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/cspack>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/epio>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/ffread>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/hbook>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/zebra>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/kernlib/kernbit>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/kernlib/kernnum>
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/kernlib/kerngen>
    $<INSTALL_INTERFACE:${NANOCERNLIB_INSTALL_INCLUDE_INTERFACE}>)
## Link dependencies, traced with nm on the archives. On a static library
## PRIVATE still exports them as $<LINK_ONLY:...>, so consumers link them.
## packlib and mathlib need each other: hbook (hdbcop, hdiff, hlbino, hqmx*)
## calls mathlib (prob, freq, dgmlt1, ...), and mathlib calls kernlib (lenocc,
## abend, dinv, ...). CMake allows this cycle between static libraries and
## repeats the pair on the link line. kernlib needs nothing from mathlib, so
## the default repetition (twice) resolves every chain.
target_link_libraries(${LIBRARY} PRIVATE nanocernlib_mathlib)

################################################################################
## Include directories
################################################################################
include_directories(${PROJECT_SOURCE_DIR})
include_directories("cspack" "epio" "ffread" "hbook" "zebra")
include_directories("kernlib/kernbit")
include_directories("kernlib/kernnum")
include_directories("kernlib/kerngen")

################################################################################
## Export and Install
################################################################################
install(TARGETS ${LIBRARY}
  EXPORT "${PROJECT_NAME}-targets"
  RUNTIME DESTINATION "${INSTALL_BIN_DIR}" COMPONENT bin
  LIBRARY DESTINATION "${INSTALL_LIB_DIR}" COMPONENT lib
  ARCHIVE DESTINATION "${INSTALL_LIB_DIR}" COMPONENT lib)
## install the headers
install(DIRECTORY "cspack/cspack"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "epio/epio"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "ffread/ffread"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "hbook/hbook"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "zebra/zebra"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "kernlib/kernbit/kernbit"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "kernlib/kernnum/kernnum"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
install(DIRECTORY "kernlib/kerngen/kerngen"
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
