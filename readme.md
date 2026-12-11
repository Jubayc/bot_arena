# Bot Arena

Bot Arena is a proof of concept developed during my third year of Computer Science studies.

The project automates the integration of C++ bots into an existing game arena, from source code submission to compilation, tournament execution, and player ranking through a simple web interface.

## Features

- Upload C++ bots (`.h` and `.cpp` files).
- Automatic integration of bots into the game engine.
- Dynamic modification of C++ source files and CMake configuration.
- Automated compilation and tournament execution.
- Automatic leaderboard generation.
- Administration interface and arena reset.

## Technical Implementation

The core of the project is an automation pipeline built with **Bash and AWK**.

Six dedicated AWK scripts perform source code transformations to integrate new bots without manual intervention:

- Managing C++ namespaces to avoid naming conflicts.
- Modifying source and header files.
- Registering and instantiating new players.
- Updating CMake configuration.
- Updating the tournament participant list.

Bash orchestrates the integration, compilation, tournament execution, and result processing.

AWK is also used to parse tournament logs, aggregate victories, and generate a sorted leaderboard.

## Workflow

1. Submit a C++ bot through the web interface.
2. Store the submitted files using PHP.
3. Integrate the bot using Bash and AWK.
4. Compile the updated project using CMake and Make.
5. Execute the tournament.
6. Process tournament results using AWK.
7. Display the leaderboard on the website.

## Technologies

| Technology | Purpose |
|---|---|
| Bash | Automation and process orchestration |
| GNU AWK | Source code transformation and data processing |
| C++14 | Game engine and bot interface |
| CMake & Make | Build automation |
| PHP | Backend and process execution |
| HTML, CSS, JavaScript | Web interface |

## Project Status

This project is an academic proof of concept focused on scripting, automation, and software integration rather than web design.

It is intended for local use with trusted bots. Repeated integration requires resetting the arena to avoid duplicate code generation. Build portability, error handling, and security remain areas for improvement before production deployment.
