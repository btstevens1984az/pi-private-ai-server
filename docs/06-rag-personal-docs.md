# 06 — RAG over personal documents

Run retrieval-augmented generation **entirely on your Pi** so private files never leave your network.

## Two approaches

### A) Open WebUI knowledge / documents (simplest)

1. Open WebUI → admin / workspace knowledge features (labels vary by version)  
2. Upload PDFs, Markdown, or text  
3. Attach the collection to a chat  
4. Keep the backend local (Ollama or hailo-ollama)  

Pros: little glue code. Cons: less control over chunking/embeddings.

### B) Lightweight local pipeline (this repo)

See [`../rag/`](../rag/) for:

- Example ingest script  
- Optional Compose stack for embeddings + Chroma  
- README with folder layout  

## Recommended embedding strategy on Pi

| Choice | Notes |
|--------|-------|
| Small CPU embedding model via Ollama | Easy operationally |
| `sentence-transformers` mini models | Good quality; watch RAM |
| Hailo text encoders | Advanced; not via hailo-ollama chat API |

**Rule of thumb:** LLM can be on Hailo; **embeddings + vector DB usually stay on CPU**.

## Corpus hygiene

- Dedicate a folder such as `~/private-ai/docs` (not in git)  
- Strip secrets before ingest when possible  
- Prefer Markdown / text for reliability; PDFs vary  
- Start with **tens** of documents, not tens of thousands  

## Example mental model

```text
docs/ → chunk → embed → Chroma
                           ↓
user question → embed → top-k chunks → prompt + LLM → answer
```

## Privacy notes

- RAG corpora are often **more sensitive** than chat logs  
- Encrypt backups ([10](10-backups-updates.md))  
- Do not expose the vector DB port publicly  

## Validation checklist

- [ ] Offline inference still works with WAN unplugged  
- [ ] Answers cite or reflect your documents  
- [ ] Removing a document removes it from retrieval after re-index  
- [ ] Disk usage monitored (`df -h`)  

Next: [07 — Security](07-security-networking.md).
