# Copyright 2023 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# --- Build stage ---
FROM nvidia/cuda:12.1.0-devel-ubuntu22.04 AS builder
ENV DEBIAN_FRONTEND=noninteractive
ENV DIRPATH=/workspace
WORKDIR $DIRPATH

# Install build dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake git pkg-config yasm nasm \
    libx264-dev libx265-dev libvpx-dev libfdk-aac-dev \
    libmp3lame-dev libopus-dev libvorbis-dev libass-dev \
    libssl-dev wget

# Install nv-codec-headers
RUN git clone https://git.videolan.org/git/ffmpeg/nv-codec-headers.git && \
    cd nv-codec-headers && git checkout n12.1.14.0 && make install

# Build FFmpeg with NVIDIA hardware acceleration
RUN git clone https://git.ffmpeg.org/ffmpeg.git ffmpeg --depth 1 && \
    cd ffmpeg && \
    ./configure \
        --prefix=/usr/local --enable-gpl --enable-version3 --enable-nonfree \
        --enable-cuda-nvcc --enable-cuda-llvm --enable-cuvid --enable-nvenc \
        --enable-nvdec --enable-libnpp --extra-cflags=-I/usr/local/cuda/include \
        --extra-ldflags=-L/usr/local/cuda/lib64 --enable-libx264 --enable-libx265 \
        --enable-libvpx --enable-libfdk-aac --enable-libmp3lame --enable-libopus \
        --enable-libvorbis --enable-libass --enable-openssl && \
    make -j "$(nproc)" && make install

# --- Runtime stage ---
FROM nvidia/cuda:12.1.0-runtime-ubuntu22.04
ENV NVIDIA_VISIBLE_DEVICES all
ENV NVIDIA_DRIVER_CAPABILITIES compute,video,utility

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    bc \
    libx264-163 libx265-199 libvpx7 libfdk-aac2 libmp3lame0 libopus0 \
    libvorbis0a libvorbisenc2 libass9 libssl3 \
    && rm -rf /var/lib/apt/lists/*

# Copy compiled ffmpeg tools from builder
COPY --from=builder /usr/local /usr/local

# Set library and binary paths
ENV LD_LIBRARY_PATH=/usr/local/lib:$LD_LIBRARY_PATH
ENV PATH=/usr/local/bin:$PATH

WORKDIR /workspace
RUN mkdir -p /tmp/transcode

COPY entrypoint.sh .
RUN chmod +x entrypoint.sh

# Security: non-root user
RUN addgroup --system app && adduser --system --ingroup app app
RUN chown -R app:app /workspace /tmp/transcode
USER app

ENTRYPOINT ["./entrypoint.sh"]
