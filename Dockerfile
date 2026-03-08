FROM node:20-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash git ca-certificates curl \
  && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code

WORKDIR /workspace
CMD ["bash"]
