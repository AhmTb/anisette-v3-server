# Upstream Render configuration, pinned to the verified GHCR image index.
# https://github.com/fdkevin0/anisette-server-rs/blob/main/render.yaml
FROM ghcr.io/fdkevin0/anisette-server-rs@sha256:e55a5e75c6f989f2ba8c04d8154eaad7cacc909a6878b44a963affdfc1337727
ENV ANISETTE_BACKEND=windows ANISETTE_LISTEN=0.0.0.0:6969 ANISETTE_V3_ONLY=true
RUN anisette-server --backend windows --check
EXPOSE 6969
