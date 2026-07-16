#ARG BASE_IMAGE

#FROM $BASE_IMAGE
FROM cr.loongnix.cn/library/alpine:3.11

RUN adduser -D -S -h /home/gitlab-runner gitlab-runner

# hadolint ignore=DL3018
RUN apk add --no-cache \
    bash \
    ca-certificates \
    git git-lfs \
    tzdata \
    openssh-client \
    curl

#COPY gitlab-runner-linux-* /usr/bin/
#COPY checksums-* install-deps install-gitlab-runner /tmp/
COPY install-deps install-gitlab-runner /tmp/

# Install GNU wget for "-nv" flag support
# hadolint ignore=DL3018
#RUN apk add --no-cache --virtual .fetch-deps wget && \
#    /tmp/install-deps "${TARGETPLATFORM}" "${DOCKER_MACHINE_VERSION}" "${DUMB_INIT_VERSION}" && \
#    apk del .fetch-deps
RUN apk add --no-cache --virtual .fetch-deps wget curl && \
    /tmp/install-deps && \
    apk del .fetch-deps

RUN rm -rf /tmp/* /etc/gitlab-runner/.runner_system_id

FROM cr.loongnix.cn/library/alpine:3.11

COPY --from=0 / /
COPY --chmod=755 entrypoint /

RUN apk update && apk upgrade --no-cache

STOPSIGNAL SIGQUIT
VOLUME ["/etc/gitlab-runner", "/home/gitlab-runner"]
ENTRYPOINT ["/usr/bin/dumb-init", "/entrypoint"]
CMD ["run", "--user=gitlab-runner", "--working-directory=/home/gitlab-runner"]
