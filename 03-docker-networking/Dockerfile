FROM python:3.12-alpine
WORKDIR /app
COPY app/server.py .
RUN apk add --no-cache curl
EXPOSE 8080
CMD ["python", "server.py"]
