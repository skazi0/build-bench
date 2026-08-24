#!/bin/sh
set -x
set -e
dnf download --source gcc
time rpmbuild --rebuild gcc*.src.rpm
