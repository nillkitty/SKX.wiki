Every audio asset in SKX is either a `Sound` or a `MultitrackSound` (which inherits from `Sound`).

Sounds receive the following commands from the game engine:
* Play - Start playing if stopped, resume playing if paused, re-start if playing
* Pause - Pause and keep position
* Stop - Stop and reset position
* Interrupt - Interrupt all other sounds by playing this one
* Interrupted - Another sound is interrupting this one

Most of the sounds in SKX are basic sounds (single track, single phase) and merely play their associated audio clip as directed.

**MultitrackSounds** however add a few additional features:
* They are comprised of one or more **Tracks** which play in parallel.  Pausing, playing, etc. all control the tracks in tandem. 

* They can be **chained** so that when one arrangement finishes the next (a separate `MultitrackSound`) not only begins automatically, but is then subject to commands sent to the original.

* They can be assigned a **MixPlan**, a set of delegates used to determine the tracks' volume and panning on any given game tic,  thus creating immersive dynamic audio effects where the various tracks of a multi-track sound can shift or fade in/out depending on game play elements such as Dana's position in the world.   This is exposed to level builders via the `Layout.AudioEffect` property. 

