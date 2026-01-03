local l_VariousFunctions_0 = require(game.ReplicatedStorage:WaitForChild("VariousFunctions"));
local v1 = require(game.ReplicatedStorage.Inventory);
local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v4 = Color3.new(l_BackgroundColor3_0.r * 0.867, l_BackgroundColor3_0.g * 0.867, l_BackgroundColor3_0.b * 0.867);
local l_catalog_0 = workspace.WorkspaceVals.catalog;
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local l_Name_0 = l_Parent_0.Name;
l_Parent_0:GetAttributeChangedSignal("refresh"):Connect(function() --[[ Line: 11 ]]
    -- upvalues: l_BackgroundColor3_0 (ref), l_Parent_0 (copy), v4 (ref), l_Name_0 (ref)
    l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
    v4 = Color3.new(l_BackgroundColor3_0.r * 0.867, l_BackgroundColor3_0.g * 0.867, l_BackgroundColor3_0.b * 0.867);
    l_Name_0 = l_Parent_0.Name;
end);
l_Parent_0.MouseEnter:connect(function() --[[ Line: 17 ]]
    -- upvalues: l_Parent_0 (copy), v4 (ref)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v4
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v8) --[[ Line: 27 ]]
    -- upvalues: l_Parent_0 (copy), v4 (ref)
    if v8.UserInputType == Enum.UserInputType.Touch and v8.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v4
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 39 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (ref)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v9) --[[ Line: 49 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (ref)
    if v9.UserInputType == Enum.UserInputType.MouseButton1 or v9.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end;
end);
local function v21() --[[ Line: 61 ]] --[[ Name: ItemClick ]]
    -- upvalues: l_Parent_0 (copy), l_Name_0 (ref), l_BackgroundColor3_0 (ref), v1 (copy), l_LocalPlayer_0 (copy), l_catalog_0 (copy), l_VariousFunctions_0 (copy)
    if l_Parent_0.Parent.Parent.Parent.Name ~= "stufftems" then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.gift.Visible = false;
    end;
    if l_Parent_0.Parent.Parent.Parent.Name == "stufftems" and l_Parent_0.New.Visible and game.ReplicatedStorage.getnewitem:Invoke(l_Name_0) then
        game.ReplicatedStorage.wipenewitem:Fire(l_Name_0);
        l_Parent_0.New.Visible = false;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
    local l_l_Name_0_0 = l_Name_0;
    spawn(function() --[[ Line: 74 ]]
        -- upvalues: l_l_Name_0_0 (copy), l_Parent_0 (ref)
        local l_maker_0 = workspace.WorkspaceVals.catalog[l_l_Name_0_0]:FindFirstChild("maker");
        if l_maker_0 then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "By " .. l_maker_0.Value;
            return;
        else
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
            return;
        end;
    end);
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    local v12 = v1.getamount(l_LocalPlayer_0, l_Name_0);
    if l_Name_0 == "Drop Stars" and v12 == 0 then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "Favorite \226\173\144 Epic Minigames to unlock.";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_1 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_1.r * 0.75, l_BackgroundColor3_1.g * 0.75, l_BackgroundColor3_1.b * 0.75);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Font = Enum.Font.SourceSansLight;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Claim";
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
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Position = UDim2.new(0.5, 0, 1.59, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    elseif string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Owned") or l_Parent_0.coins.ImageLabel.itemprice.Text == "" or string.sub(l_Parent_0.coins.ImageLabel.itemprice.Text, 1, 1) == "x" then
        if v12 > 1 then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v12 .. ")";
        else
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
        end;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_2 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_2.r * 0.75, l_BackgroundColor3_2.g * 0.75, l_BackgroundColor3_2.b * 0.75);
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
            if v12 > 1 then
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v12 .. ")";
            else
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
            end;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
            local l_BackgroundColor3_3 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_3.r * 0.75, l_BackgroundColor3_3.g * 0.75, l_BackgroundColor3_3.b * 0.75);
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
            if v12 > 1 then
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v12 .. ")";
            else
                l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
            end;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
            local l_BackgroundColor3_4 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_4.r * 0.75, l_BackgroundColor3_4.g * 0.75, l_BackgroundColor3_4.b * 0.75);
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
    elseif l_LocalPlayer_0.Misc.points.Value >= l_catalog_0[l_Name_0].price.Value then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = true;
        local v17 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v17 / 2, 0, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Position = UDim2.new(0.5, -2 + v17 / 2, 0.07, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_5 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_5.r * 0.75, l_BackgroundColor3_5.g * 0.75, l_BackgroundColor3_5.b * 0.75);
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
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = true;
        local v19 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v19 / 2, 0, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Position = UDim2.new(0.5, -2 + v19 / 2, 0.07, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_6 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_6.r * 0.75, l_BackgroundColor3_6.g * 0.75, l_BackgroundColor3_6.b * 0.75);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Font = Enum.Font.SourceSans;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Get Coins";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "";
    if l_Name_0 ~= "Drop Stars" or v12 > 0 then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Position = UDim2.new(0.5, 0, 1.425, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
    end;
    if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
end;
local function v32() --[[ Line: 363 ]] --[[ Name: TitleClick ]]
    -- upvalues: l_Parent_0 (copy), l_Name_0 (ref), l_BackgroundColor3_0 (ref), v1 (copy), l_LocalPlayer_0 (copy), l_catalog_0 (copy), l_VariousFunctions_0 (copy)
    if l_Parent_0.Parent.Parent.Parent.Name ~= "stufftems" then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.RobuxImage.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = false;
    end;
    if l_Parent_0.Parent.Parent.Parent.Name == "stufftems" and l_Parent_0.New.Visible and game.ReplicatedStorage.getnewitem:Invoke(l_Name_0) then
        game.ReplicatedStorage.wipenewitem:Fire(l_Name_0);
        l_Parent_0.New.Visible = false;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemmaker.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = "Title";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    local v22 = v1.getamount(l_LocalPlayer_0, l_Name_0);
    if string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Owned") or l_Parent_0.coins.ImageLabel.itemprice.Text == "" or string.sub(l_Parent_0.coins.ImageLabel.itemprice.Text, 1, 1) == "x" then
        if v22 > 1 then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v22 .. ")";
        else
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
        end;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_7 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_7.r * 0.75, l_BackgroundColor3_7.g * 0.75, l_BackgroundColor3_7.b * 0.75);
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
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    elseif string.match(l_Parent_0.coins.ImageLabel.itemprice.Text, "Equipped") then
        if v22 > 1 then
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned (" .. v22 .. ")";
        else
            l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Owned";
        end;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_8 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_8.r * 0.75, l_BackgroundColor3_8.g * 0.75, l_BackgroundColor3_8.b * 0.75);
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
    elseif l_LocalPlayer_0.Misc.points.Value >= l_catalog_0[l_Name_0].price.Value then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = true;
        local v25 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v25 / 2, 0, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Position = UDim2.new(0.5, -2 + v25 / 2, 0.07, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_9 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_9.r * 0.75, l_BackgroundColor3_9.g * 0.75, l_BackgroundColor3_9.b * 0.75);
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
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Text = l_VariousFunctions_0.NumberToText(l_catalog_0[l_Name_0].price.Value);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Visible = true;
        local v27 = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.AbsoluteSize.X - l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextBounds.X;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Position = UDim2.new(0.5, v27 / 2, 0, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.CoinImage.Position = UDim2.new(0.5, -2 + v27 / 2, 0.07, 0);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextColor3 = Color3.new(1, 1, 1);
        local l_BackgroundColor3_10 = l_Parent_0.Parent.Parent.Parent.selecteditem.BackgroundColor3;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.TextStrokeColor3 = Color3.new(l_BackgroundColor3_10.r * 0.75, l_BackgroundColor3_10.g * 0.75, l_BackgroundColor3_10.b * 0.75);
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.itemprice.Font = Enum.Font.SourceSans;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.TextLabel.Text = "Get Coins";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.middle2.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.Frame.BackgroundColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.tlCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.trCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.blCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.brCorner.ImageLabel.ImageColor3 = workspace.WorkspaceVals.guicolors.mainturquoise.Value;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed.Visible = true;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.proceed2.Visible = false;
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.topdesc.Text = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = "";
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.realitemname.Value = l_Parent_0.realitemname.Value;
    if l_Parent_0.Parent.Parent.Parent.selecteditem.itempic:FindFirstChild("title") then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.title:Destroy();
    end;
    local v29 = l_Parent_0.title:Clone();
    if string.len(v29.Text) > 12 and string.match(v29.Text, " ") then
        v29.Size = UDim2.new(math.clamp(v29.Size.X.Scale * 0.2 * 13.333333333333334, 0, 0.9), 0, 0.207, 0);
    else
        v29.Size = UDim2.new(math.clamp(v29.Size.X.Scale * 0.2 * 13.333333333333334, 0, 0.9), 0, v29.Size.Y.Scale / 0.9, 0);
    end;
    for _, v31 in pairs(v29:GetDescendants()) do
        if v31:IsA("TextLabel") or v31:IsA("ImageLabel") then
            v31.ZIndex = v31.ZIndex - v29.ZIndex + l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ZIndex;
        end;
    end;
    v29.ZIndex = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ZIndex;
    v29.Parent = l_Parent_0.Parent.Parent.Parent.selecteditem.itempic;
end;
l_Parent_0.MouseButton1Click:connect(function() --[[ Line: 503 ]]
    -- upvalues: l_Parent_0 (copy), v21 (copy), v32 (copy)
    if l_Parent_0.itempic.Visible then
        v21();
        return;
    else
        v32();
        return;
    end;
end);