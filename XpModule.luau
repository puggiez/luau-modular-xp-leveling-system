-- Variable init

const remote = game:GetService("ReplicatedStorage").Storage.Remotes.xpStuff
const requestPlayerData = game:GetService("ServerStorage").Storage.BindableEvents.GetPlayerData
const updateData = game:GetService("ServerStorage").Storage.BindableEvents.UpdatePlayerData
const levelUpRemote = game:GetService("ReplicatedStorage").Storage.Remotes.LevelUp

local module = {}

const baseXP = 100
const growthRate = 1.05

-- Calculates the XP required to reach the next level using a exponential function
const function getRequiredXP(level: number): number
	if level < 2 then
		return baseXP
	end

	return math.round(baseXP * (growthRate ^ level))
end

-- Awards XP (and optional bonus currency) to a player. It also handles level up xp differences and client UI notifications
function module.giveXp(p: Player, num: number, reason: string, scrapStuff: number?)
	const playerDataXP = requestPlayerData:Invoke(p, "XP")
	const playerDataLevel = requestPlayerData:Invoke(p, "Level")
	
	const name = p.Character:GetAttribute("Name")
	const newXP = playerDataXP[name] + num
	const requiredXP = getRequiredXP(playerDataLevel[name])
	
	-- Notify the client and update leaderstats if bonus currency was earned
	if scrapStuff ~= nil then
		remote:FireClient(p, "+" .. num .. " " .. name .. " XP & " .. scrapStuff .. " Scrap: " .. reason)
		
		p.leaderstats.Scrap.Value += scrapStuff
		updateData:Fire(p, "leaderstats", p.leaderstats.Scrap.Value, "Scrap", false)
	else
		remote:FireClient(p, "+" .. num .. " " .. name .. " XP: " .. reason)
	end
	
	-- Check for level up xp difference and carry over remaining XP if so
	if newXP >= requiredXP then
		updateData:Fire(p, "XP", newXP - requiredXP, name)
		updateData:Fire(p, "Level", playerDataLevel[name] + 1, name)
		
		levelUpRemote:FireClient(p, playerDataLevel[name] + 1, 119983442638189)
	else
		updateData:Fire(p, "XP", newXP, name)
	end
end

return module
