#ifndef GAME_H //if not define=ifndef
#define GAME_H

class Graphics;

//OOP - declarating a class for our game components in order to create the window/screen in the beginning
class Amethyst {
public:
    Amethyst();
    ~Amethyst();

private:
    void gameLoop();
    void draw(Graphics &graphics);
    void update(float elapsedTime);
};

#endif