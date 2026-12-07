#!/bin/sh
set -eu

MTP_TOKENS=${MTP_TOKENS:-1}
if [ "$MTP_TOKENS" != "0" ]; then
  set -- --spec-type draft-mtp --spec-draft-n-max "$MTP_TOKENS" "$@"
fi

exec /app/bin/llama-server \
  --jinja --host 0.0.0.0 --port 8033 \
  --models-dir /models \
  -m "${MODEL:-/models/Qwen4-35B-A3B-IQ2_XS.gguf}" \
  -t "${N_THREADS:-2}" \
  --ctx-size "${CTX_SIZE:-131072}" \
  --batch-size "${BATCH_SIZE:-512}" \
  --ubatch-size "${UBATCH_SIZE:-256}" \
  --flash-attn on \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
  "$@"
