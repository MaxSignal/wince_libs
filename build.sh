#! /usr/bin/env bash

set -e

BASE_DIRECTORY=`dirname $0`
BASE_DIRECTORY=`(cd ${BASE_DIRECTORY}; pwd)`
ME=`basename $0`

export BUILD_DIR=`pwd`

TARGET=arm-mingw32ce

# Upstream sources.  Release tarballs are downloaded to dl/ and verified
# with SHA256; git sources are checked out at the given tag/commit.
WINCEHELPER_GIT=https://github.com/MaxSignal/wincehelper
WINCEHELPER_COMMIT=27f4cbacc02bf227c6bb321211a7be8dd2f9152a

ZLIB_VERSION=1.3.1
ZLIB_URL=https://github.com/madler/zlib/releases/download/v${ZLIB_VERSION}/zlib-${ZLIB_VERSION}.tar.gz
ZLIB_SHA256=9a93b2b7dfdac77ceba5a558a580e74667dd6fede4585b91eefb60f03b72df23

LIBPNG_VERSION=1.6.50
LIBPNG_URL=https://download.sourceforge.net/libpng/libpng-${LIBPNG_VERSION}.tar.xz
LIBPNG_SHA256=4df396518620a7aa3651443e87d1b2862e4e88cad135a8b93423e01706232307

EXPAT_VERSION=2.7.3
EXPAT_URL=https://github.com/libexpat/libexpat/releases/download/R_2_7_3/expat-${EXPAT_VERSION}.tar.xz
EXPAT_SHA256=71df8f40706a7bb0a80a5367079ea75d91da4f8c65c58ec59bcdfbf7decdab9f

FMT_VERSION=10.2.1
FMT_URL=https://github.com/fmtlib/fmt/releases/download/${FMT_VERSION}/fmt-${FMT_VERSION}.zip
FMT_SHA256=312151a2d13c8327f5c9c586ac6cf7cddc1658e8f53edae0ec56509c8fa516c9

PIXMAN_VERSION=0.42.2
PIXMAN_URL=https://cairographics.org/releases/pixman-${PIXMAN_VERSION}.tar.gz
PIXMAN_SHA256=ea1480efada2fd948bc75366f7c349e1c96d3297d09a3fe62626e38e234a625e

FREETYPE_VERSION=2.13.3
FREETYPE_URL=https://ftp2.osuosl.org/pub/blfs/conglomeration/freetype/freetype-${FREETYPE_VERSION}.tar.xz
FREETYPE_SHA256=0550350666d427c74daeb85d5ac7bb353acba5f76956395995311a9c6f063289

LIBOGG_VERSION=1.3.6
LIBOGG_URL=https://github.com/xiph/ogg/releases/download/v${LIBOGG_VERSION}/libogg-${LIBOGG_VERSION}.tar.xz
LIBOGG_SHA256=5c8253428e181840cd20d41f3ca16557a9cc04bad4a3d04cce84808677fa1061

LIBVORBIS_VERSION=1.3.7
LIBVORBIS_URL=https://github.com/xiph/vorbis/releases/download/v${LIBVORBIS_VERSION}/libvorbis-${LIBVORBIS_VERSION}.tar.xz
LIBVORBIS_SHA256=b33cc4934322bcbf6efcbacf49e3ca01aadbea4114ec9589d1b1e9d20f72954b

LIBSAMPLERATE_VERSION=0.2.2
LIBSAMPLERATE_URL=https://github.com/libsndfile/libsamplerate/releases/download/${LIBSAMPLERATE_VERSION}/libsamplerate-${LIBSAMPLERATE_VERSION}.tar.xz
LIBSAMPLERATE_SHA256=3258da280511d24b49d6b08615bbe824d0cacc9842b0e4caf11c52cf2b043893

SPEEXDSP_VERSION=1.2.1
SPEEXDSP_URL=https://downloads.xiph.org/releases/speex/speexdsp-${SPEEXDSP_VERSION}.tar.gz
SPEEXDSP_SHA256=8c777343e4a6399569c72abc38a95b24db56882c83dbdb6c6424a5f4aeb54d3d

OPUS_VERSION=1.5.2
OPUS_URL=https://github.com/xiph/opus/releases/download/v${OPUS_VERSION}/opus-${OPUS_VERSION}.tar.gz
OPUS_SHA256=65c1d2f78b9f2fb20082c38cbe47c951ad5839345876e46941612ee87f9a7ce1

OPUSFILE_VERSION=0.12
OPUSFILE_URL=https://github.com/xiph/opusfile/releases/download/v${OPUSFILE_VERSION}/opusfile-${OPUSFILE_VERSION}.tar.gz
OPUSFILE_SHA256=118d8601c12dd6a44f52423e68ca9083cc9f2bfe72da7a8c1acb22a80ae3550b

MPG123_VERSION=1.32.10
MPG123_URL=https://www.mpg123.de/download/mpg123-${MPG123_VERSION}.tar.bz2
MPG123_SHA256=87b2c17fe0c979d3ef38eeceff6362b35b28ac8589fbf1854b5be75c9ab6557c

ICU_VERSION=60.3
ICU_URL=https://github.com/unicode-org/icu/releases/download/release-60-3/icu4c-60_3-src.tgz
ICU_SHA256=476287b17db6e0b7da230dce4b58e8e5669b1510847f82cab3647920f1374390
ICUDATA_URL=https://easyrpg.org/downloads/icudata/icudata60.tar.gz
ICUDATA_SHA256=fbb6c928499dd5033ae8495b177f3d00b923ca60aee844a65a1179a984595aae

INIH_GIT=https://github.com/benhoyt/inih
INIH_TAG=r58
INIH_COMMIT=5cc5e2c24642513aaa5b19126aad42d0e4e0923e

LHASA_VERSION=0.5.0
LHASA_URL=https://github.com/fragglet/lhasa/releases/download/v${LHASA_VERSION}/lhasa-${LHASA_VERSION}.tar.gz
LHASA_SHA256=bf8785c70609d21eb62b7dae7894f138888f889d3ce97868d502f6e13a792b1c

