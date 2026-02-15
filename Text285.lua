-- =========================
-- TOGGLE LAVASH AUTO PROMPT
-- =========================

if _G.LAVASH_AUTO then
	_G.LAVASH_AUTO = false
	print("Lavash Auto: OFF")
	return
end

_G.LAVASH_AUTO = true
print("Lavash Auto: ON")

local workspace = game:GetService("Workspace")

local function findLavashPrompt()
	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("MeshPart")
		and obj.Name == "Lavash"
		and obj.Parent
		and obj.Parent.Name == "Done" then
			
			return obj:FindFirstChildOfClass("ProximityPrompt")
		end
	end
end

-- Loop controlado
task.spawn(function()
	while _G.LAVASH_AUTO do
		local prompt = findLavashPrompt()
		
		if prompt then
			prompt.Enabled = true
			
			pcall(function()
				fireproximityprompt(prompt)
			end)
		end
		
		task.wait(2) -- cada 2 segundos
	end
end)
