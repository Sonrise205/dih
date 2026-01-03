step = game:GetService("RunService").RenderStepped;
ts = game:GetService("TweenService");
v1 = Color3.fromRGB(0, 255, 127);
v2 = Color3.fromRGB(255, 170, 255);
return function(_, v1_) --[[ Line: 6 ]]
    local l_Color3Value_0 = Instance.new("Color3Value");
    l_Color3Value_0.Value = v1;
    local l_Color3Value_1 = Instance.new("Color3Value");
    l_Color3Value_1.Value = v1;
    local v4 = ts:Create(l_Color3Value_0, TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Value = v2
    });
    local v5 = ts:Create(l_Color3Value_1, TweenInfo.new(5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Value = v2
    });
    v4:Play();
    task.delay(2.5, function() --[[ Line: 14 ]]
        -- upvalues: v5 (copy)
        v5:Play();
    end);
    local l_UIGradient_0 = script.Parent:WaitForChild("UIGradient");
    local v7 = 0;
    local v8 = 0;
    while v1_ and v1_.Health > 0 do
        v7 = v7 + v8;
        l_UIGradient_0.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, l_Color3Value_0.Value), 
            ColorSequenceKeypoint.new(1, l_Color3Value_1.Value)
        });
        v8 = task.wait(0);
    end;
    v4:Cancel();
    v5:Cancel();
end;