local l_TweenService_0 = game:GetService("TweenService");
local v1 = Instance.new("ViewportFrame", script.Parent);
v1.Size = UDim2.new(1, 0, 1, 0);
v1.Position = UDim2.new(0, 0, -1, -36);
v1.BackgroundTransparency = 1;
v1.BorderSizePixel = 0;
local l_TextLabel_0 = Instance.new("TextLabel");
l_TextLabel_0.AnchorPoint = Vector2.new(0.5, 0.5);
l_TextLabel_0.Size = UDim2.new(0.75, 0, 0.25, 0);
l_TextLabel_0.Position = UDim2.new(0.5, 0, -0.125, 0);
l_TextLabel_0.BackgroundTransparency = 1;
l_TextLabel_0.BorderSizePixel = 0;
l_TextLabel_0.TextScaled = true;
l_TextLabel_0.Font = Enum.Font.GothamSemibold;
l_TextLabel_0.TextColor3 = Color3.new(1, 1, 1);
l_TextLabel_0.TextStrokeColor3 = Color3.new(0, 0, 0);
l_TextLabel_0.TextStrokeTransparency = 0;
if script.Parent.which.Value == "egg" then
    l_TextLabel_0.Text = "Eggcient Woolly Mammoth collected!";
elseif script.Parent.which.Value == "adminegg" then
    l_TextLabel_0.Text = "Eggmin 2019 collected!";
else
    l_TextLabel_0.Text = "Video Star Egg collected!";
end;
l_TextLabel_0.ZIndex = 2;
l_TextLabel_0.Parent = script.Parent;
local v3 = nil;
v3 = if script.Parent.which.Value == "egg" then game.ReplicatedStorage.egghuntstuff.egg:clone() else if script.Parent.which.Value == "adminegg" then game.ReplicatedStorage.egghuntstuff.adminegg:clone() else game.ReplicatedStorage.egghuntstuff.influenceregg:clone();
v3.Parent = v1;
v3.Position = Vector3.new(0, 0, 0, 0);
local v4 = Instance.new("Camera", v1);
v1.CurrentCamera = v4;
v4.CFrame = CFrame.new(Vector3.new(0, 0.5, -3, 0), v3.Position);
l_TweenService_0:Create(v1, TweenInfo.new(2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
    Position = UDim2.new(0, 0, 0, 0)
}):Play();
wait(0.2);
l_TweenService_0:Create(l_TextLabel_0, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, 0, 0.7, 0)
}):Play();
wait(5);
l_TweenService_0:Create(l_TextLabel_0, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, 0, 1.125, 0)
}):Play();
wait(0.2);
l_TweenService_0:Create(v1, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
    Position = UDim2.new(0, 0, 1, 0)
}):Play();
wait(1);
script.Parent:Destroy();