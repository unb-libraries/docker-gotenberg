FROM mirror.gcr.io/gotenberg/gotenberg:8

USER root

# The upstream tag picks up the distribution's security fixes only when it is rebuilt. Install
# them now. This includes Chromium and LibreOffice, which render the documents: check conversions
# in dev before prod.
RUN apt-get update && \
  DEBIAN_FRONTEND=noninteractive apt-get -y upgrade && \
  rm -rf /var/lib/apt/lists/* && \
  command -v gotenberg chromium soffice >/dev/null

USER gotenberg

ARG BUILD_DATE
ARG VCS_REF
ARG VERSION
LABEL org.opencontainers.image.authors="UNB Libraries <libsupport@unb.ca>" \
  org.opencontainers.image.created="$BUILD_DATE" \
  org.opencontainers.image.description="gotenberg/gotenberg:8 with the distribution's current security updates." \
  org.opencontainers.image.licenses="MIT" \
  org.opencontainers.image.revision="$VCS_REF" \
  org.opencontainers.image.source="https://github.com/unb-libraries/docker-gotenberg" \
  org.opencontainers.image.title="gotenberg" \
  org.opencontainers.image.url="https://github.com/unb-libraries/docker-gotenberg" \
  org.opencontainers.image.vendor="University of New Brunswick Libraries" \
  org.opencontainers.image.version="$VERSION"
