FROM almalinux:9
RUN echo "%_topdir /bld" >> ~/.rpmmacros
RUN dnf config-manager --set-enabled crb
RUN dnf -y install almalinux-release-devel epel-release rpm-build
RUN dnf -y download --source chromium && dnf -y builddep chromium && rm chromium*.src.rpm
WORKDIR /bld