LIBXMP_VERSION=4.7.4
LIBXMP_URL=https://github.com/libxmp/libxmp/releases/download/libxmp-${LIBXMP_VERSION}/libxmp-${LIBXMP_VERSION}.tar.gz
LIBXMP_SHA256=a25583aa3b031c78ba0b4e83387fa596fb05742622e60f60d1540ee2af79b8d9

NLOHMANN_JSON_VERSION=3.12.0
NLOHMANN_JSON_URL=https://github.com/nlohmann/json/releases/download/v${NLOHMANN_JSON_VERSION}/json.tar.xz
NLOHMANN_JSON_SHA256=42f6e95cad6ec532fd372391373363b62a14af6d771056dbfc86160e6dfff7aa

# The release tarballs lack the gcem submodule; use git
FLUIDSYNTH_GIT=https://github.com/FluidSynth/fluidsynth
FLUIDSYNTH_TAG=v2.6.3
FLUIDSYNTH_COMMIT=cd8b576ae6d33b805378356e5b33ec9f9c5b2e1b

SDL2_VERSION=2.32.10
SDL2_URL=https://github.com/libsdl-org/SDL/releases/download/release-${SDL2_VERSION}/SDL2-${SDL2_VERSION}.tar.gz
SDL2_SHA256=5f5993c530f084535c65a6879e9b26ad441169b3e25d789d83287040a9ca5165

LIBLCF_GIT=https://github.com/EasyRPG/liblcf
LIBLCF_TAG=0.8.1
LIBLCF_COMMIT=92c4450a1bc1acb58bd02bbb99b57e5036919cdf

# for mkxp-z
PHYSFS_GIT=https://github.com/icculus/physfs
PHYSFS_TAG=release-3.2.0
PHYSFS_COMMIT=eb3383b532c5f74bfeb42ec306ba2cf80eed988c

LIBICONV_VERSION=1.18
LIBICONV_URL=https://ftp.gnu.org/gnu/libiconv/libiconv-${LIBICONV_VERSION}.tar.gz
LIBICONV_SHA256=3b08f5f4f9b4eb82f151a7040bfd6fe6c6fb922efe4b1659c66ea933276965e8

UCHARDET_VERSION=0.0.8
UCHARDET_URL=https://www.freedesktop.org/software/uchardet/releases/uchardet-${UCHARDET_VERSION}.tar.xz
UCHARDET_SHA256=e97a60cfc00a1c147a674b097bb1422abd9fa78a2d9ce3f3fdcc2e78a34ac5f0

SDL2_IMAGE_VERSION=2.8.8
SDL2_IMAGE_URL=https://github.com/libsdl-org/SDL_image/releases/download/release-${SDL2_IMAGE_VERSION}/SDL2_image-${SDL2_IMAGE_VERSION}.tar.gz
SDL2_IMAGE_SHA256=2213b56fdaff2220d0e38c8e420cbe1a83c87374190cba8c70af2156097ce30a

SDL2_TTF_VERSION=2.24.0
SDL2_TTF_URL=https://github.com/libsdl-org/SDL_ttf/releases/download/release-${SDL2_TTF_VERSION}/SDL2_ttf-${SDL2_TTF_VERSION}.tar.gz
SDL2_TTF_SHA256=0b2bf1e7b6568adbdbc9bb924643f79d9dedafe061fa1ed687d1d9ac4e453bfd

SDL2_SOUND_VERSION=2.0.4
SDL2_SOUND_URL=https://github.com/icculus/SDL_sound/releases/download/v${SDL2_SOUND_VERSION}/SDL2_sound-${SDL2_SOUND_VERSION}.tar.gz
SDL2_SOUND_SHA256=f73f6720dba2e677c0bf70d0c76ca3c96d865d04025e49a8b161711685961931

LIBTHEORA_VERSION=1.2.0
LIBTHEORA_URL=https://downloads.xiph.org/releases/theora/libtheora-${LIBTHEORA_VERSION}.tar.gz
LIBTHEORA_SHA256=279327339903b544c28a92aeada7d0dcfd0397b59c2f368cc698ac56f515906e

THEORAPLAY_GIT=https://github.com/icculus/theoraplay
THEORAPLAY_COMMIT=ec1aad1ee43592f216946cdc03b1ee4c4e1e2e59

RUBY_VERSION=3.1.3
RUBY_URL=https://cache.ruby-lang.org/pub/ruby/3.1/ruby-${RUBY_VERSION}.tar.gz
RUBY_SHA256=5ea498a35f4cd15875200a52dde42b6eb179e1264e17d78732c3a57cd1c6ab9e

# The list of components, in build order.  There's a build_FOO
# function for each of these components
COMPONENTS=( wincehelper zlib libpng expat fmt pixman freetype libogg libvorbis
             libsamplerate speexdsp opus opusfile mpg123 icu inih lhasa libxmp
             nlohmann_json fluidsynth sdl2 liblcf
             physfs libiconv uchardet sdl2_image sdl2_ttf sdl2_sound
             libtheora theoraplay ruby )
