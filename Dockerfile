FROM almalinux:9
RUN echo "%_topdir /bld" >> ~/.rpmmacros
RUN dnf config-manager --set-enabled crb
RUN dnf -y install almalinux-release-devel rpm-build
RUN dnf -y download --source gcc && dnf -y builddep gcc && rm gcc*.src.rpm
WORKDIR /bld
