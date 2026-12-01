!!! note
    The official API reference may differ from the module code's built-in API reference.

# API Reference
The API reference for HitboxNine. This is also shown in HitboxNine's main modulescript.

## Public
### HitboxNine.New(base: Part)

Creates a new `Hitbox` class. The part used for the `base` argument may make the hitbox differ whether to use a radius-based spatial query or a box-based spatial query. (e.g. if the base is a sphere it'll use `:GetPartsBoundInRadius()`)

## Private
### HitboxNine.Hit(character: Model, player: Player?)

A script signal that's fired whenever the hitbox hits a character. The player argument may be `nil` if `Players:GetPlayerFromCharacter()` doesn't return a player at all.

### HitboxNine.Ended(reason: string)

A script signal that's fired whenever the hitbox ends. This can be fired by either the `:Stop()` or `:Start()` methods. The reason parameter can also return two strings:  
- **NORMAL**: The hitbox ended naturally via the `:Start()` method completing.  
- **STOPPED**: The hitbox ended abruptly via the `:Stop()` method being called.

### HitboxNine:Start(o_params: OverlapParams, params: {[string]: any})

Activates the hitbox and decides how it should work with the given OverlapParams and list of parameters. Here are all of the values you can add inside the `params` argument:  

- **MultiHit**: Allows the hitbox to hit multiple characters or not. Default is `false`.  
- **DragDuration**: The duration of the hitbox's drag in seconds. 0s will make the hitbox run once. Default is 0.  
- **ExtraFunction**: An extra function that runs in the creation of the hitboxes alongside. This will also run multiple times if the hitbox drags. Default is `nil`.  
- **CFrame (required)**: The CFrame to place the hitbox at. If the hitbox is sphere-based, it'll default to using the CFrame's .Position property instead.  

The hitbox also uses a table that contains a list of all the characters it hits to prevent the same character & player being returned in the `.Hit` signal multiple times.

## HitboxNine:Stop(reason: string?)

Forcefully stops the hitbox if its starting. The `reason` argument will be the reason to add to the logs of why the hitbox was stopped. It's fully optional.

## HitboxNine:GetLogs(): {string}

Returns the `Hitbox` class's current logs. The logs contain things such as errors, warnings, and prints.