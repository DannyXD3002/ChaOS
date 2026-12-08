#!/bin/bash

sudo apt install git dpkg-dev debhelper gettext po4a

cd ~
git clone https://salsa.debian.org/live-team/live-build.git
cd live-build
dpkg-buildpackage -b -uc -us
cd ..
ls -lh live-build_*.deb
