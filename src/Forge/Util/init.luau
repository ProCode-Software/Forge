local utils = {}

--[=[
Converts a hex string or table of numbers into a Color3. An existing Color3 is also allowed.

@return Color3
```luau
ConvertColors('#fff') -> Color3.fromHex('#fff')
ConvertColors({ 360, 100, 50 }) -> Color3.fromHSV(1, 1, 0.5)
ConvertColors({ 255, 0, 0 }) -> Color3.fromRGB(255, 0, 0)
```
]=]
function utils:ConvertColors(input: string | { number } | Color3): Color3
    -- Already a color
    if typeof(input) == 'Color3' then return input end
    -- Hex
    if typeof(input) == 'string' then return Color3.fromHex(input) end
    -- Array
    if typeof(input) == 'table' and #input == 3 then
        -- HSV
        if input[1] > 255 and input[1] <= 360 then
            return Color3.fromHSV(input[1] / 360, input[2] / 100, input[3] / 100)
        end
        -- RGB
        local isRgb = false -- 0-255
        for _, v in input do
            if v > 1 then isRgb = true end
        end
        if isRgb then return Color3.fromRGB(unpack(input)) end
        -- new
        return Color3.new(unpack(input))
    end
    -- Invalid color
    error(
        `[Forge]: The provided color {input} is not a valid color format. Expected a Color3, a hexadecimal string, or a table of 3 number values.`
    )
    return Color3.new(0, 0, 0)
end

function utils:ConvertUDim2(input: { number } | number | UDim2): UDim2
    -- Literal UDim2
    if typeof(input) == 'UDim2' then return input end

    if typeof(input) == 'number' then
        -- Single float (scale)
        if math.floor(input) ~= input or input <= 1 then
            return UDim2.fromScale(input, input)
        end

        -- Single number over 1 (offset)
        return UDim2.fromOffset(input, input)
    end

    local isOver1 = false
    local isFloat = false
    for _, item in input :: { number } do
        if item > 1 then isOver1 = true end
        if math.floor(item) ~= item then isFloat = true end
    end

    -- Scale + Offset
    if #input > 2 then return UDim2.new(unpack(input)) end

    -- Offset
    if isOver1 and not isFloat then return UDim2.fromOffset(unpack(input)) end

    -- Scale
    return UDim2.fromScale(unpack(input))
end

function utils:IsDependency(input: any)
    return (
        typeof(input) == 'table'
        and input['_Binding'] ~= nil
        and input['_Object'] ~= nil
    )
end

function assertType(input: any, type: string)
    return (typeof(input) == 'table' and input['_Type'] == type)
end

function utils:IsState(input: any)
    return assertType(input, 'STATE')
end

function utils:IsStateBinding(input: any)
    return assertType(input, 'STATE_BINDING')
end

function utils:IsMode(input: any)
    return assertType(input, 'MODE')
end

function utils:HasProperty(instance: Instance, property: string)
    local success = pcall(function()
        return instance[property] ~= nil
    end)
    return success
end

return utils
