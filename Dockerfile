FROM python:3.11-slim

RUN apt-get update && apt-get install -y build-essential cmake git

WORKDIR /app
RUN git clone https://github.com/ggerganov/llama.cpp
WORKDIR /app/llama.cpp
RUN cmake -B build && cmake --build build --config Release -j4

COPY crow_template.txt /app/crow_template.txt
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

CMD ["/app/start.sh"]
