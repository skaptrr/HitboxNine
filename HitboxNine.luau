--[[
	-----------------
	== Hitbox Nine ==
	-----------------
	
	Hitbox Nine is a module for creating hitboxes made by me (progamer_0702). It uses
	bounding hitboxes with spatial queries such as :GetPartsBoundInBox() and
	:GetPartsBoundInRadius() combined with distance checks.
	
	This uses Stravant's GoodSignal module so credits to him.
	
	API Reference:
		-- PUBLIC --
	
		HitboxNine.New(base) - [
			Creates a new hitbox class with the base hitbox part. The base hitbox part's
			part type will also change whether the main spatial query used will be
			:GetPartsBoundInBox() or :GetPartsBoundInRadius().
		]
		
		-- PRIVATE --
		
		HitboxNine.Hit - [
			A script signal that fires when the hitbox hits a character. This fires with
			the arguments:
				character - The character that was hit
				player - The player that was hit. Returns nil if the character hit was not a player.
		]
		
		HitboxNine.Ended - [
			A script signal that fires when the hitbox ends. This fires with a string argument
			with two possible texts:
				"NORMAL" - The hitbox ended normally via its duration.
				"STOPPED" - The hitbox ended via :Stop()
		]
		
		HitboxNine:Start(params) - [
			Starts the hitbox with the given parameters.
		]
		
		HitboxNine:Stop(reason?) - [
			Forcefully stops the hitbox if it's ongoing. Reason argument will be used as an
			addition to the hitbox logs.
		]
		
		HitboxNine:GetLogs() - [
			Returns all active logs from the hitbox class.
		]
]]

local HitboxNine = {}

local Signal = require(script.Signal)
--local Extras = require(script.Extras)

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local function AddToLog(log: string, logs: {string})
	table.insert(logs, `[{os.time()}] - {log}`)
end

local function Output(text: string, t: string)
	local baseText = `[{script.Name}]: {text}`
	if t == "w" then
		warn(baseText)
	elseif t == "e" then
		error(baseText)
	elseif t == "p" then
		print(baseText)
	end
end

export type Hitbox = {
	Hit: Signal.Signal<Model, Player>,
	Ended: Signal.Signal<string>,
	
	Start: (self: Hitbox, o_params: OverlapParams, params: {[string]: any}) -> (),
	Stop: (self: Hitbox, reason: string?) -> (),
	GetLogs: (self: Hitbox) -> {string}
}

function HitboxNine.New(base: Part)
	if typeof(base) == "Instance" then
		if not base:IsA("Part") then
			Output(`'base' argument needs to be a part.`, "e")
		end
	else
		Output(`'base' argument needs to be a part.`, "e")
	end
	
	local self = setmetatable({
		Hit = Signal.new(),
		Ended = Signal.new(),
		
		_BASE = base,
		_HITBOX_ONGOING = false,
		_SPHERICAL_HITBOX = base.Shape == Enum.PartType.Ball and true or false,
		
		_LOGS = {}
	}, { __index = HitboxNine })
	
	return (self :: any) :: Hitbox
end

function HitboxNine:Start(o_params: OverlapParams, params: {[string]: any})
	AddToLog(`Activating `)
	if typeof(o_params) ~= typeof(OverlapParams.new()) then
		Output(`'o_params' argument must be OverlapParams`, "e")
		AddToLog(`'o_params' argument must be OverlapParams`, self._LOGS)
	end
	
	if typeof(params) ~= "table" then
		Output(`'params' argument must be a table`, "e")
		AddToLog(`'params' argument must be a table`, self._LOGS)
	end
	
	local BaseHitbox = self._BASE :: Part
	local HitboxOngoing = self._HITBOX_ONGOING
	local UseSphericalHitbox = self._SPHERICAL_HITBOX
	
	local MultiHit = params.MultiHit or false
	local DragDuration = params.DragDuration or 0
	local ExtraFunction = params.ExtraFunction
	local HitboxCFrame: CFrame = params.CFrame
	
	if not HitboxCFrame then
		Output(`Could not find 'CFrame' parameter in params table`, "e")
		AddToLog(`Could not find 'CFrame' parameter in params table`, self._LOGS)
	end
	
	local hitCharacters: {Model} = {}
	
	if not HitboxOngoing then
		self._HITBOX_ONGOING = true
	end
	
	local result: {BasePart}
	
	local function CreateHitbox()
		if ExtraFunction ~= nil then
			ExtraFunction()
		end
		
		if UseSphericalHitbox then
			local radius = BaseHitbox.Size.X / 2
			result = workspace:GetPartBoundsInRadius(HitboxCFrame.Position, radius, o_params)
		else
			local size = BaseHitbox.Size
			result = workspace:GetPartBoundsInBox(HitboxCFrame, size, o_params)
		end

		for _, part in result do
			if self._HITBOX_ONGOING == false then
				break
			end

			local character: Model = part.Parent
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if humanoid and not table.find(hitCharacters, character) then
				table.insert(hitCharacters, character)
				local player = Players:GetPlayerFromCharacter(character)
				self.Hit:Fire(character, player)
			end
		end
	end
	
	local elapsed = 0
	if DragDuration then
		local conn
		conn = RunService.Heartbeat:Connect(function(deltaTime)
			elapsed += deltaTime
			
			if elapsed > DragDuration then
				conn:Disconnect()
				return
			end
			
			CreateHitbox()
		end)
		
		if self._HITBOX_ONGOING == true then
			self._HITBOX_ONGOING = false
			self.Ended:Fire("NORMAL")
		end
	else
		CreateHitbox()
		
		if self._HITBOX_ONGOING == true then
			self._HITBOX_ONGOING = false
			self.Ended:Fire("NORMAL")
		end
	end
end

function HitboxNine:Stop(reason: string?)
	reason = reason or "No reason given"
	self._HITBOX_ONGOING = false
	self.Hit:Fire("STOPPED")
	AddToLog(`Hitbox start operation was stopped. Reason: {reason}`, self._LOGS)
end

function HitboxNine:GetLogs(): {string}
	return self._LOGS
end

return HitboxNine