
# THE CAVESTORY OF AMETHYST
## This repository contains 2 sections:
1. The scripts written in Luau, for the game I have created in Roblox Studio in order for some features to work
2. A remake of the cavestory game in C++, adapted and correlated to the game I have already created in Roblox Studio. This game is 2D, whilst the one in Roblox Studio is 3D and very simple.

## My work in this project

I want this project to be heavily related to the game I made in Roblox Studio, while learning how to build a 2D game in C++ and use object-oriented programming. The files below show the parts I have started and the ideas I want to develop further.

### C++ game and SDL3

- [`source/src/main.cpp`](source/src/main.cpp) — I made the program entry point, start the game and graphics objects, and listen for the SDL event that closes the window.
- [`source/src/game.cpp`](source/src/game.cpp) — I started the `Amethyst` game class, initialize SDL video, and declare the game-loop, drawing, and update functions that I want to build on.
- [`source/headers/game.h`](source/headers/game.h) — I declared the `Amethyst` class and its private game functions.
- [`source/src/graphics.cpp`](source/src/graphics.cpp) — I started the graphics class by creating a 640-by-480 SDL window and renderer, and cleaning them up when the object is destroyed.
- [`source/headers/graphics.h`](source/headers/graphics.h) — I declared the window and renderer that the graphics class uses.
- [`source/src/makefile.sh`](source/src/makefile.sh) — This is an empty placeholder for now; I have not added build commands to it.

### Roblox Studio scripts

- [`InventoryController.luau`](InventoryController.luau) — I added a custom inventory and hotbar script for handling tools, inventory visibility, and input.
- [`localscript.luau`](localscript.luau) — I set up the menu camera and return it to the normal camera when the game starts or the menu is removed.
- [`questHandler.luau`](questHandler.luau) — I added the caveman quest flow: collecting three amethyst eggs, showing quest messages, and giving the player a lantern.

### Build setup and notes

- [`CMakeLists.txt`](CMakeLists.txt) — I added a starting CMake setup to build the C++ files with SDL3 and copy the SDL3 runtime and local game data beside the executable.
- [`vcpkg.json`](vcpkg.json) — I listed SDL3 as the project dependency so vcpkg can provide the development files.
- [`.gitignore`](.gitignore) — I listed generated build files and local SDL and Cave Story downloads that I do not want Git to track.
- [`includes/CMake.md`](includes/CMake.md) — I wrote down how I can set up and run the Windows build with CMake and vcpkg.
- [`includes/SDL3-initialization.md`](includes/SDL3-initialization.md) — I explained why SDL3 uses specific subsystem flags instead of `SDL_INIT_EVERYTHING`, with links to the official documentation.
- [`includes/Container.md`](includes/Container.md) — I keep notes about the project folders, libraries, assets, and ideas for what to add next.
- [`Futurefeatures.md`](Futurefeatures.md) — I wrote down future ideas for the Amethyst Cave game, including the phone, inventory, lantern, and quest ending.
- [`questions.md`](questions.md) — This file is empty for now; I can use it for questions as I continue learning.

This is a work in progress. The game loop and drawing/update functions are still empty, and I want to keep building the project step by step.
