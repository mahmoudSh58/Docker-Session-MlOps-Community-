import os

from flask import Flask
import redis

app = Flask(__name__)
client = redis.Redis(host=os.getenv("REDIS_HOST", "redis"), port=6379, decode_responses=True)


@app.get("/")
def index():
    try:
        visits = client.incr("visits")
        return {"message": "Hello from Compose!", "visits": visits}
    except redis.RedisError as error:
        app.logger.error("Redis request failed: %s", error)
        return {"error": "Redis is not ready"}, 503


@app.get("/health")
def health():
    try:
        client.ping()
        return {"status": "healthy"}
    except redis.RedisError:
        return {"status": "unhealthy"}, 503


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
