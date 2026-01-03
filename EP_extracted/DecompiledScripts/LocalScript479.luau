script.Parent.MouseButton1Click:connect(function() --[[ Line: 1 ]]
    for _, v1 in pairs(script.Parent.Parent.Parent.Parent.Parent:GetChildren()) do
        if v1:FindFirstChild("inside") then
            for _, v3 in pairs(v1.inside:GetChildren()) do
                if v3.Name ~= "TextLabel" and v3.Name ~= "SubLabel" then
                    v3.BackgroundTransparency = 1;
                    v3.ZIndex = 8;
                    v3.ImageButton.ZIndex = 8;
                end;
            end;
        end;
    end;
    script.Parent.ZIndex = 9;
    script.Parent.Parent.ZIndex = 9;
    script.Parent.Parent.BackgroundTransparency = 0;
    script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.cmini.Value = script.Parent.Parent.Parent.Parent.Name;
    script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.cmap.Value = script.Parent.Parent.mapn.Value;
    script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.hasc.Value = true;
    script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.choosembutton.hovering.Disabled = false;
    script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.choosembutton.buttonon.Value = true;
end);
script.Parent.MouseEnter:connect(function() --[[ Line: 23 ]]
    game:GetService("TweenService"):Create(script.Parent, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = Color3.new(0.75, 0.75, 0.75)
    }):Play();
end);
script.Parent.InputBegan:connect(function(v4) --[[ Line: 27 ]]
    if v4.UserInputType == Enum.UserInputType.Touch and v4.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(script.Parent, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = Color3.new(0.75, 0.75, 0.75)
        }):Play();
    end;
end);
script.Parent.MouseLeave:connect(function() --[[ Line: 33 ]]
    game:GetService("TweenService"):Create(script.Parent, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = Color3.new(1, 1, 1)
    }):Play();
end);
script.Parent.InputEnded:connect(function() --[[ Line: 37 ]]
    game:GetService("TweenService"):Create(script.Parent, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = Color3.new(1, 1, 1)
    }):Play();
end);