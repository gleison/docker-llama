# Docker Llama
Docker para rodar Llama cpp com arquivos gguf de modelos LLM.

## Build

```
docker build --cpuset-cpus="0-3" -t docker-llama .
```

## Run

```
docker run -it --rm -p 8080:8080 \
  -e MODEL=gemma-7b.Q4_K_M.gguf \
  -v $(pwd)/models:/models \
  --ulimit memlock=-1 \
  --cap-add=IPC_LOCK docker-llama
```
```
docker run -it --rm -p 8080:8080 \
  -e MODEL=gemma-2b-it.Q4_K_M.gguf \
  -v $(pwd)/models:/models \
  --ulimit memlock=-1 \
  --cap-add=IPC_LOCK docker-llama
```
