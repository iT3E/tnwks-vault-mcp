# The vault server of the tnwks agent platform: the reference file server of
# the MCP project, served over Streamable HTTP by the official MCP
# TypeScript SDK through src/serve.mjs. No secret, no config and no file of
# a share is in the image: the share is mounted at /vault at run time.
FROM docker.io/library/node:26.15.1-trixie-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e

ARG VERSION=dev
ARG REVISION=unknown

LABEL org.opencontainers.image.title="tnwks-vault-mcp" \
      org.opencontainers.image.description="The reference MCP file server for one directory, over Streamable HTTP" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${REVISION}"

WORKDIR /app
COPY package.json package-lock.json ./
# Exact versions and integrity hashes from the lock file. No package needs an
# install script.
RUN npm ci --omit=dev --ignore-scripts --no-audit --no-fund && npm cache clean --force && rm -rf /root/.npm
COPY src/ ./src/

# The root file system can be read-only: the server writes only in /vault.
ENV NODE_ENV=production \
    HOME=/tmp
USER 1000:1000
EXPOSE 8080
# No entrypoint script of the base image: node starts the wrapper itself, and
# no shell runs at a start.
ENTRYPOINT []
CMD ["node", "src/serve.mjs"]
