local BuiltIn, Mode = {}, {}

function Mode:Inverse(item1: { string }, item2: { string })
    return {
        Begin = typeof(item1) == 'string' and { item1 } or item1,
        End = typeof(item2) == 'string' and { item2 } or item2,
    }
end

BuiltIn.Hover = {} --Mode:Inverse('MouseEnter', 'MouseLeave')
BuiltIn.Active = {} -- Mode:Inverse({ 'MouseButton1Up', 'TouchTap' }, 'MouseButton1Down')
BuiltIn.Focus = Mode:Inverse('Focused', 'FocusLost')

return BuiltIn
