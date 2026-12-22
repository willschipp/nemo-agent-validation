#!/bin/zsh

accept_header='Accept: application/json'

# cat > payload.json <<JSON
# {
#   "model": "smart",
#   "messages": [
#     {
#       "role": "user",
#       "content": "Which number is larger, 9.11 or 9.8?"
#     }
#   ],
#   "temperature": 1,
#   "top_p": 0.95,
#   "max_tokens": 1024,
#   "seed": 42,
#   "stream": true,
#   "parallel_tool_calls": true,
#   "chat_template_kwargs": {
#     "enable_thinking": true
#   }
# }
# JSON

cat > payload.json <<JSON
{
  "model": "smart",
  "messages": [
    {
      "role": "user",
      "content": "Which number is larger, 9.11 or 9.8?"
    }
  ]
}
JSON


curl http://localhost:10000/anything/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "$accept_header" \
  -d @payload.json