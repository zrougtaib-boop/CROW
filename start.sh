#!/bin/bash
cd /app/llama.cpp
./build/bin/llama-server -m /app/model/qwen2.5-1.5b-instruct-q5_0.gguf --port 7860 --alias "CROW" --chat-template "$(cat /app/crow_template.txt)" --host 0.0.0.0
