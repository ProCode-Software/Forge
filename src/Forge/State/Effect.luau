local Cache = require(script.Parent.Parent.Cache)
local State = require(script.Parent)

--[=[
Calls `callback` when a State changes. Returns a function to unsubscribe

```luau
local state = CreateState(0)

Effect(function()
	print(state.Value)
end)

while task.wait(1) do
	state.Value += 1
end
```
]=]
function Effect(callback: () -> ()): () -> ()
    table.insert(Cache.Watchers, callback)

    -- Unsubscribes
    return function()
        table.remove(Cache.Watchers, table.find(callback))
    end
end

return Effect
