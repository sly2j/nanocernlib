################################################################################
## global cernlib defines
################################################################################
## NANOCERNLIB_COMPILE_DEFINITIONS collects the definitions the libraries are
## built with. Each library target declares them PUBLIC, so they are exported
## with the targets and reach consumers that compile against the headers.
set (NANOCERNLIB_COMPILE_DEFINITIONS "")
if (${UNIX})
  list (APPEND NANOCERNLIB_COMPILE_DEFINITIONS
    CERNLIB_LINUX CERNLIB_UNIX CERNLIB_LNX CERNLIB_QMGLIBC Linux)
else ()
  message( FATAL_ERROR "Unable to build on non-Unix system, aborting..." )
endif ()

## OSX specific
if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
  list (APPEND NANOCERNLIB_COMPILE_DEFINITIONS CERNLIB_MACOSX)
endif ()

## Build position-independent code (-fPIC) for C and Fortran with every
## compiler version, so the static libraries can be linked into shared objects.
set (CMAKE_POSITION_INDEPENDENT_CODE ON)

################################################################################
## C Compiler Settings 
################################################################################
enable_language (C)

## The packlib C sources use K&R-style declarations such as `int f();` for
## functions that take arguments. C23 (the default since gcc 15) reads these
## as `int f(void)`, so pin the C standard to C11 with GNU extensions.
set (CMAKE_C_STANDARD 11)
set (CMAKE_C_STANDARD_REQUIRED ON)
set (CMAKE_C_EXTENSIONS ON)

## set special compiler flags
get_filename_component(C_COMPILER_NAME ${CMAKE_C_COMPILER} NAME)
## gcc and clang
if (C_COMPILER_NAME MATCHES "cc.*" OR 
    C_COMPILER_NAME MATCHES "gcc.*" OR 
    C_COMPILER_NAME MATCHES "clang.*")
  set (CC_EXTRA_FLAGS "-funroll-loops -fomit-frame-pointer -ftree-vectorize")
  set (CC_EXTRA_FLAGS " ${CC_EXTRA_FLAGS} -Wno-error=implicit-function-declaration")
  set (CC_EXTRA_FLAGS " ${CC_EXTRA_FLAGS} -Wno-error=int-conversion")
  set (CMAKE_C_FLAGS "${CMAKE_C_FLAGS} ${CC_EXTRA_FLAGS}")
  set (CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE} ${CC_EXTRA_FLAGS}")
  set (CMAKE_C_FLAGS_DEBUG   "${CMAKE_C_FLAGS_DEBUG} ${CC_EXTRA_FLAGS}")
  set (CMAKE_C_FLAGS_RELWITHDEBINFO "${CMAKE_C_FLAGS_RELWITHDEBINFO} ${CC_EXTRA_FLAGS}")
## add additional compilers here
## other compilers use the defaults:
else ()
  message ("CMAKE_C_COMPILER full path: " ${CMAKE_C_COMPILER})
  message ("C compiler: " ${C_COMPILER_NAME})
  message ("No optimized C compiler flags are known, using the defaults...")
  message ("Add the correct rules to cmake/compiler.cmake if other behavior is"
           "required.")
endif ()

################################################################################
## Fortran Compiler Settings 
################################################################################
enable_language (Fortran)

## set special compiler flags
get_filename_component (Fortran_COMPILER_NAME ${CMAKE_Fortran_COMPILER} NAME)
## gfortran
if (Fortran_COMPILER_NAME MATCHES "gfortran.*")

  list (APPEND NANOCERNLIB_COMPILE_DEFINITIONS CERNLIB_GFORTRAN f2cFortran)
  set (gfortran_EXTRA_FLAGS "-funroll-loops -fomit-frame-pointer -ftree-vectorize -fno-automatic -fno-second-underscore")
  if (${CMAKE_Fortran_COMPILER_VERSION} VERSION_GREATER 10.0.0)
    set (gfortran_EXTRA_FLAGS "${gfortran_EXTRA_FLAGS} -fallow-argument-mismatch -fallow-invalid-boz")
    set (gfortran_EXTRA_FLAGS "${gfortran_EXTRA_FLAGS} -std=legacy")
  endif()
  set (CMAKE_Fortran_FLAGS "${CMAKE_Fortran_FLAGS} ${gfortran_EXTRA_FLAGS}")
  set (CMAKE_Fortran_FLAGS_RELEASE "${CMAKE_Fortran_FLAGS_RELEASE} ${gfortran_EXTRA_FLAGS}")
  set (CMAKE_Fortran_FLAGS_DEBUG   "${CMAKE_Fortran_FLAGS_DEBUG} ${gfortran_EXTRA_FLAGS}")
  set (CMAKE_Fortran_FLAGS_RELWITHDEBINFO "${CMAKE_Fortran_FLAGS_RELWITHDEBINFO} ${gfortran_EXTRA_FLAGS}")

## g77
elseif (Fortran_COMPILER_NAME MATCHES "g77.*")

  list (APPEND NANOCERNLIB_COMPILE_DEFINITIONS f2cFortran)
  set (g77_EXTRA_FLAGS "-fugly-complex -fno-automatic -fno-second-underscore")
  set (CMAKE_Fortran_FLAGS "${CMAKE_Fortran_FLAGS} ${g77_EXTRA_FLAGS}")
  set (CMAKE_Fortran_FLAGS_RELEASE "${CMAKE_Fortran_FLAGS_RELEASE} ${g77_EXTRA_FLAGS}")
  set (CMAKE_Fortran_FLAGS_DEBUG   "${CMAKE_Fortran_FLAGS_DEBUG} ${g77_EXTRA_FLAGS}")
  set (CMAKE_Fortran_FLAGS_RELWITHDEBINFO "${CMAKE_Fortran_FLAGS_RELWITHDEBINFO} ${g77_EXTRA_FLAGS}")

## add additional compilers here
## other compilers use the defaults:
else ()
  message ("CMAKE_Fortran_COMPILER full path: " ${CMAKE_Fortran_COMPILER})
  message ("Fortran compiler: " ${Fortran_COMPILER_NAME})
  message ("No optimized Fortran compiler flags are known, using the defaults...")
  message ("Add the correct rules to cmake/compiler.cmake if other behavior is"
           "required.")
endif ()
