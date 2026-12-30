#include <SDL3/SDL.h>
#include "graphics.h"
#include <stdexcept>

//Constructor -> a new opening window
Graphics::Graphics() : _window(nullptr), _renderer(nullptr) {
    if (!SDL_CreateWindowAndRenderer(
            "Cavestory of Amethyst", 640, 480, 0, &_window, &_renderer)) {
        SDL_DestroyRenderer(_renderer);
        SDL_DestroyWindow(_window);
        throw std::runtime_error(SDL_GetError());
    }
}
//Deconstructor -> closing the window
Graphics::~Graphics(){
    SDL_DestroyRenderer(_renderer);
    SDL_DestroyWindow(_window);
}