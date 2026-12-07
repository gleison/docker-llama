FROM ubuntu:24.04 AS builder

RUN apt-get update
RUN apt-get install -y apt-utils build-essential cmake git wget \
  libopenblas-dev pkg-config libssl-dev
RUN rm -rf /var/lib/apt/lists/*

WORKDIR /llama
RUN git clone --depth 1 https://github.com/ggml-org/llama.cpp.git .

ENV CFLAGS="-O3 -march=native -mtune=native"
ENV CXXFLAGS="-O3 -march=native -mtune=native"

RUN cmake -B build \
  -DGGML_BLAS=ON \
  -DGGML_NATIVE=ON \
  -DGGML_BLAS_VENDOR=OpenBLAS \
  -DCMAKE_BUILD_TYPE=Release

RUN cmake --build build -j4

FROM ubuntu:24.04

RUN apt-get update
RUN apt-get install -y --no-install-recommends apt-utils
RUN apt-get install -y libopenblas0 libgomp1
RUN rm -rf /var/lib/apt/lists/*

COPY --from=builder /llama/build/bin/ /app/bin/

ENV LD_LIBRARY_PATH=/app/bin

COPY entrypoint.sh /app/entrypoint.sh
RUN chmod 755 /app/entrypoint.sh
ENTRYPOINT ["/app/entrypoint.sh"]
