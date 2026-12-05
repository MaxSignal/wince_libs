=====================================
Windows CE libraries for arm-mingw32ce
=====================================

Static libraries for Windows CE (ARM), built with the CeGCC toolchain
from cegcc-build and installed into the toolchain itself
(``<toolchain>/arm-mingw32ce``).

Building
========

Put the toolchain in ``PATH`` and run ``build.sh`` from an empty build
directory::

  export PATH=/opt/cegcc/bin:$PATH
  mkdir build && cd build
  /path/to/build.sh -j4

To build only some components::

  /path/to/build.sh --components=sdl2,liblcf

Host requirements: bash, make, cmake, pkg-config, git, curl or wget,
unzip, patch, autoconf and a native C/C++ compiler for the ICU tools and
the host Ruby that the Ruby cross build needs.

Libraries
=========

==============  ========  =========================================
Library         Version   Patch
==============  ========  =========================================
wincehelper     27f4cba   wincehelper-wince.patch
zlib            1.3.1     zlib-1.3.1-wince.patch
libpng          1.6.50
expat           2.7.3     expat-2.7.3-wince.patch
fmt             10.2.1    fmt-10.2.1-wince.patch
pixman          0.42.2
freetype        2.13.3    freetype-2.13.3-wince.patch
libogg          1.3.6
libvorbis       1.3.7
libsamplerate   0.2.2
speexdsp        1.2.1
opus            1.5.2
opusfile        0.12
mpg123          1.32.10   mpg123-1.32.10-wince.patch
ICU             60.3      icu4c-60.3-wince.patch
ICU data        60        
inih            r58
lhasa           0.5.0
libxmp          4.7.4     libxmp-4.7.4-wince.patch
nlohmann_json   3.12.0    nlohmann_json-3.12.0-wince.patch
FluidSynth      2.6.3     fluidsynth-2.6.3-wince.patch
SDL2            2.32.10   SDL2-2.32.10-wince.patch
liblcf          0.8.1
PhysFS          3.2.0     physfs-3.2.0-wince.patch
libiconv        1.18
uchardet        0.0.8     uchardet-0.0.8-wince.patch
SDL2_image      2.8.8
SDL2_ttf        2.24.0
SDL2_sound      2.0.4
libtheora       1.2.0
theoraplay      ec1aad1
Ruby            3.1.3     ruby-3.1.3-mkxp-z.patch,
                          ruby-3.1.3-wince.patch
==============  ========  =========================================

Using the libraries
===================

Use pkg-config with only the toolchain's ``.pc`` files, and always with
``--static``; otherwise the private dependencies of the static libraries
(``-lmmtimer``, ``-lole32``, ``-lwincehelper``, ...) are left out and the
link fails::

  export PKG_CONFIG_LIBDIR=/opt/cegcc/arm-mingw32ce/lib/pkgconfig
  export PKG_CONFIG_PATH=
  export PKG_CONFIG="pkg-config --static"

The CMake toolchain file sets the same (``PKG_CONFIG_ARGN=--static``), so
CMake projects only need::

  cmake -DCMAKE_TOOLCHAIN_FILE=/opt/cegcc/share/cmake/arm-mingw32ce.cmake ..