COMPONENTS_NUM=${#COMPONENTS[*]}

for ((i=0;i<$COMPONENTS_NUM;i++)); do
    if [ $i = 0 ]; then
	COMPONENTS_COMMA_LIST=${COMPONENTS[${i}]}
    else
	COMPONENTS_COMMA_LIST="${COMPONENTS_COMMA_LIST}, ${COMPONENTS[${i}]}"
    fi
done

usage()
{
    cat << _ACEOF

$ME builds libraries for Windows CE (arm-mingw32ce) and installs them
into the toolchain (<toolchain>/arm-mingw32ce).

Usage: $0 [OPTIONS] ...

  -h, --help              print this help, then exit
  -j, --parallelism PARALLELISM  Pass PARALLELISM as -jPARALLELISM
                          to make invocations.
  --components=LIST       specify which components to build
                          valid components are: ${COMPONENTS_COMMA_LIST}
			  [all]

The arm-mingw32ce toolchain (cegcc-build) must be in PATH.

_ACEOF
}

ac_prev=
for ac_option
do
  if test -n "$ac_prev"; then
    eval "$ac_prev=\$ac_option"
    ac_prev=
    continue
  fi

  ac_optarg=`expr "x$ac_option" : 'x[^=]*=\(.*\)' || true`

  case $ac_option in

  -help | --help | --hel | --he | -h)
    usage; exit 0 ;;

  -j | --parallelism | --parallelis | --paralleli | --parallel \
    | --paralle | --parall | --paral | --para | --par \
    | --pa)
    ac_prev=parallelism ;;
  -j=* | --parallelism=* | --parallelis=* | --paralleli=* | --parallel=* \
    | --paralle=* | --parall=* | --paral=* | --para=* | --par=* \
    | --pa=*)
    parallelism=$ac_optarg ;;
  -j*)
    parallelism=`echo $ac_option | sed 's/-j//'` ;;

  -components | --components | --component | --componen | \
      --compone | --compon | --compo | --comp | --com \
      | --co | --c)
    ac_prev=components ;;
  -components=* | --components=* | --component=* | --componen=* \
    | --compone=* | --compon=* | --compo=* | --comp=* | --com=* \
    | --co=* | --c=*)
    components=$ac_optarg ;;

  *)
    echo "$ME: error: unrecognized option: $ac_option
