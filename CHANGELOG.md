## v1.1.0 (2026-12-18)

- The library targets declare their link dependencies (geant321 needs packlib, mclibs needs mathlib and packlib, and packlib and mathlib need each other), so `NANOCERNLIB_LIBRARIES` and the `nanocernlib_packlib`, ... targets give a complete static link line in any order (PDFLIB consumers no longer fail with `undefined reference to lenocc_`). They add nothing else to a consumer's compile lines, as in 1.0. Kolja Kauder reported the link-order failure and proposed the original fix (#7).
- New imported targets `nanocernlib::packlib`, `nanocernlib::mathlib`, `nanocernlib::mclibs` and `nanocernlib::geant321` (also for `add_subdirectory` builds). Each carries the link dependencies, the include directory and the `CERNLIB_*` definitions the headers test (`CERNLIB_TYPE` too for geant321), but not `Linux` or `f2cFortran`.
- Versioned `find_package(nanocernlib 1.0)` works: the version file is generated with `write_basic_package_version_file` (same major version) instead of a template that referenced an undefined variable.
- `NANOCERNLIB_packlib_LIBRARY` is the target name, and `NANOCERNLIB_packlib_INCLUDE_DIR` and `NANOCERNLIB_kernlib_INCLUDE_DIR` point at the installed include directory; `NANOCERNLIB_INCLUDE_DIRS` is set as well.
- The build no longer registers its build tree in the user's CMake package registry (`export(PACKAGE)` removed).
- Position-independent code for C and Fortran with every compiler version (`CMAKE_POSITION_INDEPENDENT_CODE`), instead of `-fPIC` for gfortran > 10 only. The libraries stay static.
- Consumer tests in `test/` (HBOOK, mathlib, GEANT, PDFLIB, old-style variables, versioned `find_package`, `add_subdirectory`), which also check which definitions reach each consumer, and a GitHub Actions workflow that builds, installs and runs them.
- Add `LICENSE.md`: nanocernlib is distributed under GPL-2.0-or-later, with CERN's licence statement for CERNLIB quoted verbatim, a notice for `cfortran.h` and the full GPL version 2 text; it is installed to `share/doc/nanocernlib` (#3).
- Remove the 51 FLUKA include files from `geant321/geant321/`, which CERN's GPL grant excludes (#3). Nothing in nanocernlib includes them; CERNLIB 2006, Debian, Fedora and CERN's current release tarballs omit them. A consumer that includes one of them by name must supply it itself. A new `headers` test checks that an install has the 174 remaining geant321 include files and none of the 51.
- README rewritten: scope, components, usage, the LHAPDF symbol clash, testing, and when to prefer CERN's revived CERNLIB (#4).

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
