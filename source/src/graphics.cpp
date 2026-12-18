#include <SDL3/SDL.h>
#include "graphics.h"

//Constructor -> a new opening window
Graphics::Graphics(){
    SDL_CreateWindowAndRenderer(640,480,0,&_window,&_renderer);
    SDL_SetWindowTitle(title, "Cavestory of Amethyst");
}
//Deconstructor -> closing the window
Graphics::~Graphics(){
    SDL_DestroyWindow(_window);
}