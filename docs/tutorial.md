# Setup Guide
This is a guide on how to setup HitboxNine inside your game, specifically with a tool using the follows:
- RemoteEvent
- LocalScript
- Script

## Get & insert HitboxNine
Get the HitboxNine model first, which you can get from [here](https://create.roblox.com/store/asset/117051275893765/Hitbox-Nine?viewFromStudio=true&keyword=&searchId=3cdd8f0f-57d6-4d14-9ffd-ba437c081351). Insert the module in a safe place, better yet **ServerScriptService** as it's the main container for server-sided / module scripts.

## Create your tool & base hitbox
Insert a new tool instance and insert a handle into it. Place it in somewhere such as StarterPack or just the Workspace if you don't bother getting it yourself when you spawn. Do not forget to also insert a RemoteEvent inside, as that will be our main communication between our Client and our Server inside our tool.  

For the base hitbox, insert a new part and size it to your liking. I recommend sizing it to **(4, 6, 3)**. Place it in ReplicatedStorage after your done sizing it. You can also design it if you want to add 

## Script Setup
Insert two scripts inside your tool, one being a script and a localscript. Follow the given code here:
### Client
```lua
local Player = game:GetService("Players").LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local RootPart = Character:WaitForChild("HumanoidRootPart")

local Tool = script.Parent
local Remote = Tool:WaitForChild("RemoteEvent")

local debounce = false -- Don't actually use this for debouncing. I'm only using it to make this quick & simple

Tool.Activated:Connect(function()
    if debounce then return end
    debounce = true
    Remote:FireServer()
    task.wait(1)
    debounce = false
end)
```

### Server
```lua
local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HitboxNine = require(ServerScriptService.HitboxNine)
local Hitbox = HitboxNine.New(ReplicatedStorage.BaseHitbox)
Hitbox.Hit:Connect(function(character, player)
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.Health -= 25
    end
end)

local Tool = script.Parent
local Handle = Tool:WaitForChild("Handle")
local Remote = Tool:WaitForChild("RemoteEvent")

-- Creates a temporary hitbox part to see how the hitbox looks
local function CreateHitboxPart()
    local box = ReplicatedStorage.BaseHitbox:Clone()
    box.CFrame = handle.CFrame * CFrame.new(0, 0, -3)
    box.Parent = workspace
    game.Debris:AddItem(box, 2)
end

Remote.OnServerEvent:Connect(function(player)
    local character = player.Character
    if not character then return end

    local targetCF = Handle.CFrame * CFrame.new(0, 0, -3)
    local o_params = OverlapParams.new()
    o_params.FilterType = Enum.RaycastFilterType.Exclude
    o_params.FilterDescendantsInstances = {character}

    Hitbox:Start(o_params, {
        MultiHit = false,
        DragDuration = 0.25, -- Adds a slight drag to the hitbox
        ExtraFunction = CreateHitboxPart,
        CFrame = targetCF
    })
end)
```