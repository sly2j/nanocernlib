################################################################################
## CMAKE Settings
################################################################################
set (LIBRARY "nanocernlib_mathlib")
set (TARGETS ${TARGETS} ${LIBRARY} PARENT_SCOPE)

################################################################################
## Sources and install headers
################################################################################
file (GLOB SOURCES "gen/?/*.F")

################################################################################
## Include directories
################################################################################
include_directories("gen")

################################################################################
## Compile and Link
################################################################################
add_library(${LIBRARY} STATIC ${SOURCES})
set_target_properties(${LIBRARY} PROPERTIES 
  VERSION ${NANOCERNLIB_VERSION} 
  SOVERSION ${NANOCERNLIB_SOVERSION})
set_target_properties(${LIBRARY} PROPERTIES EXPORT_NAME mathlib)
target_compile_definitions(${LIBRARY} PUBLIC ${NANOCERNLIB_COMPILE_DEFINITIONS})
target_include_directories(${LIBRARY} PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/gen>
    $<INSTALL_INTERFACE:${NANOCERNLIB_INSTALL_INCLUDE_INTERFACE}>)
## mathlib needs kernlib routines from packlib; see packlib/CMakeLists.txt for
## the packlib <-> mathlib cycle.
target_link_libraries(${LIBRARY} PRIVATE nanocernlib_packlib)

################################################################################
## Export and Install
################################################################################
install(TARGETS ${LIBRARY}
  EXPORT "${PROJECT_NAME}-targets"
  RUNTIME DESTINATION "${INSTALL_BIN_DIR}" COMPONENT bin
  LIBRARY DESTINATION "${INSTALL_LIB_DIR}" COMPONENT lib
  ARCHIVE DESTINATION "${INSTALL_LIB_DIR}" COMPONENT lib)
## install the headers
install(DIRECTORY "gen/gen" 
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
