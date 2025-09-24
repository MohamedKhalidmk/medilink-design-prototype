import huggingface_hub
from flask import Flask, request, jsonify
from transformers import pipeline
from flask_cors import CORS

app = Flask(__name__)
CORS(app)  # Enable CORS for all routes

# Test endpoint
@app.route('/test', methods=['GET'])
def test():
    return jsonify({"status": "Server is running"})

# Load the model using Hugging Face pipeline
generator = pipeline("text-generation", model="openai-community/gpt2")

@app.route('/chat', methods=['POST'])
def chat():
    data = request.get_json()
    user_input = data.get("message", "")
    
    if not user_input:
        return jsonify({"error": "No message provided"}), 400

    try:
        # Generate response from the model
        response = generator(user_input, max_length=100, num_return_sequences=1)
        return jsonify({"response": response[0]["generated_text"]})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    app.run(host="0.0.0.0", port=6000, debug=True) 