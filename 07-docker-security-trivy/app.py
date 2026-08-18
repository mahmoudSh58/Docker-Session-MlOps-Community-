from flask import Flask

app = Flask(__name__)


@app.get("/")
def health():
    return {"status": "ok", "scannable": True}


app.run(host="0.0.0.0", port=5000)
