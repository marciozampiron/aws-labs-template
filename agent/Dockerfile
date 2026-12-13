# Agente Strands para o AgentCore Runtime (ARM64, porta 8080)
FROM --platform=linux/arm64 python:3.12-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY agent/ agent/
# Garante leitura pelo usuário app mesmo se o checkout tiver arquivos 600
RUN chmod -R a+rX /app && useradd -m app
USER app
EXPOSE 8080
CMD ["python", "-m", "agent.app"]
