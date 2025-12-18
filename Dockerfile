FROM debian:bookworm AS builder

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install minimal build dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    wget \
    pkg-config \
    libmariadb-dev \
    libcurl4-openssl-dev \
    libjson-c-dev \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*
    
# Set working directory
WORKDIR /workspace

RUN wget https://codeload.github.com/orafce/orafce/tar.gz/refs/tags/VERSION_4_16_3 -P plugins/postgres-orafce


# Distribute the plugin with a minimal image.
FROM busybox

COPY --from=builder /workspace/plugins/ /plugins/
COPY include/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]