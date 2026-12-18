# nanocernlib

nanocernlib is a dependency-free, CMake-native subset of CERNLIB 2006. It builds
static, position-independent libraries and needs only CMake, a C compiler and
gfortran.

## What is included

- `packlib`: kernlib (kerngen, kernnum, kernbit), zebra, hbook, ffread, epio, cspack
- `mathlib`: the `gen` part only
- `mclibs`: PDFLIB only
- `geant321`: GEANT 3.21 without the FLUKA routines; hadronic physics via GHEISHA.
  The FLUKA include files shipped up to v1.0.3 were removed in v1.1.0.
- `cfortran.h`

Installed files:

- `lib/libnanocernlib_{packlib,mathlib,mclibs,geant321}.a`
- headers under `include/nanocernlib/`
- the CMake package in `lib/cmake/nanocernlib`

The library names differ from those of a traditional CERNLIB, so the two install
side by side. A drop-in mode with traditional library names is not provided.

## Out of scope

PAW/pawlib, graflib/HIGZ, X11/Motif, kuip-based tools, the FLUKA routines, and
the other parts of mathlib and mclibs.

## Build

Requirements: CMake >= 3.5, a C compiler, gfortran. The commands below need
CMake >= 3.15; with older CMake, run `make` and `make install` in the build
directory instead.

```bash
git clone https://github.com/sly2j/nanocernlib
cmake -S nanocernlib -B nanocernlib/build -DCMAKE_INSTALL_PREFIX=/path/to/prefix
cmake --build nanocernlib/build -j4
cmake --install nanocernlib/build
```

## Use

```cmake
project(myapp LANGUAGES C Fortran)
find_package(nanocernlib 1.1 REQUIRED)
add_executable(myapp main.F)
target_link_libraries(myapp PRIVATE nanocernlib::geant321)
```

Point CMake at the install with `-DCMAKE_PREFIX_PATH=/path/to/prefix`.

The targets are `nanocernlib::packlib`, `nanocernlib::mathlib`,
`nanocernlib::mclibs` and `nanocernlib::geant321`. Each target carries its link
dependencies, the include directory and the `CERNLIB_*` definitions the headers
test (plus `CERNLIB_TYPE` for geant321). On static builds the link order does
not matter: mathlib and packlib need each other, and CMake repeats them as
needed. Link only the components you need.

The targets do not define `Linux` or a cfortran.h compiler macro. C and C++
users of `cfortran.h` add one themselves (the libraries are built with
`-Df2cFortran`).

The consumer project must enable Fortran, because the libraries need the
Fortran runtime.

The 1.0 interface keeps working and compiles exactly as before: the target
names `nanocernlib_packlib` and so on, and the variables below. Linking these
now gives a complete link line and adds nothing else to your compile lines;
apply the include directory and definitions yourself, as with 1.0.

- `NANOCERNLIB_LIBRARIES`: all four libraries; a complete link line on its own
- `NANOCERNLIB_INCLUDE_DIR` and `NANOCERNLIB_INCLUDE_DIRS`
- `NANOCERNLIB_DEFINITIONS`: unchanged from 1.0 (the `CERNLIB_*` platform
  macros, `Linux` and `CERNLIB_TYPE`)
- `NANOCERNLIB_<comp>_LIBRARY` for each component

### Clash with LHAPDF

`libnanocernlib_mclibs.a` and LHAPDF both define `pdfset_`, `pdfsta_`,
`structm_` and `structp_`. Whichever comes first on the link line wins. If you
use LHAPDF's PDFLIB interface, do not link `nanocernlib::mclibs`, and avoid
`NANOCERNLIB_LIBRARIES`, which includes it. Link packlib, mathlib and geant321
explicitly.

## Testing

`test/` holds small consumer projects (HBOOK, mathlib, GEANT, PDFLIB, an
old-style variable consumer, a versioned `find_package`, and a consumer that
builds nanocernlib with `add_subdirectory`). They link, run short checks, and
check which definitions reach the consumer's compile line:

```bash
cmake -S test -B build-test -DCMAKE_PREFIX_PATH=/path/to/prefix
ctest --test-dir build-test --output-on-failure
```

A GitHub Actions workflow runs them on Ubuntu with the distribution gcc, and
with a newer gcc/gfortran and CMake 4. There is no physics validation beyond
these smoke checks.

## When to prefer CERN's CERNLIB

CERN maintains a revived CERNLIB at <https://cernlib.web.cern.ch/>. Use it if
you need PAW, graphics, the full mathlib or mclibs, traditional library names,
or the `cernlib` script for Makefile builds, or if you want an actively
maintained distribution. It is packaged in Spack, AUR and Fedora COPR.

## Licence

GNU General Public License, version 2 or (at your option) any later version
(`GPL-2.0-or-later`), following CERN's licence statement for CERNLIB. See
[LICENSE.md](LICENSE.md), which also covers `cfortran.h` and the FLUKA
exclusion.
