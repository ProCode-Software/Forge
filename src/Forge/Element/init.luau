local Cache = require(script.Parent.Cache)
local Defaults = require(script.Defaults)
local Mode = require(script.Mode.Mode)
local Props = require(script.Props)
local Requires = require(script.Parent.State.Requires).Requires
local Utils = require(script.Parent.Util)

-- Special properties
type InternalAttributes = {
    [Mode.Mode]: {},
    Modes: Mode.ModeDefinitions,
}
type ElementProps = { [any]: any } | (InternalAttributes & { [any]: any })

local defaultValues = Props.defaultValues

--[=[
Creates a new Instance of `className` with `props` and `children`, parented to `parent`

@return The newly created instance
]=]
function CreateElement(
    class: string | Instance | ({ [string]: any }) -> Instance,
    props: ElementProps?,
    children: ({ Instance } | Instance)?,
    parent: Instance?
): Instance
    local element: Instance
    local baseInstance
    local cache = { Reactive = {}, Modes = {}, Events = {} }
    local modes = {}
    if not props or typeof(props) ~= 'table' then props = {} :: ElementProps end

    if typeof(class) == 'string' then
        element = Instance.new(class)
        baseInstance = element
    elseif typeof(class) == 'function' then
        baseInstance = class(props)
        element = baseInstance
    else
        baseInstance = class :: Instance
        element = class:Clone()
        if not element then error('Attempt to clone non-archivable instance') end
    end
    -- Defaults
    if typeof(class) == 'string' and Defaults[class] then
        for k, v in pairs(Defaults[class]) do
            element[k] = v
        end
    end
    -- Reset default BackgroundTransparency
    if
        props
        and props.BackgroundColor3
        and Utils:HasProperty(element, 'BackgroundTransparency')
    then
        element.BackgroundTransparency = 0
    end

    -- Handle cached reactive props
    if Cache.Elements[baseInstance] ~= nil then
        for k, v in pairs(Cache.Elements[baseInstance].Reactive) do
            props[k] = v.Dep
        end
        for k, v in pairs(Cache.Elements[baseInstance].Modes) do
            props[Mode.Mode(k)] = v
        end
        for k, v in pairs(Cache.Elements[baseInstance].Events) do
            props[k] = v.Function
        end
    end

    -- Set props
    for k, v in pairs(props) do
        -- Mode
        if k == 'Modes' then continue end
        if Utils:IsMode(k) then
            modes[k._ModeName] = v
            cache.Modes[k._ModeName] = v
            continue
        end

        local propExists = pcall(function()
            return element[k] ~= nil
        end)
        if not propExists then continue end
        local expType = typeof(element[k])

        if Utils:IsState(v) then
            -- State (shorthand)
            props[k] = Requires(v, function(value)
                return value
            end)
            v = props[k]
        end

        if Utils:IsStateBinding(v) then
            -- Binding
            props[k] = Requires(v._State, function(value)
                return value
            end)
            props[k]._Binded = true
            v = props[k]
        end

        if Utils:IsDependency(v) then
            -- Dependency
            local def = defaultValues[expType] or nil

            local unsubscribe = v._Object:Subscribe(function(value)
                element[k] = v._Binding(value) or def
            end)

            cache.Reactive[k] = {
                Unsubscribe = unsubscribe,
                Dep = v,
            }
        end

        if expType == 'RBXScriptSignal' then
            -- Event
            cache.Events[k] = { Function = v }
        end
    end
    local notEmpty = false
    for _, n in pairs(cache) do
        for _ in pairs(n) do
            notEmpty = true
        end
    end
    if notEmpty == true then Cache.Elements[element] = cache end
    Props:SetProps(element, props)

    if parent then element.Parent = parent end
    -- Automatic LayoutOrder (starts indexing from 1)
    if children then
        local allChildren: { Instance } = typeof(children) == 'Instance'
                and { children }
            or children
        for index, child in allChildren do
            if child == nil or child == false then return end
            pcall(function()
                if child.LayoutOrder == 0 then child.LayoutOrder = index end
            end)
            child.Parent = element
        end
    end
    -- Modes
    if element.Parent then Mode:Watch(element, modes, props.Modes or {}) end

    -- Cache
    cache.ModeDefinitions = props.Modes or {}
    -- Cache.Elements[element] = cache
    element.Destroying:Connect(function()
        Cleanup(element, cache)
    end)

    return element
end

function Cleanup(element: Instance, data)
    -- Remove node
    if Cache.Elements[element] then Cache.Elements[element] = nil end
    -- Unsubscribe from states
    for _, d in pairs(data.Reactive) do
        d.Unsubscribe()
    end
end

return CreateElement --[[ ::
	Create<'TextLabel', TextLabel>
	& Create<'TextButton', TextButton>
	& Create<'ImageButton', ImageButton>
	& Create<'ImageLabel', ImageLabel>
	& Create<'Frame', Frame> ]]
