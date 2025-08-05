--!strict
local Forge = {
    CreateElement = require(script.Element),
    Create = require(script.Element.Create),

    CreateState = require(script.State),
    Requires = require(script.State.Requires).Requires,
    Bind = require(script.State.Requires).Bind,
    Derived = require(script.State.Derived),
    Effect = require(script.State.Effect),

    Animation = require(script.Animation),
    PlayAnimation = require(script.Animation.PlayAnimation),

    GetStore = require(script.Store).GetStore,
    SetStore = require(script.Store).SetStore,
    GetAllStores = require(script.Store).GetAllStores,

    Cache = require(script.Cache),

    Mode = require(script.Element.Mode.Mode).Mode,
    DefineStateMode = require(script.Element.Mode.Define).DefineStateMode,
    DefineToggleMode = require(script.Element.Mode.Define).DefineToggleMode,
    SetMode = require(script.Element.Mode.Define).SetMode,
}

return table.freeze(Forge)
