local l_Parent_0 = script.Parent;
l_Parent_0.MouseEnter:connect(function() --[[ Line: 2 ]]
    -- upvalues: l_Parent_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1.2, 1.2)
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v1) --[[ Line: 5 ]]
    -- upvalues: l_Parent_0 (copy)
    if v1.UserInputType == Enum.UserInputType.Touch and v1.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1.2, 1.2)
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 10 ]]
    -- upvalues: l_Parent_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1, 1)
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v2) --[[ Line: 13 ]]
    -- upvalues: l_Parent_0 (copy)
    if v2.UserInputType == Enum.UserInputType.MouseButton1 or v2.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 1)
        }):Play();
    end;
end);