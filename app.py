from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return """
    <h1>Welcome to My DevOps Project!</h1>
    <p>Successfully deployed using Azure DevOps and Docker.</p>
    <p>Application Status: Running</p>
    """

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)