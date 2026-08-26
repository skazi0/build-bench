#!/bin/sh
# first device /dev/sdX without partitions /dev/sdXN
VOL=$(ls /dev/sd* | tr -d '[0-9]' | sort | uniq -c | grep ' 1 ' | awk '{ print $2 }' | head -n1)
BUILDDIR=/stutter/$USER
sudo mkdir -p $BUILDDIR
mountpoint $BUILDDIR || sudo mkfs.ext4 $VOL && sudo mount $VOL $BUILDDIR
sudo chown $USER $BUILDDIR
docker build --tag kernel-bench .
cp ./build.sh $BUILDDIR
docker run --rm --mount type=bind,source=$BUILDDIR,target=/bld kernel-bench /bld/build.sh
