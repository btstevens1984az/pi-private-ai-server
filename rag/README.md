# RAG helpers

Optional retrieval-augmented generation pieces for a Pi Private AI Server.

## Layout

```text
rag/
├── README.md
├── ingest.example.sh
├── docker-compose.rag.yml
└── data/          # create locally — gitignored patterns in root .gitignore
```

## Quick start (Open WebUI-first)

For most users, start with Open WebUI document/knowledge features pointed at your
local Ollama or hailo-ollama backend. See `docs/06-rag-personal-docs.md`.

## External Chroma experiment

```bash
cd rag
docker compose -f docker-compose.rag.yml up -d
```

Chroma listens on `localhost:8001` in the example compose (host port). Do not
expose it beyond your trusted network.

## Ingest sketch

1. Put files in `~/private-ai/docs` (outside git)  
2. Run `./ingest.example.sh ~/private-ai/docs` as a starting point  
3. Wire your preferred embedding model (Ollama embedding model or Python ST)  

The example script is intentionally minimal — replace with LangChain/LlamaIndex
as needed.

## Privacy

- Keep corpora off GitHub  
- Encrypt backups  
- Prefer LAN-only access  
