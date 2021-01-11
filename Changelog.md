## **BETA 0.4** (1/11/21)
* The directory created to store local files will now be created at `~/Library/Application Support/SKX` on macOS and `~/SKX` on Linux.  Windows continues to use `%APPDATA%\SKX`.
* Music/fairies audio now fades when the Game fades to/from black
* Fixed bug with centered text off by 8 pixels

## **BETA 0.3** (12/28/20)
* Switched all music to Ogg Vorbis format to save space
* Implemented `Bundle` class to represent the bundle of included
rooms and other baked configuration.  Gets compiled to XNB.
* Added vaporwave mode and the vaporwave heart item
* Controls to change room numbers in Doors and Magic mode now prompt for room number instead of incrementing/decrementing
* Fixed bug with parsing room number from json filenames
* Complete re-do on control handling in the editor;  `Command` objects are now created by the various EditorModes and the base class handles all input handling, as well as procedurally-generated editor help.  `Tidbit` is used to add help text to the help menu without a binding.

## **BETA 0.2** (12/12/20)
* Generalized `FireBreather` class
* Added `GameObject.OnWrapped()` to signal to GameObjects that they have overflowed the X or Y boundary of the level so that they can unload if necessary.
* Added `GameObject.NoWrap` which can be used by GameObjects to prevent automatic position remapping.

## **BETA 0.1** (12/2/20)
First externally released build.