local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v2 = Color3.new(l_BackgroundColor3_0.r * 0.867, l_BackgroundColor3_0.g * 0.867, l_BackgroundColor3_0.b * 0.867);
l_Parent_0.MouseEnter:connect(function() --[[ Line: 5 ]]
    -- upvalues: l_Parent_0 (copy), v2 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v2
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v3) --[[ Line: 15 ]]
    -- upvalues: l_Parent_0 (copy), v2 (copy)
    if v3.UserInputType == Enum.UserInputType.Touch and v3.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v2
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 27 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v4) --[[ Line: 37 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    if v4.UserInputType == Enum.UserInputType.MouseButton1 or v4.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end;
end);
l_Parent_0.MouseButton1Click:connect(function() --[[ Line: 49 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Position = UDim2.new(0.5, 0, 1.425, 0);
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = "30 Coins";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Free";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
    local l_BackgroundColor3_1 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_1.r * 0.75, l_BackgroundColor3_1.g * 0.75, l_BackgroundColor3_1.b * 0.75);
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSans;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Watch";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainyellow.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "Watch a video ad to receive 30 Coins for free.";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
    if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
end);