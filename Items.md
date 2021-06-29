# **Items**

The following items are currently supported by SKX and can be placed into any level (though obviously items not intended for the Classic story are out of place in the original).

Here is a brief explanation of some of the flags shown in the **Notes** columns:
* `Empty` - Tests for the ability to create a block here may succeed
* `Solid` - Solid for collision purposes (Dana and Enemies)
* `Cracked` - The cell is cracked and may break when hit from below
* `Frozen` - The cell is frozen and will thaw if fire comes into contact with it
* `Dense` - The item is heavy and prevents a dirt block containing it from being destroyed from below
* `Inventory` - The item is added to Dana's global inventory when he collects it
* `FirstTry` - The item only appears on Dana's first attempt at a room
* `Persistent` - Once Dana collects the item, he has it.  It won't show up again even across game overs.
* `Cascade` - Breaking a block of this type also applies to all adjacent blocks of the same type

## **Terrain**
| Item | Cell ID | Name | Description | Notes
|--|--|--|--|--|
| ![01](cells/00.png) | `0` | Empty | Empty space | `Empty`
| ![01](cells/01.png) | `1` | Concrete | Solid block Dana can't break | `Solid`
| ![02](cells/02.png) | `2` | Dirt | Block Dana can create or destroy using block magic | `Solid`
| ![01](cells/01.png) | `20A` | Fake Concrete | Looks like concrete but acts like dirt | `Solid` 
| ![29](cells/29.png) | `29` | Cracked Dirt | Result of Dana/Adam hitting a block of dirt with their head, or Adam ground pounding.  If hit again it will break apart | `Solid` `Cracked`
| ![60](cells/60.png) | `60` | Concrete Trim A | Behaves just like a concrete block, used for room borders | `Solid`
| ![61](cells/61.png) | `61` | Concrete Trim B | Behaves just like a concrete block, used for room borders | `Solid`
| ![62](cells/62.png) | `62` | Concrete Trim C | Behaves just like a concrete block, used for room borders | `Solid`
| ![63](cells/63.png) | `63` | Concrete Trim D | Behaves just like a concrete block, used for room borders | `Solid`
| ![D6](cells/D6.png) | `D6` | Frozen | Frozen solid from a collision perspective, but Dana/Adam can thaw it using fire, and Dana can thaw it using many rapid successive attempts at block magic on it | `Solid` `Frozen`
| ![76](cells/76.png) | `76` | Ash | Breakable block very fragile | `Solid` `Cascade`
| ![142](cells/142.png) | `142` | Drainage Tile | Solid terrain for ground-walkers but doesn't affect wall-huggers or droplets | `Solid`
| ![141](cells/141.png) | `141` | Wick | Solid for ground-walkers but deflects wall-huggers, causing them to detach from the wall and continue flying | `Solid`
| ![15F](cells/15f.png) | `15F` | Toggle Block | Solid except when Dana/Adam has their wand out (Magic button held) | `Solid` (sometimes)
| ![00](cells/00.png) | `209` | Invisible block | Invisible solid block | `Solid` 
| ![173](cells/173.png) | `76` | Striped wall | Solid terrain | `Solid`


## **Core Gameplay Elements**
| Item | Cell ID | Name | Description | Notes
|--|--|--|--|--|
| ![07](cells/07.png) | `7` | Key | Opens one or more doors when Dana collects it. | `Inventory` `Key` `Dense` `Persistent`
| ![03](cells/03.png) | `3` | Closed Door | Opens when Dana finds the corresponding key | `Door` `Dense`
| ![04](cells/04.png) | `4` | Open Door | Transports Dana to a different room (exits the room) | `Door`  `Dense`
| ![77](cells/77.png) | `77` | Closed Shadow Door | Opens when Dana finds the corresponding hidden key | `Door` `Dense`
| ![78](cells/78.png) | `78` | Open Shadow Door | Secret exit that usually transports Dana to a hidden bonus room | `Door` `Dense`
| ![F0](cells/F0.png) | `F0` | Closed Warp Door | Opens when Dana finds the corresponding key | `Door` `Dense`
| ![F1](cells/F1.png) | `F1` | Open Warp Door | Warps Dana someplace else in the current room | `Door` `Dense`


