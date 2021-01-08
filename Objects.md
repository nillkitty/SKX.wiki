#### Object Placements
**Object placements** define the initial object placements in the room.
When the level begins, the engine uses these `ObjectPlacement` definitions to instantiate
the actual `GameObject` subclasses which are used in actual gameplay (which are loaded in `Level.Objects` rather than `Layout.Objects` where the placements are).

Each object placement has a position, direction, speed, and some other miscellaneous flags.   See the [Objects Reference](Objects) for more information on possible combinations.

Enemies which are initially placed in the level are configured as object placements while enemies that spawn dynamically are configured as Spawns (see below).
