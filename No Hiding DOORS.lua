local RunService = game:GetService("RunService")
local CurrentRooms = workspace:WaitForChild("CurrentRooms")

function Initiate()
	repeat task.wait()
	until game:IsLoaded()
	local Label = CreateLabel()
	local CaptionContainer = game:GetService("Players").LocalPlayer.PlayerGui:WaitForChild("MainUI"):WaitForChild("CaptionHolder")
	Label.Parent = CaptionContainer
	task.wait(10)
	Label:Destroy()
end

function CreateLabel(): TextLabel
	local Label = Instance.new("TextLabel")
	Label.Name = "NoHidingWelcome"
	Label.BorderColor3 = Color3.new(23,43,53)
	Label.BackgroundTransparency = 1
	Label.BorderSizePixel = 1
	Label.Position = UDim2.new(0, 0, 0, 0)
	Label.Size = UDim2.new(1, 0, .2, 0)
	Label.Visible = true
	Label.ZIndex = 5000
	Label.FontFace = Font.new("Light", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	Label.LineHeight = 1
	Label.MaxVisibleGraphemes = 39
	Label.RichText = true
	Label.Text = "No Hiding is activated!"
	Label.TextColor3 = Color3.new(229, 224, 218)
	Label.TextSize = 14
	Label.TextStrokeTransparency = .6
	Label.TextTransparency = 0
	Label.TextWrapped = true
	Label.TextScaled = true
	return Label
end

function RemoveHidingSpotPrompts()
	local Rooms = CurrentRooms:GetChildren()
	for index,room in pairs(Rooms) do
		local success,message = pcall(function()
			if room:GetAttribute("HidingDisabled") and room:GetAttribute("HidingDisabled") >= 4 then
			else
				for index2,instance in pairs(room:GetDescendants()) do
					if instance.Name == "HidePrompt" and instance.ClassName == "ProximityPrompt" then
						instance.Enabled = false
					end
				end
				if room:GetAttribute("HidingDisabled") == nil then
				    room:SetAttribute("HidingDisabled", 1)
			    else
			        room:SetAttribute("HidingDisabled", room:GetAttribute("HidingDisabled") + 1)
			    end
			end
		end)
		if not success then print(message) end
	end
end

function on()
    task.spawn(Initiate)
	while true do
		task.wait(.5)
		RemoveHidingSpotPrompts()
	end
end

on()
