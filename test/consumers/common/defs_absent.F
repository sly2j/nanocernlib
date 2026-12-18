      SUBROUTINE DEFSAB
C     Consumers of the 1.0 interface (nanocernlib_* targets,
C     NANOCERNLIB_LIBRARIES) get no definitions from nanocernlib.
#if defined(CERNLIB_LINUX) || defined(CERNLIB_UNIX) || defined(CERNLIB_LNX)
#error "CERNLIB_ platform definition reached a 1.0-interface consumer"
#endif
#if defined(CERNLIB_QMGLIBC) || defined(CERNLIB_MACOSX)
#error "CERNLIB_ platform definition reached a 1.0-interface consumer"
#endif
#if defined(CERNLIB_GFORTRAN) || defined(CERNLIB_TYPE)
#error "CERNLIB_ definition reached a 1.0-interface consumer"
#endif
#if defined(Linux) || defined(f2cFortran)
#error "Linux or f2cFortran reached a 1.0-interface consumer"
#endif
      END
