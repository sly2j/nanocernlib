# Installed geant321 headers: the 174 of CERNLIB 2006, none of the 51 FLUKA
# include files removed in v1.1.0. Run with -DPREFIX=<install prefix>.
set(dir "${PREFIX}/include/nanocernlib/geant321")
file(GLOB incs "${dir}/*.inc")
list(LENGTH incs n)
if(NOT n EQUAL 174)
  message(FATAL_ERROR "expected 174 geant321 .inc files in ${dir}, found ${n}")
endif()
foreach(f aadat auxpar balanc bamjcm cmsres comcon corinc dblprc decayc decayc2
    depnuc dimpar eva0 eva1 fheavy finlsp finlsp2 finlsp3 finpar finpar2 finuc
    finuc2 finuct hadflg hadpar higfis inpdat inpdat2 inpflg iounit isotop labcos
    mapa metlsp nucdat nucgeo nuclev nucpar paprop parevt parnuc part part2 part3
    reac redver resnuc split xsepar qquark nucstf)
  if(EXISTS "${dir}/${f}.inc")
    message(FATAL_ERROR "FLUKA include file ${f}.inc is installed")
  endif()
endforeach()
