import os
import urllib3
from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello():
    return f"Hello from Lab 5! urllib3 {urllib3.__version__} (from Assured OSS)"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 8080)))
