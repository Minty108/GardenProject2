local repo = 'https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/'

local Library = loadstring(game:HttpGet(repo .. 'Library.lua'))()
local ThemeManager = loadstring(game:HttpGet(repo .. 'addons/ThemeManager.lua'))()
local SaveManager = loadstring(game:HttpGet(repo .. 'addons/SaveManager.lua'))()


-- plr
local player = game:GetService("Players").LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:FindFirstChild("Humanoid")
local HumanoidRootPart = character:FindFirstChild("HumanoidRootPart")



local Window = Library:CreateWindow({
    Title = 'Garden Project',
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    MenuFadeTime = 0.1
})

local Tabs = {
    -- Creates a new tab titled Main
    Farm = Window:AddTab('Farm'),
    Player = Window:AddTab('Player'),
    Config = Window:AddTab('Config'),
}

local LeftGroupBox_Auto = Tabs.Farm:AddLeftGroupbox('Auto')


local AutoBuyPetsEnabled = false
local function AutoBuyPets(v)
    AutoBuyPetsEnabled = v
    while AutoBuyPetsEnabled do
        local PetSpawns = workspace.Map.WildPetSpawns:GetChildren()

        for _, Pet in ipairs(PetSpawns) do
            local PetType = Pet:GetAttribute("PetName")

            for key, value in next, Options.AutoBuyPetsDropdown.Value do
                    if PetType == key and value then
                        local RootPart = Pet:FindFirstChild("RootPart")
                        local BuyPrompt = RootPart.BuyPrompt

                        local StringPrice = string.gsub(BuyPrompt.ObjectText,"[^%d%.]", "")
                        local price = tonumber(StringPrice)

                        local CurrentMoney = player.leaderstats.Sheckles.Value

                        if price <= CurrentMoney then
                            BuyPrompt.HoldDuration = 0
                            character:PivotTo(CFrame.new(RootPart.Position))
                            task.wait(0.5)
                            fireproximityprompt(BuyPrompt)
                        end
                    end
                    task.wait(0.1)
                end
            task.wait(0.1)
        end
        task.wait(3)
    end
end

LeftGroupBox_Auto:AddToggle('AutoBuyPets', {
    Text = 'Auto buy pets',
    Default = false, -- Default value (true / false)
    Tooltip = 'Autmoaticly buys pets for you if they spawn', -- Information shown when you hover over the toggle

    Callback = function(Value)
        AutoBuyPets(Value)
    end
})

LeftGroupBox_Auto:AddDropdown('AutoBuyPetsDropdown', {

    Values = {
        'Frog',
        'Bunny',
        'Owl',
        'Deer',
        'Robin',
        'Bee',
        'Monkey',
        'GoldenDragonfly',
        'Unicorn',
        'Raccoon',
        'IceSerpent',
        'BlackDragon',
    },

    Default = 0,
    Multi = true, -- true / false, allows multiple choices to be selected

    Text = 'Pet Select',
    Tooltip = 'Select the pets you want to auto buy if they spawn', -- Information shown when you hover over the dropdown
})



LeftGroupBox_Auto:AddDivider()



local AutoBuySeedsEnabled = false
local function AutoBuySeeds(v)
    AutoBuySeedsEnabled = v


end

LeftGroupBox_Auto:AddToggle('AutoBuySeeds', {
    Text = 'Auto buy seeds',
    Default = false, -- Default value (true / false)
    Tooltip = 'Autmoaticly buys seeds for you if they are in shop', -- Information shown when you hover over the toggle

    Callback = function(Value)
        AutoBuySeeds(Value)
    end
})

LeftGroupBox_Auto:AddDropdown('AutoBuySeedsDropdown', {

    Values = {
        'Test',
    },

    Default = 0,
    Multi = true, -- true / false, allows multiple choices to be selected

    Text = 'Seed Select',
    Tooltip = 'Select the seeds you want to auto buy if they are in shop', -- Information shown when you hover over the dropdown
})


-- Player Tab Scripts

local LeftGroupBox_plr_spoof = Tabs.Player:AddLeftGroupbox('Spoof')



