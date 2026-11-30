#!/bin/sh

mkdir build
cd build

if [[ "${target_platform}" == "osx-arm64" ]]; then
      OGRE_OSX_ARCH="-DCMAKE_OSX_ARCHITECTURES=arm64"
fi

if [[ "${target_platform}" == osx-* ]]; then
      # LDFLAGS already adds an rpath to $PREFIX/lib; letting CMake add it
      # again at install time makes install_name_tool error out with
      # "would duplicate path" for the Python modules.
      OGRE_OSX_RPATH="-DCMAKE_SKIP_INSTALL_RPATH=ON"
fi

cmake ${CMAKE_ARGS} .. \
      -G "Ninja" \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_PREFIX_PATH=$PREFIX \
      -DCMAKE_INSTALL_PREFIX=$PREFIX \
      -DCMAKE_INSTALL_LIBDIR=lib \
      -DOGRE_BUILD_RENDERSYSTEM_D3D9=FALSE \
      -DOGRE_BUILD_RENDERSYSTEM_GL=TRUE \
      -DOGRE_BUILD_RENDERSYSTEM_GL3PLUS=TRUE \
      -DOGRE_BUILD_COMPONENT_JAVA=FALSE \
      -DOGRE_BUILD_TESTS=FALSE \
      -DOGRE_BUILD_DEPENDENCIES=FALSE \
      -DOGRE_BUILD_TOOLS=FALSE \
      -DOGRE_BUILD_SAMPLES=FALSE \
      -DOGRE_INSTALL_PDB=FALSE \
      -DOGRE_RESOURCEMANAGER_STRICT=0 \
      -DOGRE_THREAD_SUPPORT=2 \
      -DOGRE_THREAD_PROVIDER=1 \
      -DOGRE_BUILD_LIBS_AS_FRAMEWORKS=0 \
      -DOGRE_ENABLE_PRECOMPILED_HEADERS=0 \
      -DPYTHON_SITE_PACKAGES="${SP_DIR}/Ogre/" \
      $OGRE_OSX_ARCH \
      $OGRE_OSX_RPATH

ninja install
