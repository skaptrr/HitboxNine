# About
**HitboxNine** is a roblox developer module made for creating bounding hitboxes in your roblox pvp games for whatever purpose,
with features such as built-in debouncing, drag hitbox support, custom *Hit* and *Ended* script signals, and a few more imported into a modulescript that has stravant's GoodSignal module. (credits to stravant)

# How does HitboxNine Work?
**HitboxNine** uses spatial queries and a base hitbox part to determine what type of hitbox you'll use, (ex. if your base hitbox's shape is a sphere, it'll use `:GetPartsBoundInRadius()`, else it'll use `:GetPartsBoundInBox()`) which can be helpful if your making explosion type hitboxes or just regular box hitboxes for things like melees.

Every hitbox class is called, well, "Hitbox". They are the main class used for the hitbox methods such as `:Start()` and `:Stop()`
for creating and ending the hitbox. They also contain a log / output of their own containing their errors or warns that they've done,
in which you can obtain via `:GetLogs()`, returning the whole hitbox log as a table.

The module also supports the creation of dragging hitboxes similiar to Forsaken's hitbox via the roblox game service `RunService`. Pretty cool right?

# Why should I prefer HitboxNine over others?
You shouldn't fully prefer **HitboxNine** over other hitbox modules, as it's still not too finished and may contain a few bugs, instead, **HitboxNine** is a module to create accurate hitboxes fast using spatial queries, which means its not as accurate as raycasted hitboxes, but can get the job done for most games that don't need fully precise hitboxes. If you can also find bugs, you can point them out in the issue tracker, and the module might get updated to fix that!