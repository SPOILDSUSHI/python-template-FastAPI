FROM ghcr.io/astral-sh/uv:latest AS uv-bin

FROM registry.access.redhat.com/ubi9/ubi:latest

USER root

# Setup coder user with OpenShift/arbitrary-UID compatible group permissions
RUN mkdir -p /home/coder && \
    chgrp -R 0 /home/coder && \
    chmod -R g=u /home/coder

COPY repo-files /etc/yum.repos.d/

RUN rpm --import http://mirror.centos.org/centos/RPM-GPG-KEY-CentOS-Official && \
    dnf -y update --disablerepo=CentOS* --setopt=install_weak_deps=False && \
    dnf -y install --disablerepo=CentOS* --setopt=install_weak_deps=False \
    gnupg bind-utils \
    git gcc gcc-c++ make \
    bash-completion rsync zip unzip \
    nano vim jq \
    sqlite && \
    dnf -y install --disablerepo=* --enablerepo=CentOS* --setopt=install_weak_deps=False \
    zsh glibc-langpack-en && \
    dnf clean all && \
    rm -rf /var/cache /var/log/dnf* /var/log/yum.* && \
    chmod g+w /etc/passwd

COPY --from=uv-bin /uv /uvx /usr/local/bin/

USER coder

ENV HOME=/home/coder \
    PATH="/home/coder/.local/bin:${PATH}" \
    UV_LINK_MODE=copy

WORKDIR /home/coder

RUN uv python install 3.12

VOLUME /home/coder
