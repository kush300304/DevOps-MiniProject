FROM python:3.9-slim

WORKDIR /app

# Install dependencies first so this layer is cached between code changes
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# Gradio listens on localhost by default; listen on all interfaces inside the container
ENV GRADIO_SERVER_NAME=0.0.0.0
EXPOSE 7860

# Pass the key at run time: docker run -e GROQ_API_KEY=... -p 7860:7860 <image>
CMD ["python", "app.py"]
