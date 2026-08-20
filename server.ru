from flask import Flask, request, jsonify
import os
import requests

app = Flask(__name__)

BOT_TOKEN = os.environ.get("BOT_TOKEN")
TELEGRAM_ID = "7439301067"

@app.route("/")
def home():
    return "Metro Shop server is running!"

@app.route("/send-order", methods=["POST"])
def send_order():
    data = request.get_json()

    player_id = data.get("id", "").strip()
    nickname = data.get("nickname", "").strip()
    service = data.get("service", "").strip()

    if not player_id or not nickname or not service:
        return jsonify({
            "success": False,
            "error": "Заполнены не все поля"
        }), 400

    text = (
        "🛒 НОВЫЙ ЗАКАЗ — METRO SHOP\n\n"
        f"🎮 ID PUBG: {player_id}\n"
        f"👤 Ник: {nickname}\n"
        f"📦 Услуга: {service}"
    )

    url = f"https://api.telegram.org/bot{BOT_TOKEN}/sendMessage"

    response = requests.post(
        url,
        json={
            "chat_id": TELEGRAM_ID,
            "text": text
        }
    )

    if response.ok:
        return jsonify({"success": True})

    return jsonify({
        "success": False,
        "error": "Telegram error"
    }), 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=10000)
