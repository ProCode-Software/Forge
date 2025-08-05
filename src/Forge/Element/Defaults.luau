type Defaults = {
    TextLabel: TextLabel,
    TextButton: TextButton,
    ImageLabel: ImageLabel,
    ImageButton: ImageButton,
    Frame: Frame,
    CanvasGroup: CanvasGroup,
    ScrollingFrame: ScrollingFrame,
    TextBox: TextBox,
    UICorner: UICorner,
    UIPadding: UIPadding,
    UIFlexItem: UIFlexItem,
    UIListLayout: UIListLayout,
    UIStroke: UIStroke,
    UIGradient: UIGradient,
    Part: Part,
    BillboardGui: BillboardGui,
    SurfaceGui: SurfaceGui,
}
local defaults: Defaults = {}

defaults.TextLabel = {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = 'Label',
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left,
    FontFace = Font.fromEnum(Enum.Font.BuilderSans),
}

defaults.TextBox = {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = '',
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left,
    FontFace = Font.fromEnum(Enum.Font.BuilderSans),
}

defaults.Frame = {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.fromOffset(100, 100),
}

defaults.ImageLabel = {
    Active = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.fromOffset(100, 100),
}

defaults.ImageButton = {
    Active = true,
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.fromOffset(100, 100),
}

defaults.TextButton = {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = 'Button',
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Center,
    FontFace = Font.fromEnum(Enum.Font.BuilderSans),
}

defaults.ScrollingFrame = {
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.fromScale(1, 1),
    AutomaticCanvasSize = 'XY',
    ScrollBarThickness = 10,
    CanvasSize = UDim2.fromScale(0, 0),
    ScrollingDirection = 'Y',
}

defaults.UIListLayout = { SortOrder = 'LayoutOrder' }

return defaults
