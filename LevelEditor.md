The Level Editor is invoked by pressing F11 when Debug Mode is active.   By default,  the layout of the current room is reloaded from disk,  but you can hold down shift to use the current layout (including any modifications made by Dana/enemies).   Press F11 again once in the editor to resume gameplay.   Pressing Shift+F11 while in the editor will start the room from the beginning,  including the titlecard and intro animations.

When a new room is loaded, the level layout (and thus all of the room's initial properties) are loaded from the game's embedded asset store,  however if a file named `room_xxx.json` exists in the current directory (where `xxx` is a room number,  optionally followed by `p` for Classic+ mode or `x` for SKX mode),  it is loaded instead of the embedded room layout.

Modified levels can be saved to the appropriate JSON file (in the current directory) by pressing F3.   Pressing Shift+F3 deletes this file (and thus reverts the room back to the stock layout included with the game).

## **Level Editor Modes**
The current mode is shown in the HUD at the top-left.   A description of these modes and the mode-specific controls is below.

| Key Binding | Mode | Description |
|--|--|--|
| L | Layout Mode | Used to edit blocks in the level layout
| B | Background Mode | Used to edit tiles in the room's background
| O | Object Mode | Used to edit the room's initial object placements
| K | Keys Mode | Used to link keys with doors
| D | Doors Mode | Used to edit destinations and other properties of doors 
| S | Spawns Mode | Used to edit the location and behavior of dynamic spawns (mirrors)
| M | Magic Mode | Used to edit room-specific magic triggers (like the original used in the Princess, Solomon, Page of Time, and Page of Space rooms)
| C | Camera Mode | Used to edit dynamic camera boundaries for large levels

## **Controls for all Modes**
The following controls work in all level editor modes:

| Key Binding | Description |
|--|--|
| F1 | Reset level and layout to the one on disk
| F3 | Save level to disk as `room_xxxy.json`
| Shift+F3 | Delete the level file on disk (restores the room to its stock layout)
| F4 | Room swap (prompts for room to swap with)
| Shift+F4 | Save as... (prompts for room number to save to)
| Ctrl+F4 | Copy room to... (prompts for story ID and room number to save to)
| F9 / Shift+F9 | Cycles through the **shrine** for the current room
| F7 | Increase room width by 1 column
| Shift+F7 | Decrease room width by 1 column
| F8 | Increase room height by 1 row
| Shift+F8 | Decrease room height by 1 row
| F10 | Lock camera (Camera is automatically locked for levels that are 17x14 or smaller)
| Shift+F10 | Unlock camera
| F11 | Resume gameplay (including changes made in the editor)
| Shift+F11 | Resume gameplay from disk (including title screen and intro animation)
| F12 | Next room (by number)
| Shift+F12 | Previous room (by number)
| Backspace | | Delete everything
| , | | Toggle mouse coordinate display

## **Layout Mode**
Level mode is used to edit the grid cells that make up a room.   Each cell in the room can be empty or contain an item (cell type), and also has a modifier:
* **Normal** - Used for empty space, regular tan and gray blocks, and items that are visible for Dana to grab
* **Covered** - Used when an item is inside of a tan block.  If Dana breaks the block the item will become visible (Normal), unless Dana hits the block from below in which case the block will become Cracked.
* **Cracked** - The item is inside of a cracked tan block.   Dana can usually hit the block again from below to completely break the block (unless the item is a "hard" item like a key, door, mirror, bat, etc.)
* **Hidden** - The item is hidden and is treated as empty space unless Dana creates a block in this cell (in which case it turns into a Covered block,  and can then be broken to reveal the previously hidden item).
* **Frozen** - The item is encased in ice and must be freed into its Normal state with fire.

| Key | Mouse | Action |
|--|--|--|
| '/" | Mouse Wheel | Scroll through selected cell type
| Space | Middle Click | Cycle through cell modifiers (Normal, Covered, Cracked, Hidden, Frozen)
|  | Left Click | Draw selected cell type to the clicked location 
|  | Right Click | Pick up (like a dropper tool) the type of the clicked cell and set that as the selected cell type and modifier
| | Ctrl+Left Click | Fill a rectangle with the selected item (from the last clicked position to the position of the ctrl+click)
| ` (Tilde) | | Pulls open the cell picker
| / | | Select dynamic audio effect
| . | | Select music for level
| Ctrl+Shift+F | | Find all instances (in all rooms in the story) of the selected item
| Ctrl+Shift+N | | Go to the next room (sequentially) that contains the selected item
| N | | Edit optional room name
| P | | Toggle Dana/Adam character selection
| m/M | | Change music selection
| e/E | | Change music audio effect
| x/X | | Increase/decrease level width
| z/Z | | Increase/decrease level height
| Ctrl+Shift+R | | Reset level size to 17x14
| Ctrl+8 | | Edit "Thank you" text line A
| Ctrl+9 | | Edit "Thank you" text line A
| Ctrl+0 | | Edit "Thank you" text line A
| Bksp | | Clear layout and all objects



## **Background Mode**
The Background Mode is used to modify the tiles that make up the background.   In the original (NES), the background was made up of a single tile that was tiled throughout the entire room,  plus an optional "motif" that was selected based on the current room's "shrine".   In SKX, the background can be made of any combination of tiles.

| Key | Mouse | Action |
|--|--|--|
| '/" | Mouse Wheel | Scroll through selected tile
| Space | Middle Click | Paste the current shrine's motif graphic at the current mouse position
|  | Left Click | Draw selected tile to the clicked location 
|  | Ctrl+Left Click | Fill a rectangle with the selected tile (from the last clicked position to the position of the ctrl+click)
|  | Right Click | Pick up (like a dropper tool) the tile of the clicked cell and set that as the selected tile
| ` (Tilde) | | Pulls open the tile picker
|   | Ctrl+Mouse Wheel | Changes the room's background color via list of presets
|   | Shift+Mouse Wheel | Changes R component of background color
|   | Ctrl+Shift+Mouse Wheel | Changes G component of background color
|   | Alt+Shift+Mouse Wheel | Changes B component of background color
| F | | Fills the entire room with the currently selected tile
| T | | Cycles the selected tile through the 3 "normal" tiles used in the original NES game (bricks, blocks, and stucco)

## **Object Mode**
Object mode is used to edit the initial placement of objects in the level (where everything starts off).

| Key | Mouse | Action |
|--|--|--|
|  | Left Click | Select an object
|  | Left Drag | Move an object
|  | Right Click | Deletes an object (if clicked on an object) or creates a new object (if clicked in empty space)
|  | Ctrl+Left Click | Set Dana's starting position 
|  | Shift+Left Click | Set Adam's starting position (add ctrl for both chars)
|  | Ctrl+Middle Click | Toggle Dana's direction
|  | Shift+Middle Click | Toggle Adam's direction  (add ctrl for both chars)
| Space | Middle Click | Toggles or cycles through the object's **direction**.  Some objects only have Left/Right directions,  others have Up/Down/Left/Right as valid directions.
| '/" | Mouse Wheel | Change the selected object's object **type**
| Shift+1/2/3/4 | | Change **speed** of selected spawn list item
| Shift+5/6/7/8 | | Change **direction** of selected spawn list item to up/down/left/right (where supported)
| Shift+0 | | Change **direction** of to none (where supported)
| S | | Toggle **speed** of selected spawn list item
| F | | Change **drop fairy** flag of selected spawn list item
| K | | Change **drop key** flag of selected spawn list item
| C | | Change **clockwise** flag of selected spawn list item (Sparkies only)
| A | | Change **alternate graphics** flag of selected spawn list item

## **Keys Mode**
Keys mode is used to link keys to doors.   Place keys and doors using layout mode first.
* Without any configuration,  a key will open every door in a room.
* Keys can be lined to one or more doors.
* When a room has multiple keys,  if every door that a key would have opened has already been opened,  the key will disappear.

| Key | Mouse | Action |
|--|--|--|
|  | Left Click on Key | Selects a key
|  | Left Click on Door | Toggles the selected key's link to that door
|  | Right Click on Key | Deletes all key links

## **Doors Mode**
Doors mode is used to configure door exits.  Place doors using layout mode first.

If a door is not configured, the following default logic is used when Dana enters the door:
* If Dana found a Golden Wing item in the current room,  Dana will be taken to the room defined by the current room's **Gold Wing Room** property.
* If Dana found a shrine (constellation symbol) in the current room,  Dana will be taken to the Game's **General Hidden** room (and then back to the current room's **Next Room** after that room is completed).
* If the door is a normal door,  Dana will be taken to the current room's **Next Room** property.
* If the door is a dark door,  Dana will be taken to the current room's **Next Secret Room** property.

