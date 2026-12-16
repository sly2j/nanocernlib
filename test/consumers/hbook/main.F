      PROGRAM HBTEST
      COMMON/PAWC/H(20000)
      CALL HLIMIT(20000)
      CALL HBOOK1(1,'test',10,0.,10.,0.)
      DO 10 I=1,5
         CALL HF1(1,REAL(I),1.)
   10 CONTINUE
      S=HSUM(1)
      PRINT *,'HSUM =',S
      IF (ABS(S-5.).GT.1.E-5) CALL EXIT(1)
      END
