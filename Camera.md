Rooms `17x14` and smaller always have a fixed viewport which mimics the original NES screen layout.

When a room is larger than this,  the room's `CameraMode` determines how the camera initially behaves (inspired by SMB3):
* **Locked** - The camera doesn't move unless a Resize routine runs
* **LockedUntilNear** - The camera is locked unless Dana starts go wander off-screen
* **Unlocked** - The camera follows Dana freely

The particulars of the camera (inspired by the Sonic 1-2-3 camera code) are:
* The `CameraStart` property determines where the camera initially starts.
* The `CameraBounds` property determines the camera boundaries (beyond which the camera will not pan and Dana will go off-screen).  
* If the `CameraBounds` changes at run-time, the camera will pan over to be within bounds, if necessary.
* Resize routines (or **resizes**) define trigger areas in the level which cause the `CameraBounds` to change when Dana reaches one.  Each resize is simply a pair of rectangles -- the **trigger** rectangle and the **target** rectangle.  If Dana enters the trigger area, the target area becomes the new camera boundaries.   It is not recommended that trigger rectangles overlap in a given room (though target rectangles can and probably need to).
