FROM harbor.andreybondarenko.com/dockerhub/library/node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

# Keep the existing job's utilities in the image's lower layer. Installing them
# at startup makes legitimate executions look like dropped binaries to Falco.
# hadolint ignore=DL3018
RUN apk add --no-cache ca-certificates coreutils curl jq kubectl \
    && npm install --global --no-audit --no-fund @immich/cli@3.0.2 \
    && npm cache clean --force \
    && node --version \
    && immich --version \
    && kubectl version --client=true \
    && curl --version \
    && jq --version

WORKDIR /work
