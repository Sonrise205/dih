local l_VariousFunctions_0 = require(game.ReplicatedStorage:WaitForChild("VariousFunctions"));
local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v3 = Color3.new(l_BackgroundColor3_0.r * 0.867, l_BackgroundColor3_0.g * 0.867, l_BackgroundColor3_0.b * 0.867);
local l_catalog_0 = workspace.WorkspaceVals.catalog;
local l_LocalPlayer_0 = game.Players.LocalPlayer;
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
    -- upvalues: l_Parent_0 (copy), l_Name_0 (copy), l_BackgroundColor3_0 (copy), l_LocalPlayer_0 (copy), l_catalog_0 (copy), l_VariousFunctions_0 (copy)
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.TextStrokeTransparency = 0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.TextColor3 = Color3.new(1, 1, 1);
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemcat.Text = l_Parent_0.cat.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    local v9 = inventory.getamount(l_LocalPlayer_0, l_Name_0);
    if string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Owned") or l_Parent_0.coins.ImageLabel.itemprice.Text == "" or string.sub(l_Parent_0.coins.ImageLabel.itemprice.Text, 1, 1) == "x" then
        if v9 > 1 then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v9 .. ")";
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
            if v9 > 1 then
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v9 .. ")";
            else
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
            end;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
            local l_BackgroundColor3_2 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_2.r * 0.75, l_BackgroundColor3_2.g * 0.75, l_BackgroundColor3_2.b * 0.75);
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSansLight;
            if l_LocalPlayer_0.Misc.petselected.Value == l_Name_0 or l_LocalPlayer_0.Misc.effectselected.Value == l_Name_0 then
                if l_LocalPlayer_0.Misc.petselected2.Value ~= l_Name_0 and l_LocalPlayer_0.Misc.effectselected2.Value ~= l_Name_0 then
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
            end;
            if l_LocalPlayer_0.Misc.petselected2.Value == l_Name_0 or l_LocalPlayer_0.Misc.effectselected2.Value == l_Name_0 then
                if l_LocalPlayer_0.Misc.petselected.Value ~= l_Name_0 and l_LocalPlayer_0.Misc.effectselected.Value ~= l_Name_0 then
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
                end;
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
            if v9 > 1 then
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v9 .. ")";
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
    elseif l_LocalPlayer_0.Misc.eggos.Value >= l_catalog_0[l_Name_0].price.Value then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value) .. " Eggs";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_4 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_4.r * 0.75, l_BackgroundColor3_4.g * 0.75, l_BackgroundColor3_4.b * 0.75);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSans;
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
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "Find Eggs while playing minigames";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value) .. " Eggs";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_5 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_5.r * 0.75, l_BackgroundColor3_5.g * 0.75, l_BackgroundColor3_5.b * 0.75);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSans;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Purchase";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.TextStrokeTransparency = 1;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.TextColor3 = Color3.new(0.2, 0.2, 0.2);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.maingrey.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
    if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Position = UDim2.new(0.5, 0, 1.425, 0);
    if l_Parent_0:FindFirstChild("title") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.realitemname.Value = l_Parent_0.realitemname.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemcat.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = "Title";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = "";
        local v15 = l_Parent_0.title:Clone();
        if string.len(v15.Text) > 12 and string.match(v15.Text, " ") then
            v15.Size = UDim2.new(math.clamp(v15.Size.X.Scale * 0.2 * 13.333333333333334, 0, 0.9), 0, 0.207, 0);
        else
            v15.Size = UDim2.new(math.clamp(v15.Size.X.Scale * 0.2 * 13.333333333333334, 0, 0.9), 0, v15.Size.Y.Scale / 0.9, 0);
        end;
        for _, v17 in pairs(v15:GetDescendants()) do
            if v17:IsA("TextLabel") or v17:IsA("ImageLabel") then
                v17.ZIndex = v17.ZIndex - v15.ZIndex + l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ZIndex;
            end;
        end;
        v15.ZIndex = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ZIndex;
        v15.Parent = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic;
    end;
end);