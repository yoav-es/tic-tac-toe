# Tic-Tac-Toe – C++ game

[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
![C++17](https://img.shields.io/badge/C++17-00599C?logo=cplusplus&logoColor=white)
![CMake](https://img.shields.io/badge/CMake-064F8C?logo=cmake&logoColor=white)

A simple command-line Tic-Tac-Toe game implemented in modern C++17.  
It supports repeated play, score tracking, and clear board rendering with colored output for players.

---

## Project structure

```
src/
  main.cpp          # game loop, turn order, score tracking
  utils.cpp         # board display, input handling, win detection
include/
  utils.hpp         # declarations and inline helpers for board checks
CMakeLists.txt      # CMake build
Dockerfile          # build and run in a container
.github/workflows/
  ci.yml            # builds on Linux, Windows and macOS on every push
  build.yml         # the shared cross-platform build
  release.yml       # tagged releases with downloadable binaries
```

---

## Features

- **Interactive gameplay:** Command-line interface with turn prompts.
- **Colored output:** X in red, O in blue for easy readability.
- **Input validation:** Safe parsing and rejection of invalid or occupied moves.
- **Win detection:** Rows, columns, main diagonal, and anti-diagonal checks.
- **Tie handling:** Declares a tie when the board is full.
- **Score tracking:** Accumulates wins across repeated rounds.
- **Starting player:** Randomized selection between X and O.

---
## Downloads

Grab the latest precompiled binaries here:

- [Windows](https://github.com/yoav-es/tic-tac-toe/releases/latest/download/tictactoe-windows.exe)
- [Linux](https://github.com/yoav-es/tic-tac-toe/releases/latest/download/tictactoe-linux)
- [macOS](https://github.com/yoav-es/tic-tac-toe/releases/latest/download/tictactoe-macos)

---

## Build and run

### With CMake

```bash
cmake -B build -S .
cmake --build build
./build/tictactoe          # Windows with Visual Studio: build\Debug\tictactoe.exe
```

### With g++ directly

```bash
g++ -std=c++17 src/main.cpp src/utils.cpp -I include -o tictactoe
./tictactoe
```

### With Docker

```bash
docker build -t tictactoe .
docker run -it --rm tictactoe
```

Enter moves as `row column`, for example `1 1` for the centre.

---

## GitHub Actions

- **CI (ci.yml):** runs the build below on every push and pull request.
- **Build workflow (build.yml):** Compiles the project on Linux, Windows, and macOS with CMake and uploads platform-specific artifacts.
- **Release workflow (release.yml):** Triggers on version tags (v*) and publishes a GitHub Release with bundled artifacts.

---

## License

This project is licensed under the MIT License. See the LICENSE file for details.
