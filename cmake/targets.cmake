################################################################################
## nanocernlib::<component> targets
################################################################################
## The library targets (nanocernlib_packlib, ...) carry only their link
## dependencies, so consumers of the 1.0 names get exactly what 1.0 gave them
## plus a complete link line. The nanocernlib::<component> targets add the
## include directory and the definitions the installed headers test
## (NANOCERNLIB_HEADER_DEFINITIONS; CERNLIB_TYPE for geant321). They are
## INTERFACE libraries named nanocernlib_<component>_interface in the build,
## exported as nanocernlib::<component> and aliased to that name for projects
## that use add_subdirectory.
set (NAMESPACE_TARGETS "")
foreach (COMPONENT packlib mathlib mclibs geant321)
  set (TARGET_NAME nanocernlib_${COMPONENT}_interface)
  add_library (${TARGET_NAME} INTERFACE)
  set_target_properties (${TARGET_NAME} PROPERTIES EXPORT_NAME ${COMPONENT})
  target_link_libraries (${TARGET_NAME} INTERFACE nanocernlib_${COMPONENT})
  target_compile_definitions (${TARGET_NAME} INTERFACE
    ${NANOCERNLIB_HEADER_DEFINITIONS})
  target_include_directories (${TARGET_NAME} INTERFACE
    $<INSTALL_INTERFACE:${NANOCERNLIB_INSTALL_INCLUDE_INTERFACE}>)
  install (TARGETS ${TARGET_NAME} EXPORT "${PROJECT_NAME}-namespace-targets")
  add_library (nanocernlib::${COMPONENT} ALIAS ${TARGET_NAME})
  list (APPEND NAMESPACE_TARGETS ${TARGET_NAME})
endforeach ()

## headers in the source tree, for the build tree and add_subdirectory
target_include_directories (nanocernlib_packlib_interface INTERFACE
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/cspack>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/epio>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/ffread>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/hbook>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/zebra>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/kernlib/kernbit>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/kernlib/kernnum>
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/packlib/kernlib/kerngen>)
target_include_directories (nanocernlib_mathlib_interface INTERFACE
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/mathlib/gen>)
target_include_directories (nanocernlib_mclibs_interface INTERFACE
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/mclibs/pdf>)
target_include_directories (nanocernlib_geant321_interface INTERFACE
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/geant321>)

## usage requirements of the components each one depends on (the link
## dependencies are already on the library targets)
target_link_libraries (nanocernlib_mathlib_interface INTERFACE
  nanocernlib_packlib_interface)
target_link_libraries (nanocernlib_mclibs_interface INTERFACE
  nanocernlib_mathlib_interface nanocernlib_packlib_interface)
target_link_libraries (nanocernlib_geant321_interface INTERFACE
  nanocernlib_packlib_interface)

## CERNLIB_TYPE makes the geant321 headers declare the types of their common
## block variables (for IMPLICIT NONE); the library is built without it.
target_compile_definitions (nanocernlib_geant321_interface INTERFACE
  CERNLIB_TYPE)