## **Points**
| Item | Cell ID | Name | Description | Notes
|--|--|--|--|--|
| ![12](cells/12.png) | `12` | Silver | 100 pts
| ![13](cells/13.png) | `13` | Double Silver | 200 pts
| ![14](cells/14.png) | `14` | Coin | 500 pts
| ![0A](cells/0A.png) | `A` | Gold | 1,000 pts
| ![0B](cells/0B.png) | `B` | Double Gold | 2,000 pts
| ![0C](cells/0C.png) | `C` | Gold Coin | 5,000 pts
| ![27](cells/27.png) | `27` | Copper | 5,100 pts
| ![28](cells/28.png) | `28` | Opal | 9,900 pts
| ![1E](cells/1e.png) | `1E` | Gold Star Coin | 10,000 pts
| ![1F](cells/1f.png) | `1F` | Double Star Coin | 20,000 pts
| ![0D](cells/0D.png) | `D` | Double Gold Coin | 50,000 pts
| ![20](cells/20.png) | `20` | Crane | 100,000 pts
| ![21](cells/21.png) | `21` | Mighty Coin | 200,000 pts
| ![1D](cells/1d.png) | `1D` | Gold Sphinx | 500,000 pts | `FirstTry` 
| ![22](cells/22.png) | `22` | King Tut | 1,000,000 pts
| ![107](cells/107.png) | `107` | Reward 100 | 100 pts
| ![108](cells/108.png) | `108` | Reward 200 | 200 pts
| ![109](cells/109.png) | `109` | Reward 500 | 500 pts
| ![10A](cells/10A.png) | `10A` | Reward 1K | 1,000 pts
| ![10B](cells/10B.png) | `10B` | Reward 2K | 2,000 pts
| ![10C](cells/10C.png) | `10C` | Reward 5K | 5,000 pts
| ![10D](cells/10D.png) | `10D` | Reward 10K | 10,000 pts
| ![10E](cells/10E.png) | `10E` | Reward 20K | 20,000 pts
| ![10F](cells/10F.png) | `10F` | Reward 50K | 50,000 pts
| ![183](cells/183.png) | `183` | Ice Cream | 1,000,000 pts
| ![184](cells/184.png) | `184` | Green Popsicle | 500,000 pts
| ![185](cells/185.png) | `185` | Blue Popsicle | 100,000 pts


## **Power Ups**
| Item | Cell ID  | Points | Name | Other Behavior |
|--|--|--|--|--|
| ![16](cells/16.png) | `16` |  | Jar of Manda | Adds a normal fireball to the player's spell scroll
| ![0F](cells/0F.png) | `F` |  | Jar of Magdora | Adds a super fireball to the player's spell scroll
| ![70](cells/70.png) | `70` | | Jar of Maldrona | Adds an explosive fireball to the player's spell scroll
| ![74](cells/74.png) | `74` | 50,000 | Jar of Chione | Adds a frozen fireball to the player's spell scroll
| ![75](cells/75.png) | `75` | 10,000 | Jar of Helkaraxe | Adds a frozen super fireball to the player's spell scroll
| ![111](cells/111.png) | `111` | | Upgrade Potion | Converts the first regular fireball on Dana's scroll to a super fireball
| ![08](cells/08.png) | `8` | 100 | Blue Loot Block | Use block magic to cycle between loot block (100 pts), Gold Crystal of Rad, Jar of Manda (fireball), and Gold
| ![09](cells/09.png) | `9` | 2,000 |Gold Loot Block | Use block magic to cycle between loot block (2000 pts), Jar of Magdora (super fireball), Bell, and Scroll
| ![5F](cells/5F.png) | `5F` | 10,000 | Red Loot Block | Use block magic to cycle between loot block (10000 pts), Red Crystal of Rad, Copper, and Jar of Maldrona (red jar)
| ![15](cells/15.png) | `15` | 100 | Blue Crystal of Rad | Adds a half block's length to Dana's fireball range
| ![0E](cells/0E.png) | `E` | 200 | Gold Crystal of Rad | Adds 2 blocks' length to Dana's fireball range
| ![114](cells/114.png) | `114` | 200 | Gold Crystal of Rad (dropped) | Adds 2 blocks' length to Dana's fireball range
| ![DA](cells/DA.png) | `DA` | 1,000 | Red Crystal of Rad | Allows Dana to have one additional fireball active simultaneously
| ![10](cells/10.png) | `10` | |  Scroll | Adds a slot onto Dana's spell scroll 
| ![113](cells/113.png) | `113` | | Scroll (dropped) | Adds a slot onto Dana's spell scroll 
| ![11](cells/11.png) | `11` | | Bell | Spawns a fairy at a door (if a door is accessible)
| ![112](cells/112.png) | `112` | | Bell (dropped) | Spawns a fairy at a door (if a door is accessible)
| ![172](cells/172.png) | `172` | | Blue Bell | A town in Pennsylvania; Spawns a Mighty Bomb Jack at a door (if a door is accessible)

