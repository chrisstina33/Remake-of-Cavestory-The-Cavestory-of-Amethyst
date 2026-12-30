#ifndef GRAPHICS_H
#define GRAPHICS_H

#include <SDL3/SDL.h>

class Graphics{
        public:
            Graphics();
            ~Graphics();

        private:
            SDL_Window* _window;
            SDL_Renderer* _renderer;
};

#endif