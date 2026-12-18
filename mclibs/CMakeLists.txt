################################################################################
## CMAKE Settings
################################################################################
set (LIBRARY "nanocernlib_mclibs")
set (TARGETS ${TARGETS} ${LIBRARY} PARENT_SCOPE)

################################################################################
## Sources and install headers
################################################################################
file (GLOB SOURCES "pdf/????/*.F")

################################################################################
## Include directories
################################################################################
include_directories("pdf")

################################################################################
## Compile and Link
################################################################################
add_library(${LIBRARY} STATIC ${SOURCES})
set_target_properties(${LIBRARY} PROPERTIES 
  VERSION ${NANOCERNLIB_VERSION} 
  SOVERSION ${NANOCERNLIB_SOVERSION})
target_compile_definitions(${LIBRARY} PRIVATE ${NANOCERNLIB_COMPILE_DEFINITIONS})
## link dependencies; see packlib/CMakeLists.txt
target_link_libraries(${LIBRARY} PRIVATE nanocernlib_mathlib nanocernlib_packlib)

################################################################################
## Export and Install
################################################################################
install(TARGETS ${LIBRARY}
  EXPORT "${PROJECT_NAME}-targets"
  RUNTIME DESTINATION "${INSTALL_BIN_DIR}" COMPONENT bin
  LIBRARY DESTINATION "${INSTALL_LIB_DIR}" COMPONENT lib
  ARCHIVE DESTINATION "${INSTALL_LIB_DIR}" COMPONENT lib)
## install the headers
install(DIRECTORY "pdf/pdf" 
  DESTINATION "${INSTALL_INCLUDE_DIR}" COMPONENT dev)
