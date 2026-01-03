local l_Parent_0 = script.Parent;
local _ = l_Parent_0:WaitForChild("buttonon");
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v3 = Color3.new(l_BackgroundColor3_0.r * 0.75, l_BackgroundColor3_0.g * 0.75, l_BackgroundColor3_0.b * 0.75);
l_Parent_0.tlCorner.ImageLabel.ImageColor3 = l_BackgroundColor3_0;
l_Parent_0.tlCorner.ImageLabel.Frame.BackgroundColor3 = l_BackgroundColor3_0;
l_Parent_0.trCorner.ImageLabel.ImageColor3 = l_BackgroundColor3_0;
l_Parent_0.trCorner.ImageLabel.Frame.BackgroundColor3 = l_BackgroundColor3_0;
l_Parent_0.MouseEnter:connect(function() --[[ Line: 11 ]]
    -- upvalues: l_Parent_0 (copy), v3 (copy)
    game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = v3
    }):Play();
    game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v3
    }):Play();
    game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = v3
    }):Play();
    game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v3
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v4) --[[ Line: 17 ]]
    -- upvalues: l_Parent_0 (copy), v3 (copy)
    if v4.UserInputType == Enum.UserInputType.Touch and v4.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = v3
        }):Play();
        game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v3
        }):Play();
        game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = v3
        }):Play();
        game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v3
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 25 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = l_BackgroundColor3_0
    }):Play();
    game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
    game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = l_BackgroundColor3_0
    }):Play();
    game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v5) --[[ Line: 31 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    if v5.UserInputType == Enum.UserInputType.MouseButton1 or v5.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_0
        }):Play();
        game:GetService("TweenService"):Create(l_Parent_0.tlCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
        game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageColor3 = l_BackgroundColor3_0
        }):Play();
        game:GetService("TweenService"):Create(l_Parent_0.trCorner.ImageLabel.Frame, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end;
end);