| ![50](cells/50.png) | `50` | | Hourglass of Alexis | Sets Dana's life to 15,000
| ![19](cells/19.png) | `19` | | Blue Hourglass of Norm | Sets Dana's life to 10,000
| ![1A](cells/1A.png) | `1A` | | Gold Hourglass of Norm | Sets Dana's life to 5,000
| ![23](cells/23.png) | `23` | 500,000 | Gold Lamp | Gives Dana a 1-up | `FirstTry`
| ![110](cells/110.png) | `110` | | Medicine of Mapros (dropped) | Gives Dana a 1-up | `FirstTry`
| ![24](cells/24.png) | `24` | | Medicine of Mapros | Gives Dana a 1-up | `FirstTry`
| ![25](cells/25.png) | `25` | | Medicine of Manos | Gives Dana a 5-up | `FirstTry`
| ![26](cells/26.png) | `26` | | Gold Wing | Skips Dana ahead in the story upon exiting the room
| ![51](cells/51.png) | `51` | | Mystery Spell | Invokes a location-specific magic spell
| ![52](cells/52.png) | `52` | 500,000 | (Easter Egg from NES version) Tecmo Rabbit Tangible | Gives Dana 500,000 points and a 1-up | `FirstTry`
| ![144](cells/144.png) | `144` | | Heart of A&nbsp;e&nbsp;s&nbsp;t&nbsp;h&nbsp;e&nbsp;t&nbsp;i&nbsp;c&nbsp;s | Turns on vapour mode
| ![73](cells/73.png) | `73` | | Medicine of Sepulveda | Destroys enemies of classes 0 through 2
| ![193](cells/193.png) | `193` | | Medicine of Nirvan | Destroys all breakable blocks
| ![71](cells/71.png) | `71` | | Medicine of Maronna | Destroys enemies of classes 0 and 1
| ![1B](cells/1b.png) | `1B` | | Medicine of Meltona | Destroys all demonheads and salamandors (class 0)
| ![194](cells/194.png) | `194` | | Medicine of Chapman | Destroys all spawn point mirrors
| ![195](cells/195.png) | `195` | | Medicine of Molasses | Slows down all enemies to speed 1
| ![CF](cells/CF.png) | `CF` | | Medicine of Mr. Walkin | Thaws all frozen and iced blocks
| ![72](cells/72.png) | `72` | | Medicine of Bertrand | Destroys all enemies
| ![18](cells/18.png) | `18` | | Full Jar Medicine of Edlem | Quintuples Dana's life but also causes it to deplete five times as fast
| ![17](cells/17.png) | `17` | | Half Jar Medicine of Edlem | Doubles Dana's life but also causes it to deplete twice as fast


