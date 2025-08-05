local State = require(script.Parent)

export type StateRequires = {
    _Object: any,
    _Binding: (value: any) -> (),
}
export type StateBinding = {
    _Type: 'STATE_BINDING',
    _State: State.State,
}
-- Makes a property depend on the value of a `State`.
-- This can be used for creating components with properties that depend on a reactive variable
function Requires(state: State.State, callback: (value: any) -> ()): StateRequires
    return {
        _Object = state,
        _Binding = callback,
    }
end

-- Creates a two-way binding between a `State` and a property
function Bind(state: State.State): StateBinding
    return {
        _Type = 'STATE_BINDING',
        _State = state,
    }
end

return { Requires = Requires, Bind = Bind }
