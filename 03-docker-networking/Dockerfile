FROM python:3.12-alpine
WORKDIR /app
COPY app/server.py .
EXPOSE 8080
USER nobody
CMD ["python", "server.py"]
