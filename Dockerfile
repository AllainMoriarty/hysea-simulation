FROM nvidia/cuda:12.8.0-devel-ubuntu22.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    cmake \
    cmake-curses-gui \
    libnetcdf-dev \
    netcdf-bin \
    libhdf5-dev \
    && rm -rf /var/lib/lib/apt/lists/*

WORKDIR /workspace
RUN git clone https://github.com/edanya-uma/Tsunami-HySEA.git

WORKDIR /workspace/Tsunami-HySEA

# Step 1: Copy FindNetCDF.cmake into CMake's modules dir (required by docs)
RUN cp src/FindNetCDF.cmake /usr/share/cmake-$(cmake --version | head -1 | awk '{print $3}' | cut -d. -f1,2)/Modules/ || \
    cp src/FindNetCDF.cmake /usr/share/cmake-*/Modules/

# Step 2: Build - point cmake at src/, set CUDA arch for your GPU
# Change sm_80 to match your GPU: sm_75=Turing, sm_80=A100, sm_86=RTX30xx, sm_89=RTX40xx, sm_120=RTX50xx
RUN mkdir build && cd build && \
    cmake -DCUDA_NVCC_FLAGS="-arch=sm_120" ../src && \
    make -j$(nproc)

ENV HYSEA_BIN=/workspace/Tsunami-HySEA/build

WORKDIR /workspace
CMD ["/bin/bash"]