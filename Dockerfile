FROM python:alpine

WORKDIR /app
COPY index.html style.css script.js server.py ./

ENV PORT=8080 \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

EXPOSE 8080

RUN adduser -D -H -u 10001 appuser
USER appuser

CMD ["python", "server.py"]
