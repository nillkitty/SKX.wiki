Debug mode is very helpful during development and gives the developer control over a number of settings that aide in game code development.
Activate debug mode by typing the letters "DEBUG" during the pause menu or use the "/d" command line argument.

## Debug HUD
Once Debug Mode is active,  the following items will appear in the game's HUD:
* X and Y position of the selected object (defaults to Dana)
* X and Y velocity of the selected object (defaults to Dana)
* FPS based on the elapsed duration of the previous game tick
* Development variables A/B/C/D
* Status of Dana:
   * J - Jumping flag
   * F - Falling flag
   * O - On Floor flag
   * C - Crouching flag
   * U/D/L/R - Dana's collision detection in the up/down/left/right directions

## Debug Controls

**Warping**

Ctrl+Click anywhere in the level while debug mode is active to warp Dana to that position.

**Debug Actions**

The following additional key bindings will be active whenever the debug HUD is shown:

| Key | Unmodified Action | Action with Shift | Action with Ctrl
|--|--|--|--|
| F1 | Restart level | Restart game | Record Demo
| F2 | Increase life |  | Stop Demo Record
| F3 | Unlock camera | Lock camera | Play Demo for this room
| F4 | Switch story |  | 
| F5 | Open all doors | Set Life to 2200 | Next room
| F6 | Turn off debug mode |  | Toggle scale (+Shift for full screen)
| F7 | Pause game  | | [Ctrl+Shift] Go to ending sequence
| F8 | Hold to run while paused | | Display GDV
| F9 | Single step paused game frame by frame |
| F10 | Toggle collision view | Toggle selected game object for collision | Switch character
| F11 | Enter level editor (resets layout) | Enter level editor (preserves layout) | Go to Level Select
| F12 | Kill Dana | Time Over |
| + | Vapor mode on | Vapor mode off | 
| H | Debug Var A + | Debug Var A - | 
| I | Debug Var B + | Debug Var B - | 
| O | Debug Var C + | Debug Var C - | 
| P | Debug Var D + | Debug Var D - | 
| M | Toggle music info | Toggle magic info | 
| V | Toggle inventory info | |
| S | Toggle spells info | |
| R | Toggle routine counters on objects | |
| T | Toggle timers on objects | |
| B | Toggle hit boxes | Toggle hurt boxes |
| Y | Save Game Dev Variables | |

## Collision View
Press F10 to toggle **Collision View**.   When collision view is active,  the following additional information is drawn to the gameplay area:
* White rectangles representing game objects' hitboxes (collision area) (turn on with B key)
* A Yellow rectangle shows the hitbox of the game object currently selected for collision view
* Red rectangles representing game objects' hurtboxes (pain/damage area) (turn on with Shift+B)
* White number indicating the game objects' routine counter (turn on with R key)
* Wallhugger objects (Sparkies, Dana's fireballs, etc.) will show the current travel direction (U/D/L/R) as well as the direction in which they are hugging a wall (U/D/L/R). 
* Cyan dots indicating collision sensors
* Internal timer values (turn on with T key)
* Music tracker debug info (turn on with M key)

You can press Shift+F10 to cycle through the active game objects,  which displays their properties in the HUD.

Additionally,  the selected collision view object (which can be selected by using Shift+F10 to cycle through the active game objects) will replace the X/Y position and velocity displays in the HUD,  and the blocks the current object is colliding with will be tinted based on the sensor they are colliding with:

| Collision Sensor | Color |
|--|--|
| Left Center | Maroon |
| Left Upper | Pink | 
| Left Lower | Red |
| Right Center | Dark Blue |
| Right Upper | Light Blue |
| Right Lower | Blue |
| Down Center | Dark Green |
| Down Left | Light Green |
| Down Right | Green |
| Up Center | Orange | 
| Up Left | Gold |
| Up Right | Yellow |
| Object Center | Gray |

**Debug Variables** refer to four general purpose integer variables (`Game.DevA` through `Game.DevD`) that can be used during development of the game code to tweak parameters in real time without recompiling and restarting the game.    If `Y` is pressed, the contents of the variables is saved to `dev.json` and if this file exists at startup,  the contents of the variables are automatically loaded from this file.  If the file is not present,  the variables all default to zero.

## Auto-Start
You can enable auto-start using the `/d` command line argument.  Instead of
starting at the title screen, the game will load a no-save game in Plus mode
on room 1 and skip the intro and title sequences.  You can negate the effect of
auto-start by holding the left shift key.