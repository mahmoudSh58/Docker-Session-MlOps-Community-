import os
from flask import Flask
import redis

app = Flask(__name__)
client = redis.Redis(host=os.getenv("REDIS_HOST", "redis"), port=6379, decode_responses=True)


@app.get("/")
def index():
    visits = client.incr("visits")
    return {"message": "Hello from Compose!", "visits": visits}


app.run(host="0.0.0.0", port=5000)
