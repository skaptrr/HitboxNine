# HitboxNine
**HitboxNine** is a roblox developer module made for creating bounding hitboxes in your roblox pvp games for whatever purpose, with features such as built-in debouncing, drag hitbox support, custom *Hit* and *Ended* script signals, and a few more imported into a modulescript that uses stravant's GoodSignal module. (credits to stravant)

# How does HitboxNine Work?
**HitboxNine** uses spatial queries and a base hitbox part to determine what type of hitbox you'll use, (ex. if your base hitbox's shape is a sphere, it'll use :GetPartsBoundInRadius(), else it'll use :GetPartsBoundInBox()) which can be helpful if your making explosion type hitboxes or just regular box hitboxes for things like melees.

Every hitbox class is called, well, "Hitbox". They are the main class used for the hitbox methods such as `:Start()` and `:Stop()` for creating and ending the hitbox. They also contain a log / output of their own containing their errors or warns that they've done, in which you can obtain via `:GetLogs()`, returning the whole hitbox log as a table.

The module also supports the creation of dragging hitboxes similiar to Forsaken's hitbox via the roblox game service `RunService`. Pretty cool right?

# Links
- [HitboxNine Module](https://create.roblox.com/store/asset/117051275893765/Hitbox-Nine?keyword=hitbox+nine&pageNumber=0&pagePosition=0)
- [Documentation](https://skaptrr.github.io/HitboxNine/)