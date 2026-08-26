FROM almalinux:9
RUN echo "%_topdir /bld" >> ~/.rpmmacros
RUN dnf config-manager --set-enabled crb
RUN dnf -y install almalinux-release-devel rpm-build
RUN dnf -y download --source kernel && dnf -y builddep kernel && rm kernel*.src.rpm
WORKDIR /bld
