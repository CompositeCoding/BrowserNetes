#!/bin/bash
rm cheerpXImage.ext2
rm -rf cheerpXFS
buildah build -f Dockerfile --dns=none --platform linux/i386 -t cheerpximage
podman create --replace --name cheerpxcontainer cheerpximage
mkdir cheerpXFS
podman unshare podman cp cheerpxcontainer:/ cheerpXFS/
podman unshare mkfs.ext2 -b 4096 -d cheerpXFS/ cheerpXImage.ext2 600M