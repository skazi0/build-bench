#!/bin/sh
set -x
set -e
dnf download --source kernel
time rpmbuild --rebuild kernel*.src.rpm
