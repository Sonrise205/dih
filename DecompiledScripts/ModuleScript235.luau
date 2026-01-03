step = game:GetService("RunService").RenderStepped;
ts = game:GetService("TweenService");
return function(_, v1) --[[ Line: 4 ]]
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Value = 0.9;
    local l_NumberValue_1 = Instance.new("NumberValue");
    l_NumberValue_1.Value = 0.75;
    local v4 = ts:Create(l_NumberValue_0, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Value = 0.1
    });
    v4:Play();
    local v5 = nil;
    delay(0.8, function() --[[ Line: 12 ]]
        -- upvalues: v5 (ref), l_NumberValue_1 (copy)
        v5 = ts:Create(l_NumberValue_1, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Value = 0
        });
        v5:Play();
    end);
    local l_UIGradient_0 = script.Parent:WaitForChild("UIGradient");
    local v7 = 0;
    local v8 = 0;
    while v1 and v1.Health > 0 do
        v7 = v7 + v8;
        l_UIGradient_0.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), 
            NumberSequenceKeypoint.new(l_NumberValue_0.Value, l_NumberValue_1.Value), 
            NumberSequenceKeypoint.new(1, 1)
        });
        v8 = wait(0.016666666666666666);
    end;
    v4:Cancel();
    v5:Cancel();
end;