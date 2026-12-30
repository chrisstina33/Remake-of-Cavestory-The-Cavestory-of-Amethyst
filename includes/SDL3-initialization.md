# Initializing SDL3 without `SDL_INIT_EVERYTHING`

SDL3 still lets an application initialize multiple SDL subsystems at startup. What it does not provide is the SDL2-style `SDL_INIT_EVERYTHING` shortcut. Instead, choose the subsystems the application actually uses and combine their flags with the bitwise OR operator (`|`).

For a game that currently creates a window, video is enough:

```cpp
if (!SDL_Init(SDL_INIT_VIDEO)) {
    throw std::runtime_error(SDL_GetError());
}
```

If the game later adds sound and gamepad input, initialize those too:

```cpp
const SDL_InitFlags requiredSubsystems =
    SDL_INIT_VIDEO | SDL_INIT_AUDIO | SDL_INIT_GAMEPAD;

if (!SDL_Init(requiredSubsystems)) {
    throw std::runtime_error(SDL_GetError());
}
```

`SDL_Init` returns `true` when initialization succeeds and `false` when it fails. On failure, `SDL_GetError()` provides SDL's error message. Include `<SDL3/SDL.h>` and `<stdexcept>` for the examples above.

## Choosing the flags

| Flag | Use it when the application needs |
| --- | --- |
| `SDL_INIT_VIDEO` | Windows, displays, or rendering |
| `SDL_INIT_AUDIO` | Audio playback or recording |
| `SDL_INIT_GAMEPAD` | Game controllers through SDL's gamepad API |
| `SDL_INIT_JOYSTICK` | Joystick access without using the gamepad API |
| `SDL_INIT_HAPTIC` | Force-feedback devices |
| `SDL_INIT_SENSOR` | Sensor devices |
| `SDL_INIT_CAMERA` | Camera devices |
| `SDL_INIT_EVENTS` | SDL events directly, without another subsystem that initializes them |

Some flags imply other initialization: video, audio, joystick, sensor, and camera initialize events; gamepad initializes joystick. SDL's documentation lists the current flags and their relationships.

## Why initialize only what you use?

“Initialize everything” should mean “initialize every subsystem this game needs,” not “turn on every subsystem whether the game uses it or not.” Explicit flags make the game's requirements clear, avoid unnecessary initialization, and do not rely on a fixed list that could become incomplete if SDL adds a subsystem later.

For the current project, which is creating a game window, keep:

```cpp
SDL_Init(SDL_INIT_VIDEO);
```

Add more flags as you add those features. Initialize SDL on the main thread. When the application is finished and its SDL resources have been destroyed, call `SDL_Quit()` to clean up initialized subsystems.

## Official SDL3 documentation

- [SDL3 migration guide](https://wiki.libsdl.org/SDL3/README-migration)
- [`SDL_Init`](https://wiki.libsdl.org/SDL3/SDL_Init)
- [`SDL_InitFlags`](https://wiki.libsdl.org/SDL3/SDL_InitFlags)
- [`SDL_Quit`](https://wiki.libsdl.org/SDL3/SDL_Quit)
