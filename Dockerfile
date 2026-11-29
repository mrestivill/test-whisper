
FROM ubuntu:26.04

RUN apt-get update && \
    apt-get install -y \
        git \
        build-essential \
        cmake \
        ca-certificates \ 
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/ggml-org/whisper.cpp.git /whisper

WORKDIR /whisper

RUN cmake -B build -DCMAKE_BUILD_TYPE=Release && \
    cmake --build build -j"$(nproc)"

ENTRYPOINT ["/whisper/build/bin/whisper-cli"]

