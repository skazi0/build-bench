#!/bin/sh
BUILDDIR=/stutter/$USER
sudo mkdir -p $BUILDDIR
sudo chown $USER $BUILDDIR
docker build --tag gcc-bench .
cp ./build.sh $BUILDDIR
docker run --rm --mount type=bind,source=$BUILDDIR,target=/bld gcc-bench /bld/build.sh