Configured doors can have one of three exit types:
* Go to a specific room number.
* Go to a specific room number and start at a specific location.
* Warp to a specific location in the current room  (blue doors).

| Key | Mouse | Action |
|--|--|--|
|  | Left Click on Door | Selects a door
|  | Right Click on Door | Deletes door configuration
| Space | Middle Click | Toggle selected door's exit type
| x/X | | Adjust target X position +/- 
| z/X | | Adjust target Y position +/-
| q/Q | | Adjust next room number
| w/W | | Adjust golden wing room number
| e/E | | Adjust secret room number (used by dark doors or 'secret exit' spells)
| N | | Toggle room number sign above door
| F | | Toggle "fast stars" for exit  (alternate exit and intro animations)

## **Spawns Mode**

Spawns mode is used to configure the automatic enemy spawns (which typically occur from a Mirror of Camirror,  but don't really have to).

Each spawn point has a list of 1 or more items which will spawn (in the order listed) from that spawn point.   Use `[` and `]` to select which item in the list is being configured -- most of the same controls used in **Objects mode** applies to selected spawn list items.

Just like in the NES version,  each spawn point has two sets of flags (32-bit bitmasks) that dictate how often an enemy is spawned from that spawnpoint.  **Phase 1** timing is used as soon as a level begins, and **Phase 2** timing is used once Phase 1 ends, and is looped for the remainder of the level.   Timings restart after a player dies.  In the editor,  timings are indicated by the red and green dots and can be toggled by clicking on each dot (or using the 9/0 keys as noted below).

Each spawn point also has a **TTL** (time to live) which determines how long certain enemies (Demonheads and Salamanders) from that spawn point will live for until they disappear.

| Key | Mouse | Action |
|--|--|--|
|  | Left Click on Spawn | **Selects** a spawn point
|  | Right Click on Spawn | **Deletes** spawn point
|  | Right Click on Empty | **Creates** a spawn point
| + | | **Adds** an enemy to the end of the spawn list
| - | | **Removes** last enemy from the spawn list
| [ | | **Previous item** in the spawn list 
| ] | | **Next item** in the spawn list
| Space | Middle Click | Change **direction** of selected spawn list item
| '/" | Mouse Wheel | Cycle **type** of selected spawn list item 
| Shift+1/2/3/4 | | Change **speed** of selected spawn list item
| Shift+5/6/7/8 | | Change **direction** of selected spawn list item to up/down/left/right (where supported)
| Shift+0 | | Change **direction** of to none (where supported)
| S | | Toggle **speed** of selected spawn list item
| F | | Change **drop fairy** flag of selected spawn list item
| K | | Change **drop key** flag of selected spawn list item
| C | | Change **clockwise** flag of selected spawn list item (Sparkies only)
| A | | Change **alternate graphics** flag of selected spawn list item
| z/Z | | Increase/decrease the **TTL** for spawn point
| 0 | | Clears all **timing** bits
| 1-8 | | Sets various **timing** bits presets
| m/M | | Increase/decrease max instances
| R | | Change droplet drop rate
| Shift+C | | Change droplet chance
| Y | | Change droplet type

## **Camera Mode**

Camera mode is used to configure camera properties and dynamic resize routines.

When the level is larger than the screen, the camera is always in one of three modes:
* Locked -- It doesn't move
* Unlocked -- It moves to follow Dana
* LockedUntilNear -- The camera's locked but will unlock if Dana begins to move off the screen

When the camera is unlocked, **CameraBounds** determines how far the camera can scroll before
stopping.  By default CameraBounds is the same as the level bounds minus 8 pixels on the left and
right sides

Resize routines can be added to update the CameraBounds based on where Dana is located.  Any time Dana enters
one of the resize routine's trigger areas,  the associated boundaries will be set.  You should avoid overlapping
resize trigger areas.

| Key | Mouse | Action |
|--|--|--|
|  | Left Click | Sets rectangle top-left
|  | Right Click | Sets rectangle bottom-right
| '/" | Mouse Wheel | Select routine to edit
| Space | Middle Click | Toggle between editing routine trigger and routine bounds
| P | | Select initial camera mode
| B | | Set default camera bounds to entire level size 
| + | | Add new resize routine
| - | | Delete selected resize routine

## **Magic Mode**
Magic mode is used to configure location specific triggers ([**Spells**](Spells)) that account for a lot of gameplay logic that was hard-coded into the original NES game.

Controls used in Magic mode:

| Key | Mouse | Action |
|--|--|--|
|  | Left Click on Spell | **Selects** a spell
|  | Right Click on Spell | **Deletes** spell
|  | Right Click on Empty | **Creates** a spell
| Space | Middle Click | Change **type** of selected spell
| '/" | Mouse Wheel | Change **action** of selected spell
| q/Q |  | Adjust required inventory room number
| w | | Set required inventory cell type (opens cell picker)
| e/E | | Adjust required spell room number
| r/R | | Adjust required spell ID
| z/Z | | Adjust requirement count

Controls for action **Change Cell**:

| Key | Mouse | Action |
|--|--|--|
|  | Ctrl+Left Click | Set target cell location
| | Ctrl+Right Click | "Pick up" (like a dropper tool) the type and modifier to change the target cell to (the cell that's clicked can be changed once the information is picked up)
| A | | Toggle "animate" flag

Controls for action **Spawn Object**:

| Key | Mouse | Action |
|--|--|--|
|  | Ctrl+Left Click | Set target spawn point

Controls for action **Random Cell**:

| Key | Mouse | Action |
|--|--|--|
|  | Ctrl+Left Click | Set target cell location
|  | Ctrl+Right Click | "Pick up" (like a dropper tool) the type of a cell to add to the "random list"
| - (minus) |  | Removes the last item from the "random list"


## Making a large scale room

In order to create a room larger than 17x14, follow these steps:

1. In **Level Mode**, Use `X/Z` to increase or `Shift+X/Z` to decrease the layout size. 
2. Press `F10` to unlock the camera.
3. Press `F2` to turn off default level borders.
4. Build out the borders you need (if any)
5. Press `Ctrl+C` to enter **Camera Mode**
6. If you want the entire level to be visible at first, press `B` to set the camera bounds to the level size and you're done (don't forget to save with `F3`).
7. Otherwise, press + to create a dynamic resize definition
8. Middle mouse click until you're in **Trigger** mode, and then draw a rectangle around where Dana starts (left click sets the top/left, right click sets the bottom/right).  
9. Middle mouse click to go into **Bounds** mode, and then draw a rectangle to define the initial camera bounds (where the camera is allowed to go).  If you draw a rectangle smaller than the camera size it will attempt to adjust it for you.
10. Repeat steps 7-8 to define other trigger areas (when the camera shifts) and the bounds that the camera should shift to.   Do not overlap trigger areas if possible for best results.
11. If needed the initial camera position (where it starts before it pans to follow Dana) can be set with `P`.
12. `F3` to save and `Shift+F11` to start the level from the title card.  Adjust, rinse, repeat.