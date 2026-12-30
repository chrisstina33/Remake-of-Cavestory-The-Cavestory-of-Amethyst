# Q&A about the project

1. How will you ensure the safety and efficiency of the game for the players?
I will use functions delta time for corect and fluid movements.
```bash
Formula: float delta_time=(currentTime-lastTime)/(float)SDLGetPerformanceFrequency();
Then update the positions of the sprite: new_position=old_position+(v*delta_time)
+SDL3 functions which are better for optimization
```

2. How will I figure out what to do without using AI?
I provoke myself to *think* how every thing works and proceed to write down all the problems and questions I have for the given problem. It's not enough just to know what a function does if I don't know how to use it in coding.

3. How is this related to my Roblox Game?
Well, since I wanted to make something of my own but still wanted to use some references and tutorials from other programmers, I tried to associate this game about a cave(story) with the one I have created in Roblox Studio. I am aware of the fact that it's not the same thing, but it's very lovely that I get to combine all the work I have done all into one and correlating things as a teenager. Because I am trying to adapt to new situations and problems, looking through things I have worked on makes me feel more motivated to do something new, since Roblox Studio is not that complicated as one-compound. 

All in a nutshell, it's just the theme that makes these games have something in common, and I just wanted to point it out, since it's important for me.

4. Do you use the same algorithmic logic in C++ as you do in highschool?
Yes, certainly. It might seem weird at first to presume that there is already a video, for instance, when I try to initialise everything using SDL3 functions, and if there is then there is an error. But, it actually makes a lot of sense, cause if there is no video, then we can create our screen/window, and it will load. Let's see a simple algorithm:
```bash
bool ok=0
//algorithm for what we wanna find
if(!ok)
cout<<"Impossible to execute. Fatal error";
```