local WalkspeedSpoofEnabled = false
local function WalkSpeedSpoof(v)
    WalkspeedSpoofEnabled = v

    if WalkspeedSpoofEnabled then
        local Speed = Options.WalkspeedSpoofSlider.Value
        humanoid.WalkSpeed = Speed
    elseif not WalkspeedSpoofEnabled then
        humanoid.WalkSpeed = 16
    end

    Options.WalkspeedSpoofSlider:OnChanged(function()
        if WalkspeedSpoofEnabled then
            local Speed = Options.WalkspeedSpoofSlider.Value
            humanoid.WalkSpeed = Speed
        elseif not WalkspeedSpoofEnabled then
            humanoid.WalkSpeed = 16
        end
    end)
end

LeftGroupBox_plr_spoof:AddToggle('WalkspeedSpoof', {
    Text = 'Walkspeed Spoof',
    Default = false, -- Default value (true / false)
    Tooltip = 'Spoofs your walkspeed', -- Information shown when you hover over the toggle

    Callback = function(Value)
        WalkSpeedSpoof(Value)
    end
})

LeftGroupBox_plr_spoof:AddSlider('WalkspeedSpoofSlider', {
    Text = 'Walkspeed',
    Default = 16,
    Min = 0,
    Max = 36,
    Rounding = 0,
    Compact = false,
})



LeftGroupBox_plr_spoof:AddDivider()



local JumpHeightSpoofEnabled = false
local function JumpHeightSpoof(v)
    JumpHeightSpoofEnabled = v

    if JumpHeightSpoofEnabled then
        local Height = Options.JumpHeightSpoofSlider.Value
        humanoid.JumpHeight = Height
    elseif not JumpHeightSpoofEnabled then
        humanoid.JumpHeight = 7.2
    end

    Options.JumpHeightSpoofSlider:OnChanged(function()
        if JumpHeightSpoofEnabled then
            local Height = Options.JumpHeightSpoofSlider.Value
            humanoid.JumpHeight = Height
        elseif not JumpHeightSpoofEnabled then
            humanoid.JumpHeight = 7.2
        end
    end)
end

LeftGroupBox_plr_spoof:AddToggle('JumpHeightSpoof', {
    Text = 'JumpHeight Spoof',
    Default = false, -- Default value (true / false)
    Tooltip = 'Spoofs your jump height', -- Information shown when you hover over the toggle

    Callback = function(Value)
        JumpHeightSpoof(Value)
    end
})

LeftGroupBox_plr_spoof:AddSlider('JumpHeightSpoofSlider', {
    Text = 'JumpHeight',
    Default = 7.2,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
})



local RightGroupBox_plr_Gui = Tabs.Player:AddRightGroupbox('Gui')

local OpenSeedShopButton = RightGroupBox_plr_Gui:AddButton({
    Text = 'Open Seed Shop',
    Func = function()
        fireproximityprompt(workspace.NPCS.Sam.HumanoidRootPart.ProximityPrompt)
    end,
    DoubleClick = false,
    Tooltip = 'Opens the Seed shop for you'
})

local OpenGearShopButton = RightGroupBox_plr_Gui:AddButton({
    Text = 'Open Gear Shop',
    Func = function()
        fireproximityprompt(workspace.NPCS.Model.George.HumanoidRootPart.ProximityPrompt)
    end,
    DoubleClick = false,
    Tooltip = 'Opens the Gear shop for you'
})

local OpenPropShopButton = RightGroupBox_plr_Gui:AddButton({
    Text = 'Open Prop Shop',
    Func = function()
        fireproximityprompt(workspace.NPCS.Charlotte.HumanoidRootPart.ProximityPrompt)
    end,
    DoubleClick = false,
    Tooltip = 'Opens the Prop shop for you'
})








-- UI Settings
local MenuGroup = Tabs.Config:AddLeftGroupbox('Menu')

-- I set NoUI so it does not show up in the keybinds menu
MenuGroup:AddButton('Unload', function() Library:Unload() end)
MenuGroup:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', { Default = 'K', NoUI = true, Text = 'Menu keybind' })

Library.ToggleKeybind = Options.MenuKeybind


ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ 'MenuKeybind' })
ThemeManager:SetFolder('Garden_Project')
SaveManager:SetFolder('Garden_Project/Grow_a_Garden_2')
SaveManager:BuildConfigSection(Tabs.Config)
ThemeManager:ApplyToTab(Tabs.Config)
SaveManager:LoadAutoloadConfig()
