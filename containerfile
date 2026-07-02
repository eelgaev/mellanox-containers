FROM registry.redhat.io/ubi10/ubi:latest


RUN \
  dnf config-manager --set-enabled rhel-10-for-$(uname -m)-extensions-rpms; \
  dnf config-manager --set-enabled codeready-builder-for-rhel-10-$(uname -m)-rpms; \
  \
  \
  cd /tmp && \
  dnf download rshim && \ 
  rpm -ivh --nodeps rshim*.rpm && \
  \
  \
  dnf install -y \
  xz \
  cpio \
  libusb1 \
  fuse-libs && \
  \
  dnf install -y \
  mstflint \
  wget \
  pciutils \
  ipmitool \
  ethtool \
  psmisc \
  nano \
  htop \
  && \
  dnf clean all

