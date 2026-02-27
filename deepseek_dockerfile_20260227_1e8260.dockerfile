FROM python:3.9

RUN apt-get update && apt-get install -y \
    nmap \
    sqlmap \
    hydra \
    nikto \
    dirb \
    wfuzz \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

CMD ["python", "server.py"]