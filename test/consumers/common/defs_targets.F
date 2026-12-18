      SUBROUTINE DEFSTG
C     The nanocernlib:: targets carry the CERNLIB_ definitions the
C     headers test, and not Linux or f2cFortran.
#if !defined(CERNLIB_UNIX) || !defined(CERNLIB_GFORTRAN)
#error "nanocernlib:: target did not pass the CERNLIB_ definitions"
#endif
#if defined(Linux) || defined(f2cFortran)
#error "nanocernlib:: target passed Linux or f2cFortran"
#endif
      END
