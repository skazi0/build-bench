#!/bin/sh
set -x
set -e
dnf download --source chromium
time rpmbuild --rebuild chromium*.src.rpm
