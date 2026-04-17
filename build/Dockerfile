FROM ubuntu:latest AS builder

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

CMD ["sh", "-c", "/app/bin/llama-server \
  --jinja --host 0.0.0.0 --port 8033 \
  --models-dir /models \
  -m ${MODEL:-'/models/Qwen3.5-35B-A3B-Q4_K_M.gguf'} \
  -t ${N_THREADS:-2} \
  --ctx-size ${CTX_SIZE:-4096} \
  --batch-size ${BATCH_SIZE:-512} \
  --ubatch-size ${UBATCH_SIZE:-256} \
  --flash-attn on \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
"]
