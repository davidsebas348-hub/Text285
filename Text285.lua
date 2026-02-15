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

task.spawn(function()
	while true do
		local prompt = findLavashPrompt()
		
		if prompt then
			-- Forzar Enabled en true
			prompt.Enabled = true
			
			-- Activarlo
			pcall(function()
				fireproximityprompt(prompt)
			end)
		end
		
		task.wait(2) -- ⬅ cada 2 segundos
	end
end)
