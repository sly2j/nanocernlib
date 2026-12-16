## v1.0.3 (2026-12-16)

- Require CMake 3.5 or newer: `cmake_minimum_required(VERSION 3.5...3.31)` in `CMakeLists.txt` replaces `VERSION 3.0`, which CMake 4 rejects (Wouter Deconinck, #9).
- Pin the C standard to gnu11 (`CMAKE_C_STANDARD 11` with extensions on) in `cmake/compiler.cmake`, so K&R-style declarations such as `int f();` build under gcc 15, whose C23 default reads them as `int f(void)` (Wouter Deconinck, #9).
- Declare the JMPLONG `area` argument in `packlib/kernlib/kerngen/ccgen/jmplong.c` as `sigjmp_buf` (with `CERNLIB_QSIGJMP`) or `jmp_buf` instead of `char *`, so `longjmp`/`siglongjmp` calls build under gcc 14 and later (Wouter Deconinck, #9).

## v1.0.2 (2026-12-15)

- Suppress the `int-conversion` error for gcc/clang C builds (`-Wno-error=int-conversion`) in `cmake/compiler.cmake` (Kolja Kauder, 55a2f9a).
- Additional compiler flags for gcc 12 in `cmake/compiler.cmake`: `-Wno-error=implicit-function-declaration -fPIC` for C, and `-fPIC -std=legacy` for gfortran > 10.0.0 (Kolja Kauder, #6).
- Add missing standard includes (`stdlib.h`, `stdio.h`, `errno.h` and others) to 34 packlib C sources; rename the calls in `unalign.c` and `accesi.c` to their `_`-suffixed names, and comment out a `malloc` prototype in `getwdi.c` (Mathieu Guigue, #5).
- README clone URL now points to GitHub.

## v1.0.0 (2020-08-28)

- First GitHub release; allow argument mismatch and invalid BOZ for gfortran > 10.0.0 (Wouter Deconinck, #1).

Note: the v1.0.0 tag carried CMake version 1.0.1, which is why this release is 1.0.2.
