FROM ollama/ollama:0.40.23

ENV OLLAMA_HOST=0.0.0.0:11434
ENV OLLAMA_KEEP_ALIVE=-1
ENV OLLAMA_CONTEXT_LENGTH=2048
ENV OLLAMA_NUM_PARALLEL=1
ENV OLLAMA_MAX_LOADED_MODELS=1

EXPOSE 11434

ENTRYPOINT ["/bin/sh", "-c"]
CMD ["ollama serve & until ollama list >/dev/null 2>&1; do sleep 1; done; ollama rm qwen3:30b; ollama pull gemma3:1b; wait"]
