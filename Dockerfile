FROM nvidia/cuda:12.2.0-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    cmake \
    gfortran \
    libnetcdf-dev \
    netcdf-bin \
    libhdf5-dev \
    libopenmpi-dev \
    openmpi-bin \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

# Clone HySEA
RUN git clone https://github.com/edanya-uma/Tsunami-HySEA.git

WORKDIR /workspace/Tsunami-HySEA

# Build
RUN mkdir build && cd build && \
    cmake .. && \
    make -j$(nproc)

ENV HYSEA_BIN=/workspace/Tsunami-HySEA/build/bin
WORKDIR /workspace

CMD ["/bin/bash"]
