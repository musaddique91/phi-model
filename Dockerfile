FROM ghcr.io/ggerganov/llama.cpp:server

# ARG for model filename
ARG MODEL_FILE=microsoft_Phi-4-mini-instruct-Q4_K_M.gguf

# Create /models folder in the container
RUN mkdir -p /models

# Copy the model into /models inside container
COPY ./models/${MODEL_FILE} /models/model.gguf

EXPOSE 8080

CMD ["-m", "/models/model.gguf", "-c", "4096", "--port", "8080", "--host", "0.0.0.0"]
