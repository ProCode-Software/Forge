local BuiltInModes = require(script.Parent.BuiltIn)
local Cache = require(script.Parent.Parent.Parent.Cache)
local Props = require(script.Parent.Parent.Props)
local State = require(script.Parent.Parent.Parent.State)
local module = {}

export type ModeToggleAttributes = {
    Begin: { string } | string,
    End: { string } | string,
}
export type StateModeAttributes = {
    State: State.State,
    Expression: ((value: any) -> boolean)?,
}
export type ModeAttributes = ModeToggleAttributes | StateModeAttributes
export type Mode = {
    _Type: 'MODE',
    _ModeName: any,
}
export type ModeConfig = { [string]: {} }
export type ModeDefinitions = { [any]: ModeAttributes }

function module:GetType(mode: ModeAttributes): string?
    if mode.Begin and mode.End then return 'Toggle' end
    if mode.Expression and mode.State then return 'State' end
    return nil
end

function module:Watch(
    element: TextButton,
    configuration: ModeConfig,
    definitions: ModeDefinitions
)
    for modeName, props in pairs(configuration) do
        local baseProps = {}
        for prop in pairs(props) do
            baseProps[prop] = element[prop]
        end
        local function setProps(on: boolean)
            for k in pairs(on and baseProps or props) do
                if
                    Cache.Elements[element] and Cache.Elements[element].Reactive[k]
                then
                    Cache.Elements[element].Reactive[k]:Unsubscribe()
                end
            end
            Props:SetProps(element, on and props or baseProps)
        end
        if definitions[modeName] or BuiltInModes[modeName] then
            local def = definitions[modeName] or BuiltInModes[modeName]
            local modeType = module:GetType(def)
            if BuiltInModes[modeName] and modeName ~= 'Focus' then
                element:GetPropertyChangedSignal('GuiState'):Connect(function()
                    local guiState = element.GuiState
                    if guiState == Enum.GuiState.Hover and modeName == 'Hover' then
                        setProps(true)
                    elseif
                        guiState == Enum.GuiState.Press and modeName == 'Active'
                    then
                        setProps(true)
                    else
                        setProps(false)
                    end
                end)
            elseif modeType == 'Toggle' then
                -- Toggle mode (event-based)
                local function connectEvents(events: { string }, on: boolean)
                    for _, event in events do
                        if
                            not pcall(function()
                                return element[event]
                            end)
                        then
                            error(`Event {event} not found on {element.ClassName}`)
                        end
                        local connection = element[event]:Connect(function()
                            setProps(on)
                        end)
                        element.Destroying:Connect(function()
                            connection:Disconnect()
                        end)
                    end
                end
                connectEvents(def.Begin, true)
                connectEvents(def.End, false)
            elseif modeType == 'State' then
                -- State-based mode
                def.State:Subscribe(function(value)
                    local modeValue
                    if def.Expression then
                        modeValue = def.Expression(value)
                    else
                        modeValue = value
                    end
                    setProps(modeValue)
                end)
            end
        else
            error(`Mode {modeName} is not defined`)
        end
    end
end

function module.Mode(name: any): Mode
    return {
        _Type = 'MODE',
        _ModeName = name,
    }
end

return module
