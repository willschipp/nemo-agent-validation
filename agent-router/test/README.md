# Testing

## Simple Router Endpoint Test


### Bolt invocation through router

`"model": "nvidia/nemotron-3.5-bolt-e4b"`

```sh
stream=true
if [ "$stream" = true ]; then
    accept_header='Accept: text/event-stream'
else
    accept_header='Accept: application/json'
fi

cat > payload.json <<JSON
{
  "model": "smart",
  "messages": [
    {
      "role": "user",
      "content": "Which number is larger, 9.11 or 9.8?"
    }
  ],
  "temperature": 1,
  "top_p": 0.95,
  "max_tokens": 1024,
  "seed": 42,
  "stream": true,
  "parallel_tool_calls": true,
  "chat_template_kwargs": {
    "enable_thinking": true
  }
}
JSON

curl https://integrate.api.nvidia.com/v1/chat/completions \
  -H "Authorization: Bearer $NVIDIA_API_KEY" \
  -H "Content-Type: application/json" \
  -H "$accept_header" \
  -d @payload.json
```