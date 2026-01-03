m = script.Parent;
m:WaitForChild("cutter");
as = m.cutter.AbsoluteSize;
op1 = m.cutter.Position;
m.cutter:WaitForChild("subframe");
m.cutter.subframe:WaitForChild("frame");
m.cutter.subframe.frame:WaitForChild("logo");
m.cutter.subframe.frame.logo:WaitForChild("f1");
m.cutter.subframe.frame.logo:WaitForChild("f2");
op2 = m.cutter.subframe.frame.Position;
m.cutter.subframe.frame.logo.f1.Rotation = 0;
m.cutter.subframe.frame.logo.f2.Rotation = 0;
task.spawn(function() --[[ Line: 13 ]]
    task.delay(0.6, function() --[[ Line: 14 ]]

    end);
    for _ = 1, 50 do
        game:GetService("TweenService"):Create(m.cutter.subframe.frame.loading.image, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
            Rotation = m.cutter.subframe.frame.loading.image.Rotation + 90
        }):Play();
        wait(0.2);
    end;
end);
d = 0.75;
m.cutter.Position = UDim2.new(-1.5, 0, 0.5, 0);
m.cutter.subframe.frame.Position = UDim2.new(1.5, 0, 0.5, 0);
task.wait(0);
i = 0;
dt = 0;
while i < 1 do
    i = math.min(1, i + dt / d);
    m.cutter.Position = UDim2.new(-1.5 + i * 2, 0, 0.5, 0);
    m.cutter.subframe.frame.Position = UDim2.new(1.5 - i, 0, 0.5, 0);
    dt = task.wait(0);
end;
m.cutter.Position = UDim2.new(0.5, 0, 0.5, 0);
m.cutter.subframe.frame.Position = UDim2.new(0.5, 0, 0.5, 0);
task.wait(1.5);
i = 0;
dt = 0;
while i < 1 do
    i = math.min(1, i + dt / d);
    m.cutter.Position = UDim2.new(0.5 + i * 2, 0, 0.5, 0);
    m.cutter.subframe.frame.Position = UDim2.new(0.5 - i, 0, 0.5, 0);
    dt = task.wait(0);
end;
task.wait(0);
m.cutter.Position = op1;
m.cutter.subframe.frame.Position = op2;
m:Destroy();