## **The Secrets of Constellation Space**
| Item | Cell ID | Name | Description | Notes
|--|--|--|--|--|
| ![121](cells/121.png) | `121` | Key of Solomon | Ends the game 
| ![1C](cells/1c.png) | `1C` | Seal of Solomon | Story Element | `Inventory` `Persistent`
| ![2B](cells/2B.png) | `2B` | Page of Space | Story element | `Inventory` `Persistent`
| ![2A](cells/2A.png) | `2A` | Page of Time | Story element | `Inventory` `Persistent`
| ![2C](cells/2C.png) | `2C` | Shrine of Aries | Story element | `Inventory` `Shrine`
| ![2D](cells/2D.png) | `2D` | Shrine of Taurus | Story element | `Inventory` `Shrine`
| ![2E](cells/2E.png) | `2E` | Shrine of Gemini | Story element | `Inventory` `Shrine`
| ![2F](cells/2F.png) | `2F` | Shrine of Cancer | Story element | `Inventory` `Shrine`
| ![68](cells/68.png) | `68` | Shrine of Leo | Story element | `Inventory` `Shrine`
| ![69](cells/69.png) | `69` | Shrine of Virgo | Story element | `Inventory` `Shrine`
| ![6A](cells/6A.png) | `6A` | Shrine of Libra | Story element | `Inventory` `Shrine`
| ![6B](cells/6B.png) | `6B` | Shrine of Scorpio | Story element | `Inventory` `Shrine`
| ![6C](cells/6C.png) | `6C` | Shrine of Sagittarius | Story element | `Inventory` `Shrine`
| ![6D](cells/6D.png) | `6D` | Shrine of Capricorn | Story element | `Inventory` `Shrine`
| ![6E](cells/6E.png) | `6E` | Shrine of Aquarius | Story element | `Inventory` `Shrine`
| ![6F](cells/6F.png) | `6F` | Shrine of Pisces | Story element | `Inventory` `Shrine`
| ![124](cells/124.png) | `124` | Shrine of Mercury | Story element | `Inventory` `Shrine`
| ![125](cells/125.png) | `125` | Shrine of Venus | Story element | `Inventory` `Shrine`
| ![126](cells/126.png) | `126` | Shrine of Earth | Story element | `Inventory` `Shrine`
| ![127](cells/127.png) | `127` | Shrine of Mars | Story element | `Inventory` `Shrine`
| ![128](cells/128.png) | `128` | Shrine of Jupiter | Story element | `Inventory` `Shrine`
| ![129](cells/129.png) | `129` | Shrine of Saturn | Story element | `Inventory` `Shrine`
| ![12A](cells/12A.png) | `12A` | Shrine of Uranus | Story element | `Inventory` `Shrine`
| ![12B](cells/12B.png) | `12B` | Shrine of Neptune | Story element | `Inventory` `Shrine`
| ![12C](cells/12C.png) | `12C` | Shrine of Pluto | Story element | `Inventory` `Shrine`
| ![12D](cells/12D.png) | `12D` | Shrine of Luna | Story element | `Inventory` `Shrine`
| ![12E](cells/12E.png) | `12E` | Shrine of Helios | Story element | `Inventory` `Shrine`
| ![3D](cells/3D.png) | `3D` | Shrine of Solomon | Story element | `Inventory` `Shrine`
| ![12F](cells/12F.png) | `12F` | Seal of Juno | Story element | `Inventory` `Seal`
| ![130](cells/130.png) | `130` | Seal of Vesta | Story element | `Inventory` `Seal`
| ![131](cells/131.png) | `131` | Seal of Hygiea | Story element | `Inventory` `Seal`
| ![132](cells/132.png) | `132` | Seal of Chiron | Story element | `Inventory` `Seal`
| ![133](cells/133.png) | `133` | Seal of Comet | Story element | `Inventory` `Seal`
| ![136](cells/136.png) | `136` | Seal of Eris | Story element | `Inventory`  `Seal`
| ![13B](cells/13B.png) | `13B` | Seal of Sedna | Story element | `Inventory` `Seal`
| ![134](cells/134.png) | `134` | Seal of Unity | Story element | `Inventory` `Seal`
| ![135](cells/135.png) | `135` | Seal of Amtoudi | Story element | `Inventory`  `Seal`
| ![137](cells/137.png) | `137` | Cartouche of Camarata | Story element | `Inventory` `Cartouche`
| ![138](cells/138.png) | `138` | Cartouche of Ramesees | Story element | `Inventory` `Cartouche`
| ![139](cells/139.png) | `139` | Cartouche of No One Important | Story element | `Inventory` `Cartouche`
| ![13A](cells/13A.png) | `13A` | Cartouche of Siamese | Story element | `Inventory` `Cartouche`
| ![13C](cells/13C.png) | `13C` | Cartouche of Lumania | Story element | `Inventory` `Cartouche`
| ![13D](cells/13D.png) | `13D` | Cartouche of Matlock | Story element | `Inventory` `Cartouche`

## **Other**
| Item | Cell ID | Name | Description | Notes
|--|--|--|--|--|
| ![05](cells/05.png) | `5` | Mirror of Kameera | Decoration used often used in conjunction with spawn points.  Prevents Dana from building a block in that space. |  `Dense`
| ![06](cells/06.png) | `6` | Bat / Window | Decoration that prevents Dana from creating a block in its place |  `Dense`
| ![53](cells/53.png) | `53` | Tecmo Rabbit Precursor | (Easter Egg from NES version) Indicates a Tecmo Bunny could appear in this spot later if Dana creates dust here | `Empty` `FirstTry`
| ![170](cells/170.png) | `170` | Pink Umbrella | Acts like open door | `Door`
| ![171](cells/171.png) | `171` | Blue Umbrella | Acts like open door | `Door`


## **Decoration**
| Item | Cell ID | Name | Description | Notes
|--|--|--|--|--|
| ![143](cells/143.png) | `143` | Grass | Requires no watering
