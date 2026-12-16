      PROGRAM LGTEST
#include "geant321/gcbank.inc"
#include "geant321/gcflag.inc"
      COMMON/PAWC/H(20000)
      DOUBLE PRECISION DGAUSS,FSQ,R
      EXTERNAL FSQ
      CALL HLIMIT(20000)
      CALL HBOOK1(1,'test',10,0.,10.,0.)
      CALL HF1(1,3.,1.)
      S=HSUM(1)
      R=DGAUSS(FSQ,0.D0,1.D0,1.D-8)
      CALL GZEBRA(100000)
      CALL GINIT
      PRINT *,'HSUM =',S,' DGAUSS =',R
      IF (ABS(S-1.).GT.1.E-5) CALL EXIT(1)
      IF (ABS(R-1.D0/3.D0).GT.1.D-6) CALL EXIT(1)
      END

      DOUBLE PRECISION FUNCTION FSQ(X)
      DOUBLE PRECISION X
      FSQ=X*X
      END
