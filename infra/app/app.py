from flask import Flask
from flask_sqlalchemy import SQLAlchemy
import os

app = Flask(__name__)

DB_HOST = "ai-postgres-db.c7so4i0cyxn8.ap-south-1.rds.amazonaws.com"
DB_NAME = "aidb"
DB_USER = "postgres"
DB_PASSWORD = os.getenv("DB_PASSWORD")  # Password environment variable se aayega

app.config["SQLALCHEMY_DATABASE_URI"] = (
    f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:5432/{DB_NAME}"
)

app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False

db = SQLAlchemy(app)


class User(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100))


with app.app_context():
    db.create_all()


@app.route("/")
def home():
    return {
        "message": "Flask connected successfully 🚀"
    }


@app.route("/users")
def users():
    users = User.query.all()

    return {
        "total_users": len(users)
    }


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)