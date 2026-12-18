      PROGRAM GTTEST
      IMPLICIT NONE
C     the include checks that include dirs and definitions propagate
#include "geant321/gcbank.inc"
#include "geant321/gcflag.inc"
      CALL GZEBRA(100000)
      IDEBUG=7
      CALL GINIT
      PRINT *,'IDEBUG =',IDEBUG
      IF (IDEBUG.NE.0) CALL EXIT(1)
      END
