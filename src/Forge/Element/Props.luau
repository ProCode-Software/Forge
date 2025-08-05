local Cache = require(script.Parent.Parent.Cache)
local Requires = require(script.Parent.Parent.State.Requires).Requires
local Utils = require(script.Parent.Parent.Util)

local module = {}

module.defaultValues = {
    string = '',
    number = 0,
    Color3 = Color3.new(),
    Vector2 = Vector2.new(),
    Vector3 = Vector3.new(),
    UDim = UDim.new(),
    UDim2 = UDim2.new(),
    boolean = false,
    CFrame = CFrame.new(),
    Rect = Rect.new(),
    ['function'] = function() end,
}

-- These types have a `.new()` method that we can convert into from a table of parameters
local convertedTypes = {
    UDim2 = UDim2,
    CFrame = CFrame,
    Rect = Rect,
    UDim = UDim,
    Vector2 = Vector2,
    Vector3 = Vector3,
}

function module:SetProps(element: Instance, props: {})
    if element:IsA('UIPadding') and props.Padding then
        props.PaddingTop = props.Padding
        props.PaddingLeft = props.Padding
        props.PaddingBottom = props.Padding
        props.PaddingRight = props.Padding
        props.Padding = nil
    end
    for k, v in pairs(props) do
        local propExists = pcall(function()
            return element[k] ~= nil
        end)
        if not propExists then continue end

        local expType = typeof(element[k])

        if Utils:IsState(v) then
            -- State (shorthand)
            v = Requires(v, function(value)
                return value
            end)
        end

        if typeof(v) == 'function' then
            -- Script connection
            if not element.Parent then continue end
            local con = (element[k] :: RBXScriptSignal):Connect(v)

            if Cache.Elements[element] and Cache.Elements[element].Events[k] then
                if Cache.Elements[element].Events[k].Connection then
                    Cache.Elements[element].Events[k].Connection:Disconnect()
                end
                Cache.Elements[element].Events[k].Connection = con
            end
        elseif Utils:IsDependency(v) then
            -- Dependency
            local def = module.defaultValues[expType] or nil

            if
                not Cache.Elements[element]
                or not Cache.Elements[element].Reactive[k]
            then
                v._Object:Subscribe(function(value)
                    element[k] = v._Binding(value) or def
                end)
            end

            -- Initialize
            element[k] = v._Binding(v._Object.Value) or def
            if v._Binded == true then
                element:GetPropertyChangedSignal(k):Connect(function()
                    v._Object:Set(element[k])
                end)
            end
        else
            -- Type conversion
            if expType == 'UDim2' then
                element[k] = Utils:ConvertUDim2(v)
            elseif
                typeof(v) ~= expType
                and typeof(v) == 'table'
                and convertedTypes[expType] ~= nil
            then
                element[k] = convertedTypes[expType].new(unpack(v))
            elseif expType == 'Color3' then
                element[k] = Utils:ConvertColors(v)
            else
                -- Normal properties
                element[k] = v
            end
        end
    end
end

return module
