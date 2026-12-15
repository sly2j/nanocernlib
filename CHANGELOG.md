## v1.0.2 (2026-12-15)

- Suppress the `int-conversion` error for gcc/clang C builds (`-Wno-error=int-conversion`) in `cmake/compiler.cmake` (Kolja Kauder, 55a2f9a).
- Additional compiler flags for gcc 12 in `cmake/compiler.cmake`: `-Wno-error=implicit-function-declaration -fPIC` for C, and `-fPIC -std=legacy` for gfortran > 10.0.0 (Kolja Kauder, #6).
- Add missing standard includes (`stdlib.h`, `stdio.h`, `errno.h` and others) to 34 packlib C sources; rename the calls in `unalign.c` and `accesi.c` to their `_`-suffixed names, and comment out a `malloc` prototype in `getwdi.c` (Mathieu Guigue, #5).
- README clone URL now points to GitHub.

## v1.0.0 (2020-08-28)

- First GitHub release; allow argument mismatch and invalid BOZ for gfortran > 10.0.0 (Wouter Deconinck, #1).

Note: the v1.0.0 tag carried CMake version 1.0.1, which is why this release is 1.0.2.
