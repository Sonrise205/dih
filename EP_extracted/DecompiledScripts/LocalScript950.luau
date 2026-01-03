local l_VariousFunctions_0 = require(game.ReplicatedStorage:WaitForChild("VariousFunctions"));
local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v3 = Color3.new(l_BackgroundColor3_0.r * 0.867, l_BackgroundColor3_0.g * 0.867, l_BackgroundColor3_0.b * 0.867);
local l_catalog_0 = workspace.WorkspaceVals.catalog;
local _ = game.Players.LocalPlayer;
local l_Name_0 = l_Parent_0.Name;
l_Parent_0.MouseEnter:connect(function() --[[ Line: 10 ]]
    -- upvalues: l_Parent_0 (copy), v3 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v3
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v7) --[[ Line: 20 ]]
    -- upvalues: l_Parent_0 (copy), v3 (copy)
    if v7.UserInputType == Enum.UserInputType.Touch and v7.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v3
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 32 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v8) --[[ Line: 42 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    if v8.UserInputType == Enum.UserInputType.MouseButton1 or v8.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end;
end);
l_Parent_0.MouseButton1Click:connect(function() --[[ Line: 54 ]]
    -- upvalues: l_Parent_0 (copy), l_Name_0 (copy), l_BackgroundColor3_0 (copy), l_VariousFunctions_0 (copy), l_catalog_0 (copy)
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
    if l_Name_0 == "VIP Pass" then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = "VIP";
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    if string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Owned") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_1 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_1.r * 0.75, l_BackgroundColor3_1.g * 0.75, l_BackgroundColor3_1.b * 0.75);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSansLight;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = false;
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = true;
        local v10 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v10 / 2, 0, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Position = UDim2.new(0.5, -2 + v10 / 2, 0.07, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextColor3 = Color3.new(0.5215686274509804, 0.9607843137254902, 0.6392156862745098);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextStrokeColor3 = Color3.new(0.17647058823529413, 0.17647058823529413, 0.17647058823529413);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Font = Enum.Font.SourceSans;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Purchase";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingreen.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    if l_catalog_0[l_Name_0]:FindFirstChild("giftid") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.LocalScript.Enabled = true;
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = false;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = l_catalog_0[l_Name_0].desc.Value;
    if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Position = UDim2.new(0.5, 0, 1.425, 0);
end);