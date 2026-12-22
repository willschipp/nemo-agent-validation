# Models

## Lightning

```sh
invoke_url='https://integrate.api.nvidia.com/v1/chat/completions'

payload=$(cat <<'JSON'
{
  "model": "nvidia/nemotron-3.5-lightning-30b-a3b",
  "messages": [{"role":"user","content":"Write a limerick about the wonders of GPU computing."}],
  "temperature": 1,
  "top_p": 0.95,
  "max_tokens": 16384,
  "reasoning_budget": 16384,
  "chat_template_kwargs": {"enable_thinking":true},
  "stream": true
}
JSON
)

curl -sS -N \
  --request POST \
  --url "$invoke_url" \
  --header "Authorization: Bearer $NVIDIA_API_KEY" \
  --header "Accept: application/json" \
  --header "Content-Type: application/json" \
  --data "$payload"
```


## Inkling

```sh
stream=true
if [ "$stream" = true ]; then
    accept_header='Accept: text/event-stream'
else
    accept_header='Accept: application/json'
fi

cat > payload.json <<JSON
{
  "model": "thinkingmachines/inkling-2-small",
  "messages": [
    {
      "role": "user",
      "content": "What is 7 plus 5?"
    }
  ],
  "temperature": 1,
  "top_p": 1,
  "max_tokens": 1024,
  "stream": true,
  "reasoning_effort": "high"
}
JSON

curl https://integrate.api.nvidia.com/v1/chat/completions \
  -H "Authorization: Bearer $NVIDIA_API_KEY" \
  -H "Content-Type: application/json" \
  -H "$accept_header" \
  -d @payload.json
```


## Bolt

```sh
stream=true
if [ "$stream" = true ]; then
    accept_header='Accept: text/event-stream'
else
    accept_header='Accept: application/json'
fi

cat > payload.json <<JSON
{
  "model": "nvidia/nemotron-3.5-bolt-e4b",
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
