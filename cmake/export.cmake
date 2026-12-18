################################################################################
## Prepare the project to be EXPORTed, generate cmake configuration files
################################################################################

## utility string of project name in all caps
string(TOUPPER ${PROJECT_NAME} PROJECT_NAME_CAPS)

## compile definitions as -D flags, for NANOCERNLIB_DEFINITIONS
set(CONF_DEFINITIONS "")
foreach(define ${NANOCERNLIB_LEGACY_DEFINITIONS})
  list(APPEND CONF_DEFINITIONS "-D${define}")
endforeach ()

## Add all targets to the build-tree export set. The build tree is not
## registered in the user's CMake package registry; point nanocernlib_DIR at the
## build directory to use it.
export(TARGETS ${TARGETS}
  FILE "${PROJECT_BINARY_DIR}/${PROJECT_NAME}-targets.cmake")
export(TARGETS ${NAMESPACE_TARGETS}
  NAMESPACE nanocernlib::
  FILE "${PROJECT_BINARY_DIR}/${PROJECT_NAME}-namespace-targets.cmake")

## Create the Project-config.cmake and Project-config-version.cmake files
file(RELATIVE_PATH REL_INCLUDE_DIR "${INSTALL_CMAKE_DIR}"
  "${INSTALL_INCLUDE_DIR}")
## ... project-config.cmake for the build-tree
set(CONF_INCLUDE_DIRS "${PROJECT_SOURCE_DIR}")
configure_file("cmake/${PROJECT_NAME}-config.cmake.in"
  "${PROJECT_BINARY_DIR}/${PROJECT_NAME}-config.cmake" @ONLY)
## ... project-config.cmake for the install-tree
set(CONF_INCLUDE_DIRS
  "\${${PROJECT_NAME_CAPS}_CMAKE_DIR}/${REL_INCLUDE_DIR}")
configure_file("cmake/${PROJECT_NAME}-config.cmake.in"
  "${PROJECT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/${PROJECT_NAME}-config.cmake"
  @ONLY)
## ... project-config-version.cmake for both: any 1.x satisfies a request for
## 1.y with x >= y
include(CMakePackageConfigHelpers)
write_basic_package_version_file(
  "${PROJECT_BINARY_DIR}/${PROJECT_NAME}-config-version.cmake"
  VERSION ${NANOCERNLIB_VERSION}
  COMPATIBILITY SameMajorVersion)

################################################################################
## INSTALL the configuration files
################################################################################
## Install the project-config.cmake and project-config-version.cmake files
install (FILES
  "${PROJECT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/${PROJECT_NAME}-config.cmake"
  "${PROJECT_BINARY_DIR}/${PROJECT_NAME}-config-version.cmake"
  DESTINATION ${INSTALL_CMAKE_DIR} COMPONENT dev)

## Install the export set to be used with the install-tree
install(EXPORT "${PROJECT_NAME}-targets"
  DESTINATION ${INSTALL_CMAKE_DIR} COMPONENT dev)
install(EXPORT "${PROJECT_NAME}-namespace-targets"
  NAMESPACE nanocernlib::
  DESTINATION ${INSTALL_CMAKE_DIR} COMPONENT dev)
