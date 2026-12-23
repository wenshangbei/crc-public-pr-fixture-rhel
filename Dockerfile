ARG BASE_IMAGE
FROM ${BASE_IMAGE}
RUN dnf -y install gzip tar && dnf clean all \
 && mkdir -p /opt/fixture-home /opt/hk/data \
 && chgrp 0 /opt/fixture-home /opt/hk/data \
 && chmod 0775 /opt/fixture-home /opt/hk/data
ENV HOME=/opt/fixture-home
USER 1001:0
