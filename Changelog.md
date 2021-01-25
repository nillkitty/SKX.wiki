## **BETA 0.10** (1/25/21)
* Fixed bug where Classic mode Game Over cheat returned to room "29" (41) instead of room "41" (0x41).
* Fixed bug in breaking a cracked block


## **BETA 0.9** (1/21/21)
* Moved the Options.AutoStart boolean to a command line argument (/s)
* Added command line argument '/d' to force debug mode on 
* Debug mode no longer hard-coded on
* Demo mode no longer plays level music
* Increased Goblin's hitbox slightly as fireballs on ceilings were not colliding as they should
* Plus mode: Adam and Dana no longer share lives
* Plus mode: Adam and Dana's lives both appear on title screen
* Plus mode: Press Fireball button to exchange lives on title screen
* Added sound effect to moving the menu cursor
* Removed the "hybrid fireball jar" and "time and money" items
* Added the Snowball Jar and Super Snowball jar.  Snowballs are like
fireballs but can cling to frozen blocks and also will reveal any hidden
items they fly past.
* Adam can crack and possibly destroy blocks directly below him by holding the **Crouch** button while hitting the ground.
* Added the Green and Dark Blue Burns enemies.  Dana is immune to the Green Burns, and Adam is immune to the Dark Blue Burns.  These can be used to create character-specific areas.
* Fixed a bug in which Room 36 was missing from the Plus story.
* Wrote a batch script to (re-)generate and slice the tile art for the wiki automatically from the internal atlas
* Dana and Adam's starting position is now stored separately
* Dana and Adam's starting direction is now stored/editable
* Added Ash blocks, black blocks that Dana can break,  which also break all adjacent ash blocks at the same time
* Fixed a bug where some doors would be open even before Dana opened them in the intro sequence
* The game session now tracks DoorsOpened throughout the entire game, in case the player returns to a room
* Fixed bug where Esc was not canceling editor help/inventory screen

## **BETA 0.8** (1/20/21)
* Implemented Dana's apprentice Adam,  press the Magic button during the title screen in Plus mode to toggle characters
* Implemented per-room property (Character) to give the ability to force Dana or Adam for a given room
* Added a '!' to the character set/font, and it is now used on the Thank You screen (except in Classic mode)
* Fixed a bug that was preventing Game Over (I thought it was a feature I added to debug mode, lol)
* Changed maximum valid room number to 0x2FF,  allowing for 768 theoretical rooms in a single story 
* Moved all portable story arc rooms in Plus story (Solomon, Princess, Page/Space, Page/Time) to the 0x20X range rooms so that they're not taking up room numbers 49-53
* Corrected some minor issues in some of the Plus story rooms

## **BETA 0.7** (1/20/21)
* Implemented the true GDV calculation from the NES
* Game sessions now store total number of fairies collected as well as flags to indicate whether the Princess or Solomon's Key has been saved
* Ongoing story and plus mode work
* Implemented Level Select/room management game mode
* Pressing Ctrl+F8 in Debug mode now displays your current GDV
* Fixed issue where building the game bundle did not include hexadecimal rooms
* All completed rooms now included in embedded asset bundle
* Fixed bug that allowed Dana to cast magic on a Burns even while it was falling/dying
* Fixed jumping bug introduced in 0.6 where we were using .Pressed() instead of .Down()

## **BETA 0.6** (1/15/21)
* Added Demo recording and playback functionality
* Implemented "attract mode" (auto demo playback from Title Screen)
* Recorded the demo of Room 3 (from NES version) and also a demo of Room 1
* New BundleItem class to describe per-story per-room assets in the embedded Bundle
* Made Window Title more descriptive and fixed cases in which it wasn't updating
* Building the bundle now includes levels and demos from the currently loaded bundle (merge)
* Added a Level Editor menu option to build a bundle *without* the assets loaded from the current bundle
* Added "Help" option to Level Editor menu
* Up/Down key bindings now scroll Help text in addition to scroll wheel
* Fixed a few key bounce issues when a menu triggered help text or another menu

## **BETA 0.5** (1/11/21)
* Fixed a bug in which layout of levels loaded from the internal asset bundle persist between instances of being loaded
* Fixed a bug that occurred when a key opens no visible doors
* Adjusted X pixel of a fairy on the "Thank you Dana" screen which was incorrectly adjusted previously based on the incorrect text centering logic
* Fixed a bug that caused the "Level editor" menu item to not appear consistently
* Published first draft of Wiki complete with reference section and story for Plus mode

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