#include <SDL3/SDL.h>
#include <SDL3/SDL_main.h>
#include <exception>
#include <iostream>
#include "game.h"
#include "graphics.h"

int main(int argc, char *argv[]) {
    (void)argc;
    (void)argv;

    try {
        Amethyst game;
        Graphics graphics;
        SDL_Event event;
        bool running = true;

        while (running) {
            while (SDL_PollEvent(&event)) {
                if (event.type == SDL_EVENT_QUIT) {
                    running = false;
                }
            }
            SDL_Delay(16);
        }
    } catch (const std::exception &error) {
        std::cerr << "Could not start the game: " << error.what() << '\n';
        return 1;
    }

    return 0;
}