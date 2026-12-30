FROM python:3.12-slim
WORKDIR /app
COPY --chmod=644 requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY --chmod=644 bridge.py .
RUN useradd --system --uid 10001 --no-create-home bridge
USER bridge
CMD ["python", "-u", "bridge.py"]
