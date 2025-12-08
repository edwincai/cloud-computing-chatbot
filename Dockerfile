FROM python:3.10-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Install minimal system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Download NLTK data
RUN python - << "EOF"
import nltk
nltk.download("punkt")
nltk.download("wordnet")
EOF

# Copy the rest of the app code
COPY . .

# Expose Tornado port
EXPOSE 8080

# Start the chatbot app
CMD ["python", "chatdemo.py", "--port=8080"]
