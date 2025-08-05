type AnimationOptions = {
    EasingStyle: Enum.EasingStyle?,
    EasingDirection: Enum.EasingDirection?,
    Repeat: number?,
    Reverse: boolean?,
    Delay: number?,
}

function Animation(duration: number, properties: {}, options: AnimationOptions?)
    if not options then options = {} end
    return {
        _Type = 'ANIMATION',
        _Tween_Props = properties or {},
        _Tween_Info = TweenInfo.new(
            duration,
            options and options.EasingStyle or nil,
            options and options.EasingDirection or nil,
            options and options.Repeat or nil,
            options and options.Reverse or nil,
            options and options.Delay or nil
        ),
    }
end

return Animation
