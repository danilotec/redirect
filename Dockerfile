FROM python:3.12-slim

WORKDIR /app

# Instala dependências
RUN pip install --no-cache-dir flask gunicorn

# Copia a aplicação
COPY app.py .

# Expõe a porta
EXPOSE 5000

# Inicia com Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
