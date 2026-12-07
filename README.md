# Docker Llama
Docker para rodar Llama cpp com arquivos gguf de modelos LLM.

## Build

```
docker build --cpuset-cpus="0-3" -t docker-llama .
```

## Run

O servidor escuta na porta `8033`. Monte o diretório de modelos e informe o caminho do arquivo dentro do container:

```sh
docker run -it --rm -p 8033:8033 \\
  -v "$(pwd)/models:/models:ro" \\
  -e MODEL=/models/Qwen4-35B-A3B-IQ2_XS.gguf \\
  docker-llama
```

Por padrão, MTP fica ativado com 1 token especulativo. Para alterar a quantidade, defina `MTP_TOKENS`; para desativá-lo, defina `MTP_TOKENS=0`:

```sh
docker run -it --rm -p 8033:8033 \\
  -v "$(pwd)/models:/models:ro" \\
  -e MODEL=/models/Qwen4-35B-A3B-IQ2_XS.gguf \\
  -e MTP_TOKENS=3 \\
  docker-llama
```

`MTP_TOKENS` deve ser um inteiro positivo; `0` desativa MTP. Threads, contexto, batch e microbatch também podem ser configurados pelas variáveis `N_THREADS`, `CTX_SIZE`, `BATCH_SIZE` e `UBATCH_SIZE`; os padrões são 2, 131072, 512 e 256, respectivamente. O entrypoint usa `exec` para que o servidor receba sinais de encerramento do Docker.
