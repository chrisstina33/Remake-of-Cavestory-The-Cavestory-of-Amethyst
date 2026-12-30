#include <SDL3/SDL.h>
#include <stdexcept>
//header files
#include "game.h" 
#include "graphics.h"
#include <algorithm> //so we can use min,max functions
#include <cmath>
using namespace std;

/* Game class where we have the information we can loop thru */
// Initialize the SDL subsystems this game uses.
Amethyst::Amethyst(){
    // SDL_Init returns true when SDL successfully starts the requested subsystem(s).
    if (!SDL_Init(SDL_INIT_VIDEO)) { 
        //The ! flips false to true, so this block runs only when initialization fails.
        //Throwing reports the failure and stops this object's construction.
        throw std::runtime_error(SDL_GetError());
    }

    gameLoop(); //we don't need a pointer to call this function, since it's private
}

Amethyst::~Amethyst(){
    //Called when this Amethyst object is destroyed; this shuts SDL down.
    //It does not switch the game to another screen.
    SDL_Quit();
}


/*===================FUNCTIONS FROM THE AMETHYST CLASS (private)======================================*/
void Amethyst::gameLoop(){

}

void Amethyst::draw(Graphics &graphics){

}

void Amethyst::update(float elapsedTime){

}
/*===========================================================================================================*/