local CreateElement = require(script.Parent)

--[=[
Shorthand syntax for `CreateElement`. This should be used without parenthesis. Childen can be added by adding the `Children` property inside props. To set the parent element, use the built-in `Parent` prop.
```luau
Create 'TextLabel' {
	Text = 'Hello, world!',
	Parent = workspace
	Children = {
		Create 'UICorner' {
			CornerRadius = { 0, 5 }
		}
	}
}
```
This is equivalent to:
```luau
CreateElement('TextLabel', {
	Text = 'Hello, world!'
}, {
	CreateElement('UICorner', {
		CornerRadius = { 0, 5 } 
	})
}, workspace)
```
]=]
function Create(
    class: string | Instance | ({ [string]: any }) -> Instance
): (props: {}?) -> Instance
    return function(props: {}?)
        local children: { Instance }?
        props = props or { Children = nil }
        if props.Children ~= nil then
            children = props.Children
            props.Children = nil
        end
        return CreateElement(class, props, children) :: Instance
    end
end

return Create
