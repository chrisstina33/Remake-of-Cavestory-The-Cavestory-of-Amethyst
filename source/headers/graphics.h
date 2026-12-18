#ifndef GRAPHICS_H
#define GRAPHICS_H

struct SDL_WINDOW;
struct SDL_RENDERER;

class Graphics{
        public:
            Graphics();
            ~Graphics();

        private:
            SDL_WINDOW* _window;
            SDL_RENDERER* _renderer;
};

#endif