FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# Models are Git LFS pointers in the build context (Railway does not fetch LFS); retrain them.
RUN python entrainement_agriprix.py
RUN mkdir -p /app/static/uploads/produits && chmod -R 777 /app
EXPOSE 7860
CMD ["gunicorn", "--workers", "1", "--threads", "2", "--timeout", "120", "--bind", "0.0.0.0:7860", "app:app"]
