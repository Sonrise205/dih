local l_TweenService_0 = game:GetService("TweenService");
l_TweenService_0:Create(script.Parent:WaitForChild("Frame"):WaitForChild("TextLabel"), TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0, 0, 0, 0)
}):Play();
wait(10);
l_TweenService_0:Create(script.Parent:WaitForChild("Frame"):WaitForChild("TextLabel"), TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0, 0, 1, 0)
}):Play();
wait(1);
script.Parent:Destroy();