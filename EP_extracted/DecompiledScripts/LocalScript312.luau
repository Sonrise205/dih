local l_VariousFunctions_0 = require(game.ReplicatedStorage:WaitForChild("VariousFunctions"));
local v1 = require(game.ReplicatedStorage.Inventory);
local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v4 = Color3.new(l_BackgroundColor3_0.r * 0.867, l_BackgroundColor3_0.g * 0.867, l_BackgroundColor3_0.b * 0.867);
local l_catalog_0 = workspace.WorkspaceVals.catalog;
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local l_Name_0 = l_Parent_0.Name;
l_Parent_0.MouseEnter:connect(function() --[[ Line: 11 ]]
    -- upvalues: l_Parent_0 (copy), v4 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v4
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v8) --[[ Line: 21 ]]
    -- upvalues: l_Parent_0 (copy), v4 (copy)
    if v8.UserInputType == Enum.UserInputType.Touch and v8.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v4
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 33 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v9) --[[ Line: 43 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    if v9.UserInputType == Enum.UserInputType.MouseButton1 or v9.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end;
end);
l_Parent_0.MouseButton1Click:connect(function() --[[ Line: 55 ]]
    -- upvalues: l_Parent_0 (copy), v1 (copy), l_LocalPlayer_0 (copy), l_Name_0 (copy), l_BackgroundColor3_0 (copy), l_VariousFunctions_0 (copy), l_catalog_0 (copy)
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Position = UDim2.new(0.5, 0, 1.425, 0);
    local v10 = v1.getamount(l_LocalPlayer_0, l_Name_0);
    if l_Name_0 == "Robux logos" then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.LocalScript.Enabled = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
        if string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Owned") or l_Parent_0.coins.ImageLabel.itemprice.Text == "" or string.sub(l_Parent_0.coins.ImageLabel.itemprice.Text, 1, 1) == "x" then
            if v10 > 1 then
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v10 .. ")";
            else
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
            end;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
            local l_BackgroundColor3_1 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_1.r * 0.75, l_BackgroundColor3_1.g * 0.75, l_BackgroundColor3_1.b * 0.75);
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSansLight;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Equip";
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
            if workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "pet" or workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "effect" then
                if workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "pet" and game.Players.LocalPlayer.dualpets.Value or workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "effect" and game.Players.LocalPlayer.dualeffects.Value then
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.Text = "Equip";
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.TextColor3 = Color3.new(1, 1, 1);
                else
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.Text = "Equip";
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.TextColor3 = Color3.fromRGB(115, 115, 115);
                end;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = true;
            else
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
            end;
        elseif string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Equipped") then
            if workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "pet" or workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "effect" then
                if v10 > 1 then
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v10 .. ")";
                else
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
                end;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
                local l_BackgroundColor3_2 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_2.r * 0.75, l_BackgroundColor3_2.g * 0.75, l_BackgroundColor3_2.b * 0.75);
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSansLight;
                if l_LocalPlayer_0.Misc.petselected.Value == l_Name_0 or l_LocalPlayer_0.Misc.effectselected.Value == l_Name_0 then
                    if workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "pet" and game.Players.LocalPlayer.dualpets.Value or workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "effect" and game.Players.LocalPlayer.dualeffects.Value then
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.Text = "Equip";
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.TextColor3 = Color3.new(1, 1, 1);
                    else
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.Text = "Equip";
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.TextColor3 = Color3.fromRGB(115, 115, 115);
                    end;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Unequip";
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.TextColor3 = Color3.new(1, 1, 1);
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = true;
                else
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Equip";
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainblue.Value;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
                    if workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "pet" and game.Players.LocalPlayer.dualpets.Value or workspace.WorkspaceVals.catalog[l_Name_0].cat.Value == "effect" and game.Players.LocalPlayer.dualeffects.Value then
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.Text = "Unequip";
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.TextColor3 = Color3.new(1, 1, 1);
                    else
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.Text = "Equip";
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maindarkblue.Value;
                        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.TextLabel.TextColor3 = Color3.fromRGB(115, 115, 115);
                    end;
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = true;
                end;
            else
                if v10 > 1 then
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v10 .. ")";
                else
                    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
                end;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
                local l_BackgroundColor3_3 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_3.r * 0.75, l_BackgroundColor3_3.g * 0.75, l_BackgroundColor3_3.b * 0.75);
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSansLight;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Unequip";
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainred.Value;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
            end;
        else
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = true;
            local v14 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v14 / 2, 0, 0);
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Position = UDim2.new(0.5, -2 + v14 / 2, 0.07, 0);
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
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "";
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
            if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
            end;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
        end;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
        if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
        end;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
        return;
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = true;
        local v15 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v15 / 2, 0, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Position = UDim2.new(0.5, -2 + v15 / 2, 0.07, 0);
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
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
        if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
        end;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
        if l_catalog_0[l_Name_0]:FindFirstChild("giftid") then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = true;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.LocalScript.Enabled = true;
            return;
        else
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = false;
            return;
        end;
    end;
end);