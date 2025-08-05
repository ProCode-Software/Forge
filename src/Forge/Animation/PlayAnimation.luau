local TweenService = game:GetService('TweenService')

function PlayAnimation(instance: Instance, props: {}, info: TweenInfo): Tween
    local tween = TweenService:Create(instance, info, props)
    tween:Play()
    return tween
end

return PlayAnimation
