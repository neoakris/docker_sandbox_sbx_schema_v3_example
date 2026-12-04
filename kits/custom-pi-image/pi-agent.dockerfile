# This is based on:
# https://github.com/docker/sbx-kits-contrib/blob/main/pi/Dockerfile
# https://github.com/docker/sbx-kits-contrib/blob/main/shell/Dockerfile
# v-- based on debian from DHI (docker hardened images)
ARG BASE_IMAGE=docker.io/sbx/shell-docker-image:latest
FROM ${BASE_IMAGE}
ARG BASE_IMAGE
LABEL com.docker.sandboxes.start-docker="true"
LABEL com.docker.sandboxes.flavor="pi"
LABEL com.docker.sandboxes.base="${BASE_IMAGE}"

USER root

#################
# Custom CA Cert:
COPY --chmod=644 caddy_smallstep_generated_root_ca.crt /usr/local/share/ca-certificates/caddy-ca.crt
#                                                      ^-- debian location 
RUN update-ca-certificates
# ^-- I noticed the caddy-ca.crt was only recognized by the root user user and not the agent user, so this fixes that.
#################

# v-- pi.dev dependency
RUN apt-get update && \
    apt-get install -y --no-install-recommends fd-find && \
    rm -rf /var/lib/apt/lists/* && \
    ln -sf "$(command -v fdfind)" /usr/local/bin/fd

ARG PI_VERSION=latest

ADD --chmod=644 https://registry.npmjs.org/@earendil-works%2Fpi-coding-agent/${PI_VERSION} /tmp/pi-latest.json

# v-- shell base image needed nodejs as a pi.dev dependency
RUN <<EOF
apt update -y
apt install -y --no-install-recommends \
    build-essential \
    man-db \
    nodejs \
    npm \
    python3 \
    python3-pip

# apt-get clean
# rm -rf /var/lib/apt/lists/*

EOF

#v-- local build based caching works a bit better when customizations are on a seperate layer
RUN <<EOF
apt install -y --no-install-recommends \
    vim

EOF
#     iputils-ping \
# Note there's actually very little point to having ping, as sbx blocks ICMP(ping) traffic.
# "ICMP is blocked and can't be unblocked with policy rules."
# https://docs.docker.com/ai/sandboxes/troubleshooting/#ssh-and-other-non-http-connections-fail

###################################################################################
USER root
RUN ln -sf "$(npm prefix -g)/bin/pi" /usr/local/bin/pi
###################################################################################
USER agent
RUN version="$(node -p 'require("/tmp/pi-latest.json").version')" && \
    npm install -g "@earendil-works/pi-coding-agent@${version}" && \
    pi --version
USER agent
#    ^-- NOTE: base image sets user and group ID to 1000:1000, and user name is agent
WORKDIR /home/agent
# CMD ["pi"]
CMD ["/bin/bash"]
###################################################################################
