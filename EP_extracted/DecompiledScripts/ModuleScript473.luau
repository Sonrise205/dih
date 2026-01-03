step = game:GetService("RunService").RenderStepped;
cfa = CFrame.Angles;
cfn = CFrame.new;
rad = math.rad;
sin = math.sin;
abs = math.abs;
return function(_, v1) --[[ Line: 9 ]]
    local l_UIGradient_0 = script.Parent:WaitForChild("UIGradient");
    local v3 = 0;
    while v1 and v1.Health > 0 do
        local _ = tick();
        l_UIGradient_0.Rotation = l_UIGradient_0.Rotation + v3 * 2.5;
        v3 = wait(0.016666666666666666);
    end;
end;