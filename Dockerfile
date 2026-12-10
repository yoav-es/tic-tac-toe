# Build and run the game in a container:
#   docker build -t tictactoe .
#   docker run -it --rm tictactoe

FROM alpine:3.22

RUN apk add --no-cache build-base cmake

WORKDIR /app
COPY . .

RUN cmake -B build -S . -DCMAKE_BUILD_TYPE=Release && cmake --build build

CMD ["./build/tictactoe"]
