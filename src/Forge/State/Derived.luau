local CreateState = require(script.Parent)
type State = CreateState.State

-- Returns a new State with the value of `callback` using `state`.
-- This can be used to compute a value from a State.
function Derived(state: State, callback: (value: any) -> ())
    local newState = CreateState(callback(state.Value))
    state:Subscribe(function(v)
        newState:Set(callback(v))
    end)
    return newState
end

return Derived
