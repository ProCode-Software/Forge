local Mode = require(script.Parent.Mode)
local State = require(script.Parent.Parent.Parent.State)

type ModeAttributes = Mode.ModeAttributes
type State = State.State

local module = {}

function module.DefineStateMode(
    state: State,
    expression: ((value: any) -> boolean)?
): ModeAttributes
    return {
        State = state,
        Expression = expression,
    }
end

function module.DefineToggleMode(
    beginEvents: string | { string },
    endEvents: string | { string }
): ModeAttributes
    return {
        Begin = typeof(beginEvents) == 'string' and { beginEvents } or beginEvents,
        End = typeof(endEvents) == 'string' and { endEvents } or endEvents,
    }
end

function module.SetMode(
    instance: Instance,
    modeName: any,
    value: boolean | State
)
end

return module
