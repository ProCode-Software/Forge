local Forge = require(game.ReplicatedStorage.Forge)
local Create = Forge.Create
local Mode = Forge.Mode

local count = Forge.CreateState(0)
local randomColor = Forge.CreateState(0)
local doubled = Forge.Derived(count, function(value)
    return value * 2
end)

local audio: Sound = Create 'Sound' {
    SoundId = 'rbxassetid://1905367471',
    Parent = game:GetService('SoundService'),
}

local button: TextButton = Forge.CreateElement('TextButton', {
    -- Set the text and color
    Text = Forge.Requires(count, function(value)
        return `Count is {value}`
    end),
    BackgroundColor3 = Forge.Requires(randomColor, function(c)
        return Color3.fromHSV(c, 1, 1)
    end),
    -- Set an action to increment and change color
    Activated = function()
        count:Set(count.Value + 1)
        randomColor:Set(math.random())
        audio:Play()
    end,
    -- Customization: any property can be used
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    TextColor3 = Color3.new(1, 1, 1),
    Size = UDim2.fromScale(0.5, 0.5),
    TextScaled = true,
    FontFace = Font.fromEnum(Enum.Font.BuilderSansMedium),
    [Mode 'Hover'] = {},
}, { -- Children
    Create 'UICorner' {
        CornerRadius = UDim.new(0, 30),
    },
    -- Doubled counter
    Create 'TextLabel' {
        Text = Forge.Requires(doubled, function(value)
            return `Count doubled is {value}`
        end),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = Color3.fromRGB(238, 243, 250),
        BackgroundTransparency = 0.5,
        TextColor3 = Color3.fromRGB(50, 70, 98),
        Size = UDim2.fromScale(0.75, 0.2),
        TextScaled = true,
        FontFace = Font.fromEnum(Enum.Font.BuilderSans),
    },
}, script.Parent)
