# PDF Question Answering Bot (DevOps mini project)

A retrieval-augmented generation (RAG) app that answers questions about an uploaded PDF. It was built as a
team DevOps mini project, with the focus on packaging the app in Docker and working through
branches and pull requests.

## How it works

1. The PDF is loaded with `PyPDFLoader` and split into 1,000-character chunks.
2. The chunks are embedded with a Hugging Face sentence-transformers model and stored in a Chroma vector store.
3. For each question, the closest chunks are retrieved and sent with the question to Llama 3 (8B) through the Groq API.
4. A Gradio page handles the upload and the questions.

## Run it with Docker

1. Get a Groq API key from https://console.groq.com/keys.
2. Build and run:
   ```bash
   docker build -t pdf-qa-bot .
   docker run -e GROQ_API_KEY=<your key> -p 7860:7860 pdf-qa-bot
   ```
3. Open http://localhost:7860, upload a PDF, click **Process PDF**, then ask a question.

## Run it without Docker

```bash
pip install -r requirements.txt
export GROQ_API_KEY=<your key>
python app.py
```

## Credits

- Built by Kushal Garg and Aryaman Vishnoi.
- The app is adapted from [iShshnk/groq-llama3-rag-bot](https://github.com/iShshnk/groq-llama3-rag-bot),
  which the original Dockerfile cloned directly.