Try \`$0 --help' for more information." >&2
    exit 1 ;;

  esac
done

if test -n "$ac_prev"; then
  echo "$ME: error: missing argument to --$ac_prev" >&2
  exit 1
fi

if [ "x${parallelism}" != "x" ]; then
    PARALLELISM="-j${parallelism}"
else
    PARALLELISM=
fi

if [ "x${components}" != "x" ]; then
    components=`echo ${components} | sed 's/,/ /g'`
else
    components=all
fi

GCC=`command -v ${TARGET}-gcc || true`
if [ -z "${GCC}" ]; then
    echo "error: ${TARGET}-gcc not found in PATH (build cegcc-build first)" >&2
    exit 1
fi
TOOLCHAIN=`(cd $(dirname ${GCC})/..; pwd)`

# Install into the toolchain itself.
export PREFIX=${TOOLCHAIN}/${TARGET}

# CMake toolchain file installed by cegcc-build
TOOLCHAIN_FILE=${TOOLCHAIN}/share/cmake/${TARGET}.cmake
if [ ! -f ${TOOLCHAIN_FILE} ]; then
    echo "error: ${TOOLCHAIN_FILE} not found (cegcc-build too old)" >&2
    exit 1
fi

DL_DIR=${BUILD_DIR}/dl
SRC_DIR=${BUILD_DIR}/src
OBJ_DIR=${BUILD_DIR}/build
mkdir -p ${DL_DIR} ${SRC_DIR} ${OBJ_DIR}

# Cross build environment
export CC=${TARGET}-gcc
export CXX=${TARGET}-g++
export AR=${TARGET}-ar
export RANLIB=${TARGET}-ranlib
export STRIP=${TARGET}-strip
export WINDRES=${TARGET}-windres

# pkg-config: only the cross libraries, and always --static so that the
# private dependencies (-lmmtimer -lole32 -lwincehelper ...) of the
# static libraries are linked too.
export PKG_CONFIG_LIBDIR=${PREFIX}/lib/pkgconfig
export PKG_CONFIG_PATH=
export PKG_CONFIG_SYSROOT_DIR=
export PKG_CONFIG="pkg-config --static"

# wincehelper's errno.h/locale.h/signal.h/direct.h replace the unusable
# mingwrt-CE ones and have to come first.
export CPPFLAGS="-I${PREFIX}/include/wincehelper -I${PREFIX}/include"
export LDFLAGS="-L${PREFIX}/lib"
export LIBS="-lwincehelper"

CROSS_CONFIGURE="--host=${TARGET} --prefix=${PREFIX} --disable-shared"
# cmake_cross SOURCEDIR [ARGS...]; ${EXTRA_CFLAGS} is added to the C flags
cmake_cross()
{
    cmake "$@" -DCMAKE_TOOLCHAIN_FILE=${TOOLCHAIN_FILE} -DCMAKE_INSTALL_PREFIX=${PREFIX} \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
	-DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH=${PREFIX} \
	"-DCMAKE_C_FLAGS=${CPPFLAGS}" "-DCMAKE_CXX_FLAGS=${CPPFLAGS}"
}

#
# Helpers
#

download()
{
    local url=$1 sha256=$2 file=${DL_DIR}/$(basename $1)
    if [ ! -f ${file} ]; then
	echo "Downloading ${url}"
	if command -v curl >/dev/null; then
	    curl -fL -o ${file}.tmp ${url}
	else
	    wget -O ${file}.tmp ${url}
	fi
	mv ${file}.tmp ${file}
    fi
    echo "${sha256}  ${file}" | sha256sum -c - >/dev/null || {
	echo "error: checksum mismatch for ${file}" >&2
	exit 1
    }
}

# unpack NAME URL SHA256 [PATCH]: unpack into src/NAME and apply the patch
unpack()
{
    local name=$1 url=$2 sha256=$3 patch=$4
    [ -d ${SRC_DIR}/${name} ] && return 0
    download ${url} ${sha256}
    local file=${DL_DIR}/$(basename ${url}) tmp=${SRC_DIR}/.unpack
    rm -rf ${tmp} && mkdir -p ${tmp}
    case ${file} in
	*.zip) (cd ${tmp} && unzip -q ${file}) ;;
	*) tar xf ${file} -C ${tmp} ;;
    esac
    mv ${tmp}/* ${SRC_DIR}/${name}
    rm -rf ${tmp}
    if [ -n "${patch}" ]; then
	(cd ${SRC_DIR}/${name} && patch -p1 -s < ${BASE_DIRECTORY}/patches/${patch})
    fi
}

# checkout NAME URL REF COMMIT [PATCH]: clone at REF, verify COMMIT, apply the patch
checkout()
{
    local name=$1 url=$2 ref=$3 commit=$4 patch=$5
    [ -d ${SRC_DIR}/${name} ] && return 0
    if [ -n "${ref}" ]; then
	git clone -q --depth 1 --branch ${ref} ${url} ${SRC_DIR}/${name}
    else
	git clone -q ${url} ${SRC_DIR}/${name}
	git -C ${SRC_DIR}/${name} checkout -q ${commit}
    fi
    if [ "$(git -C ${SRC_DIR}/${name} rev-parse HEAD)" != "${commit}" ]; then
	echo "error: ${name}: ${ref:-HEAD} is not ${commit}" >&2
	exit 1
    fi
    if [ -n "${patch}" ]; then
	git -C ${SRC_DIR}/${name} apply ${BASE_DIRECTORY}/patches/${patch}
    fi
}

#
# Components
#

build_wincehelper()
{
    checkout wincehelper ${WINCEHELPER_GIT} "" ${WINCEHELPER_COMMIT} wincehelper-wince.patch
    # wincehelper.cpp includes <Shlwapi.h>; the w32api header is lower-case
    mkdir -p ${OBJ_DIR}/wincehelper-inc
    ln -sf ${TOOLCHAIN}/${TARGET}/include/shlwapi.h ${OBJ_DIR}/wincehelper-inc/Shlwapi.h
    cd ${SRC_DIR}/wincehelper
    make clean
    make ${PARALLELISM} PREFIX=${PREFIX} \
	CXXFLAGS="-Wall -Wextra -O2 -I${OBJ_DIR}/wincehelper-inc"
    make PREFIX=${PREFIX} install
}

build_zlib()
{
    unpack zlib ${ZLIB_URL} ${ZLIB_SHA256} zlib-${ZLIB_VERSION}-wince.patch
    cd ${SRC_DIR}/zlib
    CHOST=${TARGET} CFLAGS="-O2 ${CPPFLAGS}" ./configure --prefix=${PREFIX} --static
    make ${PARALLELISM} libz.a
    make install
}

build_libpng()
{
    unpack libpng ${LIBPNG_URL} ${LIBPNG_SHA256}
    mkdir -p ${OBJ_DIR}/libpng && cd ${OBJ_DIR}/libpng
    ${SRC_DIR}/libpng/configure ${CROSS_CONFIGURE} --disable-tests --disable-tools
    make ${PARALLELISM}
    make install
}

build_expat()
{
    unpack expat ${EXPAT_URL} ${EXPAT_SHA256} expat-${EXPAT_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/expat && cd ${OBJ_DIR}/expat
    ${SRC_DIR}/expat/configure ${CROSS_CONFIGURE} --without-docbook --without-examples --without-tests
    # xmlwf does not link; the library is complete
    make ${PARALLELISM} -C lib
    make -C lib install
    make install-pkgconfigDATA
}

build_fmt()
{
    unpack fmt ${FMT_URL} ${FMT_SHA256} fmt-${FMT_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/fmt && cd ${OBJ_DIR}/fmt
    cmake_cross ${SRC_DIR}/fmt -DFMT_TEST=OFF -DFMT_DOC=OFF -DFMT_OS=OFF
    make ${PARALLELISM}
    make install
}

build_pixman()
{
    unpack pixman ${PIXMAN_URL} ${PIXMAN_SHA256}
    mkdir -p ${OBJ_DIR}/pixman && cd ${OBJ_DIR}/pixman
    ${SRC_DIR}/pixman/configure ${CROSS_CONFIGURE} --disable-arm-simd --disable-arm-neon \
	--disable-arm-a64-neon --disable-openmp
    # the tests do not link; the library is complete
    make ${PARALLELISM} -C pixman
    make -C pixman install
    make install-pkgconfigDATA
}

build_freetype()
{
    unpack freetype ${FREETYPE_URL} ${FREETYPE_SHA256} freetype-${FREETYPE_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/freetype && cd ${OBJ_DIR}/freetype
    CPPFLAGS="${CPPFLAGS} -D_WIN32_WINNT=0x0501" \
    ${SRC_DIR}/freetype/configure ${CROSS_CONFIGURE} \
	--with-zlib=yes --with-png=yes --with-harfbuzz=no --with-brotli=no --with-bzip2=no
    make ${PARALLELISM}
    make install
}

build_libogg()
{
    unpack libogg ${LIBOGG_URL} ${LIBOGG_SHA256}
    mkdir -p ${OBJ_DIR}/libogg && cd ${OBJ_DIR}/libogg
    ${SRC_DIR}/libogg/configure ${CROSS_CONFIGURE}
    make ${PARALLELISM}
    make install
}

build_libvorbis()
{
    unpack libvorbis ${LIBVORBIS_URL} ${LIBVORBIS_SHA256}
    mkdir -p ${OBJ_DIR}/libvorbis && cd ${OBJ_DIR}/libvorbis
    ${SRC_DIR}/libvorbis/configure ${CROSS_CONFIGURE}
    make ${PARALLELISM} -C lib
    make -C lib install
    make -C include install
    make install-pkgconfigDATA
}

build_speexdsp()
{
    unpack speexdsp ${SPEEXDSP_URL} ${SPEEXDSP_SHA256}
    mkdir -p ${OBJ_DIR}/speexdsp && cd ${OBJ_DIR}/speexdsp
    # fixed point: the CPU has no FPU.  EasyRPG Player prefers speexdsp
    # over libsamplerate (floating point only) as its resampler.
    ${SRC_DIR}/speexdsp/configure ${CROSS_CONFIGURE} --enable-fixed-point \
	--disable-examples --disable-neon
    make ${PARALLELISM}
    make install
}

build_libsamplerate()
{
    unpack libsamplerate ${LIBSAMPLERATE_URL} ${LIBSAMPLERATE_SHA256}
    mkdir -p ${OBJ_DIR}/libsamplerate && cd ${OBJ_DIR}/libsamplerate
    ${SRC_DIR}/libsamplerate/configure ${CROSS_CONFIGURE} --disable-fftw --disable-sndfile
    make ${PARALLELISM} src/libsamplerate.la
    make install-libLTLIBRARIES install-includeHEADERS install-pkgconfigDATA
}

build_opus()
{
    unpack opus ${OPUS_URL} ${OPUS_SHA256}
    mkdir -p ${OBJ_DIR}/opus && cd ${OBJ_DIR}/opus
    # ARMv4: no runtime CPU detection / assembly, fixed point
    ${SRC_DIR}/opus/configure ${CROSS_CONFIGURE} --disable-doc --disable-extra-programs \
	--disable-intrinsics --disable-rtcd --disable-asm --enable-fixed-point
    make ${PARALLELISM}
    make install
}

build_opusfile()
{
    unpack opusfile ${OPUSFILE_URL} ${OPUSFILE_SHA256}
    mkdir -p ${OBJ_DIR}/opusfile && cd ${OBJ_DIR}/opusfile
    ${SRC_DIR}/opusfile/configure ${CROSS_CONFIGURE} --disable-doc --disable-examples --disable-http
    # the CE stdlib.h does not parse in C89 mode
    make ${PARALLELISM} CFLAGS="-O2 -std=gnu99"
    make install
}

build_mpg123()
{
    unpack mpg123 ${MPG123_URL} ${MPG123_SHA256} mpg123-${MPG123_VERSION}-wince.patch
    cd ${SRC_DIR}/mpg123
    # the patch touches both configure and configure.ac: keep automake
    # from regenerating the build system
    touch -d 2020-01-01 configure.ac
    touch aclocal.m4; sleep 1; touch configure
    find . -name Makefile.in -exec touch {} +
    touch src/config.h.in
    mkdir -p ${OBJ_DIR}/mpg123 && cd ${OBJ_DIR}/mpg123
    ${SRC_DIR}/mpg123/configure ${CROSS_CONFIGURE} --with-cpu=generic_fpu --disable-network \
	--disable-messages --with-default-audio=dummy --enable-modules=no
    # the frontend does not build; install the library by hand
    make ${PARALLELISM} src/libmpg123/libmpg123.la
    mkdir -p ${PREFIX}/lib/pkgconfig ${PREFIX}/include
    cp src/libmpg123/.libs/libmpg123.a ${PREFIX}/lib/
    cp ${SRC_DIR}/mpg123/src/include/mpg123.h ${SRC_DIR}/mpg123/src/include/fmt123.h ${PREFIX}/include/
    cp libmpg123.pc ${PREFIX}/lib/pkgconfig/
}

build_icu()
{
    unpack icu ${ICU_URL} ${ICU_SHA256} icu4c-${ICU_VERSION}-wince.patch
    # ICU data: EasyRPG's icudata60 (icudt60l.dat)
    download ${ICUDATA_URL} ${ICUDATA_SHA256}
    tar xzf ${DL_DIR}/$(basename ${ICUDATA_URL}) -C ${SRC_DIR}/icu/source/data/in icudt60l.dat

    local ICU_ARGS="--enable-static --enable-shared=no --enable-tests=no --enable-samples=no \
	--enable-dyload=no --enable-extras=no --enable-icuio=no --with-data-packaging=static"

    # native build (tools for the cross build)
    mkdir -p ${OBJ_DIR}/icu-native && cd ${OBJ_DIR}/icu-native
    env -u CC -u CXX -u AR -u RANLIB -u STRIP -u CPPFLAGS -u LDFLAGS -u LIBS \
	-u PKG_CONFIG -u PKG_CONFIG_LIBDIR \
	${SRC_DIR}/icu/source/configure ${ICU_ARGS} --enable-tools
    env -u CC -u CXX -u AR -u RANLIB -u STRIP -u CPPFLAGS -u LDFLAGS -u LIBS \
	make ${PARALLELISM}

    # cross build (gnu++11: -std=c++11 hides atoll in the CE stdlib.h)
    mkdir -p ${OBJ_DIR}/icu-cross && cd ${OBJ_DIR}/icu-cross
    CFLAGS="-O2 -std=gnu99" CXXFLAGS="-O2 -std=gnu++11" \
    ${SRC_DIR}/icu/source/configure --host=${TARGET} --prefix=${PREFIX} \
	--with-cross-build=${OBJ_DIR}/icu-native --enable-strict=no ${ICU_ARGS} --enable-tools=no
    make ${PARALLELISM}
    make install
    # with --enable-tools=no the data library is a stub: build it
    # (same as icu_force_data_install in EasyRPG buildscripts)
    (export PKGDATA_OPTS="-w -v -O ${PWD}/config/pkgdata.inc"
     cd data && make)
    cp lib/libsicudt.a ${PREFIX}/lib/libsicudt.a
    # names expected by liblcf's FindICU
    cp -f ${PREFIX}/lib/libsicuuc.a ${PREFIX}/lib/libicuuc.a
    cp -f ${PREFIX}/lib/libsicuin.a ${PREFIX}/lib/libicui18n.a
    cp -f ${PREFIX}/lib/libsicudt.a ${PREFIX}/lib/libicudata.a
}

build_inih()
{
    checkout inih ${INIH_GIT} ${INIH_TAG} ${INIH_COMMIT}
    mkdir -p ${OBJ_DIR}/inih && cd ${OBJ_DIR}/inih
    ${CC} -O2 ${CPPFLAGS} -c ${SRC_DIR}/inih/ini.c -o ini.o
    ${CXX} -O2 ${CPPFLAGS} -I${SRC_DIR}/inih -c ${SRC_DIR}/inih/cpp/INIReader.cpp -o INIReader.o
    rm -f libinih.a && ${AR} rcs libinih.a ini.o INIReader.o
    mkdir -p ${PREFIX}/lib/pkgconfig ${PREFIX}/include
    cp libinih.a ${PREFIX}/lib/
    cp ${SRC_DIR}/inih/ini.h ${SRC_DIR}/inih/cpp/INIReader.h ${PREFIX}/include/
    cat > ${PREFIX}/lib/pkgconfig/inih.pc << _EOF
prefix=${PREFIX}
libdir=\${prefix}/lib
includedir=\${prefix}/include

Name: inih
Description: simple .INI file parser
Version: 58
Libs: -L\${libdir} -linih
Cflags: -I\${includedir}
_EOF
    cp ${PREFIX}/lib/pkgconfig/inih.pc ${PREFIX}/lib/pkgconfig/INIReader.pc
}

build_lhasa()
{
    unpack lhasa ${LHASA_URL} ${LHASA_SHA256}
    mkdir -p ${OBJ_DIR}/lhasa && cd ${OBJ_DIR}/lhasa
    ${SRC_DIR}/lhasa/configure ${CROSS_CONFIGURE}
    # the command line tool does not link; the library is complete
    make ${PARALLELISM} -C lib
    make -C lib install
    make install-pkgconfigDATA
}

build_libxmp()
{
    unpack libxmp ${LIBXMP_URL} ${LIBXMP_SHA256} libxmp-${LIBXMP_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/libxmp && cd ${OBJ_DIR}/libxmp
    cmake_cross ${SRC_DIR}/libxmp -DBUILD_STATIC=ON -DBUILD_SHARED=OFF
    make ${PARALLELISM}
    make install
    # xmp.h declares the API dllimport on Windows unless LIBXMP_STATIC is set
    sed -i 's/^Cflags: \(.*\)$/Cflags: \1 -DLIBXMP_STATIC/' ${PREFIX}/lib/pkgconfig/libxmp.pc
}

build_nlohmann_json()
{
    unpack nlohmann_json ${NLOHMANN_JSON_URL} ${NLOHMANN_JSON_SHA256} nlohmann_json-${NLOHMANN_JSON_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/nlohmann_json && cd ${OBJ_DIR}/nlohmann_json
    cmake_cross ${SRC_DIR}/nlohmann_json -DJSON_BuildTests=OFF -DJSON_Install=ON
    make install
}

build_fluidsynth()
{
    checkout fluidsynth ${FLUIDSYNTH_GIT} ${FLUIDSYNTH_TAG} ${FLUIDSYNTH_COMMIT} fluidsynth-2.6.3-wince.patch
    git -C ${SRC_DIR}/fluidsynth submodule update -q --init --depth 1 gcem
    mkdir -p ${OBJ_DIR}/fluidsynth && cd ${OBJ_DIR}/fluidsynth
    # "embedded" OS abstraction: the default one needs std::thread, which
    # the CE libstdc++ lacks.  No audio/MIDI drivers: the library is used
    # as a synthesizer only (EasyRPG Player, mkxp-z).
    cmake_cross ${SRC_DIR}/fluidsynth -DBUILD_SHARED_LIBS=OFF -Dosal=embedded \
	-Denable-floats=ON -Denable-threads=OFF -Denable-openmp=OFF \
	-Denable-network=OFF -Denable-ipv6=OFF -Denable-libsndfile=OFF \
	-Denable-sdl3=OFF -Denable-readline=OFF -Denable-dsound=OFF \
	-Denable-wasapi=OFF -Denable-waveout=OFF -Denable-winmidi=OFF \
	-Denable-native-dls=OFF -Denable-signalsmith=OFF -Denable-aufile=OFF \
	-Denable-ladspa=OFF -Denable-dbus=OFF -Denable-jack=OFF \
	-Denable-pulseaudio=OFF -Denable-pipewire=OFF -Denable-alsa=OFF \
	-Denable-oss=OFF -Denable-midishare=OFF -Denable-systemd=OFF \
	-Denable-portaudio=OFF -Denable-opensles=OFF -Denable-oboe=OFF
    make ${PARALLELISM}
    make install
}

build_sdl2()
{
    unpack sdl2 ${SDL2_URL} ${SDL2_SHA256} SDL2-${SDL2_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/sdl2 && cd ${OBJ_DIR}/sdl2
    cmake_cross ${SRC_DIR}/sdl2 \
	-DSDL_SHARED=OFF -DSDL_STATIC=ON -DSDL_TEST=OFF \
	-DSDL_DIRECTX=OFF -DSDL_RENDER_D3D=OFF -DSDL_OPENGL=OFF -DSDL_OPENGLES=OFF \
	-DSDL_VULKAN=OFF -DSDL_WASAPI=OFF -DSDL_HIDAPI=OFF -DSDL_JOYSTICK=OFF \
	-DSDL_HAPTIC=OFF -DSDL_SENSOR=OFF -DSDL_POWER=OFF -DSDL_XINPUT=OFF \
	-DSDL_DISKAUDIO=OFF -DSDL_DUMMYAUDIO=ON -DSDL_DUMMYVIDEO=ON
    make ${PARALLELISM}
    make install
    # gcc rejects -mwindows (CE executables are always GUI), and an explicit
    # -lmingw32 in front of -lSDL2main pulls in the CE crt's WinMain (which
    # wants main()) instead of SDL's; the driver links it anyway
    sed -i -e 's/ -mwindows//' -e 's/-lmingw32 //' \
	${PREFIX}/lib/pkgconfig/sdl2.pc ${PREFIX}/bin/sdl2-config
}

build_liblcf()
{
    checkout liblcf ${LIBLCF_GIT} ${LIBLCF_TAG} ${LIBLCF_COMMIT}
    mkdir -p ${OBJ_DIR}/liblcf && cd ${OBJ_DIR}/liblcf
    cmake_cross ${SRC_DIR}/liblcf -DBUILD_SHARED_LIBS=OFF \
	-DLIBLCF_ENABLE_TOOLS=OFF -DLIBLCF_WITH_XML=ON -DLIBLCF_WITH_ICU=ON \
	-DLIBLCF_ENABLE_TESTS=OFF
    make ${PARALLELISM}
    make install
}

build_physfs()
{
    checkout physfs ${PHYSFS_GIT} ${PHYSFS_TAG} ${PHYSFS_COMMIT} physfs-3.2.0-wince.patch
    mkdir -p ${OBJ_DIR}/physfs && cd ${OBJ_DIR}/physfs
    cmake_cross ${SRC_DIR}/physfs -DPHYSFS_BUILD_SHARED=OFF -DPHYSFS_BUILD_TEST=OFF \
	-DPHYSFS_BUILD_DOCS=OFF
    make ${PARALLELISM}
    make install
}

build_libiconv()
{
    unpack libiconv ${LIBICONV_URL} ${LIBICONV_SHA256}
    mkdir -p ${OBJ_DIR}/libiconv && cd ${OBJ_DIR}/libiconv
    ${SRC_DIR}/libiconv/configure ${CROSS_CONFIGURE} --disable-nls
    # the iconv program does not build; install the libraries only
    make ${PARALLELISM} -C libcharset
    make -C libcharset install-lib libdir=${PWD}/lib includedir=${PWD}/lib
    make ${PARALLELISM} -C lib
    make -C libcharset install
    make -C lib install
    cp include/iconv.h.inst ${PREFIX}/include/iconv.h
}

build_uchardet()
{
    unpack uchardet ${UCHARDET_URL} ${UCHARDET_SHA256} uchardet-${UCHARDET_VERSION}-wince.patch
    mkdir -p ${OBJ_DIR}/uchardet && cd ${OBJ_DIR}/uchardet
    cmake_cross ${SRC_DIR}/uchardet -DBUILD_SHARED_LIBS=OFF -DBUILD_BINARY=OFF -DBUILD_STATIC=ON
    make ${PARALLELISM}
    make install
}

build_sdl2_image()
{
    unpack sdl2_image ${SDL2_IMAGE_URL} ${SDL2_IMAGE_SHA256}
    mkdir -p ${OBJ_DIR}/sdl2_image && cd ${OBJ_DIR}/sdl2_image
    # PNG and JPEG through the bundled stb_image
    cmake_cross ${SRC_DIR}/sdl2_image -DBUILD_SHARED_LIBS=OFF -DSDL2IMAGE_SAMPLES=OFF \
	-DSDL2IMAGE_TESTS=OFF -DSDL2IMAGE_VENDORED=OFF -DSDL2IMAGE_DEPS_SHARED=OFF \
	-DSDL2IMAGE_BACKEND_STB=ON -DSDL2IMAGE_AVIF=OFF -DSDL2IMAGE_JXL=OFF \
	-DSDL2IMAGE_TIF=OFF -DSDL2IMAGE_WEBP=OFF -DSDL2IMAGE_PNG=ON -DSDL2IMAGE_JPG=ON
    make ${PARALLELISM}
    make install
}

build_sdl2_ttf()
{
    unpack sdl2_ttf ${SDL2_TTF_URL} ${SDL2_TTF_SHA256}
    mkdir -p ${OBJ_DIR}/sdl2_ttf && cd ${OBJ_DIR}/sdl2_ttf
    cmake_cross ${SRC_DIR}/sdl2_ttf -DBUILD_SHARED_LIBS=OFF -DSDL2TTF_SAMPLES=OFF \
	-DSDL2TTF_VENDORED=OFF -DSDL2TTF_HARFBUZZ=OFF -DSDL2TTF_FREETYPE=ON
    make ${PARALLELISM}
    make install
}

build_sdl2_sound()
{
    unpack sdl2_sound ${SDL2_SOUND_URL} ${SDL2_SOUND_SHA256}
    mkdir -p ${OBJ_DIR}/sdl2_sound && cd ${OBJ_DIR}/sdl2_sound
    cmake_cross ${SRC_DIR}/sdl2_sound -DSDLSOUND_BUILD_SHARED=OFF -DSDLSOUND_BUILD_STATIC=ON \
	-DSDLSOUND_BUILD_TEST=OFF -DSDLSOUND_BUILD_DOCS=OFF -DSDLSOUND_DECODER_MIDI=OFF
    make ${PARALLELISM}
    make install
}

build_libtheora()
{
    unpack libtheora ${LIBTHEORA_URL} ${LIBTHEORA_SHA256}
    mkdir -p ${OBJ_DIR}/libtheora && cd ${OBJ_DIR}/libtheora
    ${SRC_DIR}/libtheora/configure ${CROSS_CONFIGURE} --disable-examples --disable-encode \
	--disable-asm --disable-spec --disable-doc
    make ${PARALLELISM} -C lib
    make -C lib install
    make -C include install
    make install-pkgconfigDATA
}

build_theoraplay()
{
    checkout theoraplay ${THEORAPLAY_GIT} "" ${THEORAPLAY_COMMIT}
    mkdir -p ${OBJ_DIR}/theoraplay && cd ${OBJ_DIR}/theoraplay
    ${CC} -O2 ${CPPFLAGS} $(${PKG_CONFIG} --cflags theoradec vorbis) \
	-c ${SRC_DIR}/theoraplay/theoraplay.c -o theoraplay.o
    rm -f libtheoraplay.a && ${AR} rcs libtheoraplay.a theoraplay.o
    mkdir -p ${PREFIX}/lib/pkgconfig ${PREFIX}/include
    cp libtheoraplay.a ${PREFIX}/lib/
    cp ${SRC_DIR}/theoraplay/theoraplay.h ${PREFIX}/include/
    cat > ${PREFIX}/lib/pkgconfig/theoraplay.pc << _EOF
prefix=${PREFIX}
libdir=\${prefix}/lib
includedir=\${prefix}/include

Name: theoraplay
Description: Ogg Theora video decoding library
Version: 0.0.0
Requires: theoradec vorbis
Libs: -L\${libdir} -ltheoraplay
Cflags: -I\${includedir}
_EOF
}

build_ruby()
{
    # mkxp-z's changes to Ruby (needed by RPG Maker games), then the CE port
    if [ ! -d ${SRC_DIR}/ruby ]; then
	unpack ruby ${RUBY_URL} ${RUBY_SHA256} ruby-${RUBY_VERSION}-mkxp-z.patch
	(cd ${SRC_DIR}/ruby && patch -p1 -s < ${BASE_DIRECTORY}/patches/ruby-${RUBY_VERSION}-wince.patch \
	    && autoconf)
    fi

    # native build: cross builds need a host Ruby of the same version
    # (BASERUBY).  Built from the unpatched release tarball, which needs no
    # host Ruby itself.
    unpack ruby-native ${RUBY_URL} ${RUBY_SHA256}
    local baseruby=${OBJ_DIR}/ruby-native/install/bin/ruby
    if [ ! -x ${baseruby} ]; then
	mkdir -p ${OBJ_DIR}/ruby-native && cd ${OBJ_DIR}/ruby-native
	env -u CC -u CXX -u AR -u RANLIB -u STRIP -u CPPFLAGS -u LDFLAGS -u LIBS \
	    -u PKG_CONFIG -u PKG_CONFIG_LIBDIR \
	    ${SRC_DIR}/ruby-native/configure --prefix=${OBJ_DIR}/ruby-native/install \
	    --disable-install-doc --disable-rubygems --disable-jit-support \
        CFLAGS="-O2 -std=gnu17"
	env -u CC -u CXX -u AR -u RANLIB -u STRIP -u CPPFLAGS -u LDFLAGS -u LIBS \
	    make ${PARALLELISM}
	env -u CC -u CXX -u AR -u RANLIB -u STRIP -u CPPFLAGS -u LDFLAGS -u LIBS \
	    make install-nodoc
    fi

    # cross build
    mkdir -p ${OBJ_DIR}/ruby && cd ${OBJ_DIR}/ruby
    ${SRC_DIR}/ruby/configure ${CROSS_CONFIGURE} --enable-static --with-static-linked-ext \
	--disable-install-doc --disable-rubygems --disable-jit-support \
	--with-baseruby=${baseruby} --with-coroutine=arm32 \
	--with-out-ext=openssl,readline,dbm,gdbm,fiddle,psych,socket,pty,syslog,io/console,etc,objspace,ripper,win32ole,win32,nkf \
	ac_cv_func_dup=yes ac_cv_func_dup2=yes
    # only the static library, encodings and extensions: no ruby.exe
    make ${PARALLELISM} RUBY_EXP= DLLWRAP=true libarm-msvcrt-ruby310-static.a
    make ${PARALLELISM} RUBY_EXP= DLLWRAP=true libencs
    # the final link of ruby.exe fails; the extensions and the list of
    # them (ext/extinit.c) are complete by then
    rm -f ext/extinit.c ext/extinit.o
    make ${PARALLELISM} -k RUBY_EXP= DLLWRAP=true exts || true
    make RUBY_EXP= DLLWRAP=true enc/encinit.o
    for e in zlib stringio strscan date digest; do
	grep -q "Init_${e}\b\|Init_${e}_core\b" ext/extinit.c || { echo "error: ruby extension ${e} not registered" >&2; exit 1; }
	[ -n "$(find ext/${e} -name '*.a')" ] || { echo "error: ruby extension ${e} not built" >&2; exit 1; }
    done

    # one archive with the core, extensions and encodings
    local lib=${PREFIX}/lib/libarm-msvcrt-ruby310-static.a
    rm -f ${lib}
    { echo "CREATE ${lib}"
      echo "ADDLIB libarm-msvcrt-ruby310-static.a"
      for a in $(find ext -name '*.a' | sort) enc/libenc.a enc/libtrans.a; do echo "ADDLIB ${a}"; done
      echo "ADDMOD ext/extinit.o"
      echo "ADDMOD enc/encinit.o"
      echo "SAVE"; echo "END"; } | ${AR} -M
    ${RANLIB} ${lib}

    local hdr=${PREFIX}/include/ruby-3.1.0
    mkdir -p ${hdr}/${TARGET}/ruby
    cp -r ${SRC_DIR}/ruby/include/ruby.h ${SRC_DIR}/ruby/include/ruby ${hdr}/
    cp .ext/include/${TARGET}/ruby/config.h ${hdr}/${TARGET}/ruby/
    mkdir -p ${PREFIX}/lib/pkgconfig
    cat > ${PREFIX}/lib/pkgconfig/ruby-3.1.pc << _EOF
prefix=${PREFIX}
libdir=\${prefix}/lib
includedir=\${prefix}/include
rubyhdrdir=\${includedir}/ruby-3.1.0
rubyarchhdrdir=\${rubyhdrdir}/${TARGET}

Name: Ruby
Description: Object Oriented Script Language
Version: ${RUBY_VERSION}
Requires.private: zlib wincehelper
Libs: -L\${libdir} -larm-msvcrt-ruby310-static
Libs.private: -lws2
Cflags: -I\${rubyarchhdrdir} -I\${rubyhdrdir}
_EOF
}

# Every library is built against wincehelper (A->W shims, errno, ...),
# which most .pc files do not mention: add it to Requires.private so that
# "pkg-config --static" always puts -lwincehelper after them.
fix_pkgconfig()
{
    local pc
    for pc in ${PREFIX}/lib/pkgconfig/*.pc; do
	[ -f "${pc}" ] || continue
	[ "$(basename ${pc})" = wincehelper.pc ] && continue
	grep -q "wincehelper" "${pc}" && continue
	if grep -q "^Requires.private:" "${pc}"; then
	    sed -i 's/^Requires.private:\(.*\)$/Requires.private:\1 wincehelper/' "${pc}"
	else
	    echo "Requires.private: wincehelper" >> "${pc}"
	fi
    done
}

build_component()
{
    (build_$1)
    fix_pkgconfig
}

if [ "$components" = "all" ]; then
    for ((i=0;i<$COMPONENTS_NUM;i++)); do
	build_component ${COMPONENTS[${i}]}
    done
else
    for comp in $components; do
	found=false
	for ((i=0;i<$COMPONENTS_NUM;i++)); do
	    [ "${COMPONENTS[${i}]}" = "$comp" ] && found=true
	done
	if [ $found = false ]; then
	    echo "Please enter a valid component name" >&2
	    exit 1
	fi
	build_component ${comp}
    done
fi

echo ""
echo "Done."
