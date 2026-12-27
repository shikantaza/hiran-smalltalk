#!/bin/sh
ver=$1
arch=amd64
pkg=hiran_$ver-1_$arch

mkdir $pkg

mkdir -p $pkg/usr/local/bin
mkdir -p $pkg/usr/local/lib
mkdir -p $pkg/usr/local/share/hiran/icons

cp ../.libs/hiran $pkg/usr/local/bin

cp ../.libs/libsmalltalkjitllvm.a $pkg/usr/local/lib
cp ../libsmalltalkjitllvm.la $pkg/usr/local/lib
cp ../.libs/libsmalltalkjitllvm.so $pkg/usr/local/lib

cp ../data/smalltalk.lang $pkg/usr/local/share/hiran
cp ../lib/smalltalk.st $pkg/usr/local/share/hiran
cp ../lib/smalltalk2.st $pkg/usr/local/share/hiran
cp ../icons/* $pkg/usr/local/share/hiran/icons

mkdir -p $pkg/DEBIAN
cp control_$arch $pkg/DEBIAN/control

dpkg-deb --build $pkg

mv $pkg.deb ../downloads/linux

rm -rf $pkg
