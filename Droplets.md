
SKX includes support for a type of obstacle called **Droplets**.

* Droplets spawn from a spawn point every `Spawn.DropletRate` ticks, with a chance of `Spawn.DropletChance`/100 of spawning.   
* Droplets have a `DropletType` which determines their properties (see below)
* All droplet types prevent Dana/Adam from creating blocks in the space occupied by droplets.

See [GameObjects](GameObjects) for the specific statistics on each DropletType and its properties.

| Droplet Type | Initial Speed | Rebound Ticks | Term Veloc Adjust
|--|--|--|--|
|![](cells/15c.png) Water | 1.2 | 2 | 1.0x
|![](cells/160.png) Frozen | 0.8 | 1 | 0.8x

### All Types
* Eventually absorb into the ground
* Slow down significantly on ice
* Will slowly extinguish Burns (flames) they come into contact with
* Vaporized by Dana/Adam's fireballs, enemy fire, or enemies breathing fire

### Water Droplets (Blue)
* Will turn to Frozen droplets if they sit still on Ice for > 2s

### Frozen Droplets (White)
* Experience 80% of terminal velocity (falls slower)
