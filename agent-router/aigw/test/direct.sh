#!/bin/zsh

accept_header='Accept: application/json'
# model='nvidia/nemotron-3-nano-omni-30b-a3b-reasoning'
model='nvidia/nemotron-3.5-lightning-30b-a3b'

cat > payload.json <<JSON
{
  "model": "$model",
  "messages": [
    {
      "role": "user",
      "content": "Which number is larger, 9.11 or 9.8?"
    }
  ]
}
JSON

curl http://localhost:1975/v1/chat/completions \
  -H "Authorization: Bearer $NVIDIA_API_KEY" \
  -H "Content-Type: application/json" \
  -H "$accept_header" \
  -d @payload.json