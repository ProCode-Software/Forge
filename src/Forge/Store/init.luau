local CreateState = require(script.Parent.State)
local cache = require(script.Parent.Cache)
local module = {}
type State = CreateState.State

-- Sets the value of a global store
function module.SetStore(key: any, value: any)
    if cache.Stores[key] ~= nil then
        (cache.Stores[key] :: State):Set(value)
    else
        cache.Stores[key] = CreateState(value)
    end
end

-- Returns the global `State` with `key`
function module.GetStore(key: any): State
    if cache.Stores[key] == nil then cache.Stores[key] = CreateState() end
    return cache.Stores[key]
end

-- Returns a table of all global stores
function module.GetAllStores(): { [any]: State }
    return cache.Stores
end

return module
