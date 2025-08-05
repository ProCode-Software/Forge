local Cache = require(script.Parent.Cache)

export type StateSubscription = (value: any) -> ()

export type State = {
    _Type: 'STATE',
    Value: any,
    Set: (self: State, value: any) -> (),
    Subscribe: (self: State, callback: StateSubscription) -> () -> (),
    _Subscribers: { StateSubscription },
}

-- Creates a new state with an optional `defaultValue`
-- @class State
function CreateState(defaultValue: any?): State
    local State = {
        _Type = 'STATE',
        _Subscribers = {},
        Value = defaultValue,
    } :: State

    -- Changes the value of the state and updates all subscribers.
    -- @return own state
    function State:Set(value: any)
        self.Value = value
        -- Call subscribers
        for _, sub in ipairs(self._Subscribers) do
            if typeof(sub) == 'function' then sub(value) end
        end
        -- Call global subscribers
        Cache:DispatchWatchers()
    end

    -- Subscribes to a state
    -- @return A function to unsubscribe from the state
    function State:Subscribe(callback: (value: any) -> ())
        table.insert(self._Subscribers, callback)
        -- Unsubscribes from the state
        return function()
            local index = table.find(self._Subscribers, callback)
            if index then table.remove(self._Subscribers, index) end
        end
    end

    return State
end

return CreateState
