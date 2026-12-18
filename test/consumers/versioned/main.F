      PROGRAM VRTEST
      COMMON/PAWC/H(20000)
      CALL HLIMIT(20000)
      CALL HBOOK1(1,'test',10,0.,10.,0.)
      PRINT *,'versioned consumer ok'
      END
