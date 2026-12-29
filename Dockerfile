# anisette-server-rs plus one patch: accept SideStore's hex identifier.
FROM rust:1.100.1-bookworm AS build
RUN apt-get update && apt-get install -y --no-install-recommends cmake clang libclang-dev ninja-build
RUN git clone https://github.com/fdkevin0/anisette-server-rs.git /src
WORKDIR /src
RUN git checkout 7a480dc797c33cfe73706e55f76b84015855e02b
COPY sidestore-hex-identifier.patch /tmp/
RUN git apply /tmp/sidestore-hex-identifier.patch \
    && cargo test --locked --release -p anisette sidestore_identifier \
    && cargo build --locked --release -p anisette-server --bin anisette-server

# Pinned upstream image supplies the verified ADI assets.
FROM ghcr.io/fdkevin0/anisette-server-rs@sha256:e55a5e75c6f989f2ba8c04d8154eaad7cacc909a6878b44a963affdfc1337727
COPY --from=build /src/target/release/anisette-server /usr/local/bin/anisette-server
ENV ANISETTE_BACKEND=windows ANISETTE_LISTEN=0.0.0.0:6969 ANISETTE_V3_ONLY=true
RUN anisette-server --backend windows --check
EXPOSE 6969
