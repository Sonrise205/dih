local l_Parent_0 = script.Parent;
local l_BackgroundColor3_0 = l_Parent_0.BackgroundColor3;
local v2 = Color3.new(l_BackgroundColor3_0.r * 0.75, l_BackgroundColor3_0.g * 0.75, l_BackgroundColor3_0.b * 0.75);
local l_badges_0 = workspace.WorkspaceVals.badges;
local l_LocalPlayer_0 = game.Players.LocalPlayer;
local l_Name_0 = l_Parent_0.Name;
l_Parent_0.MouseEnter:connect(function() --[[ Line: 8 ]]
    -- upvalues: l_Parent_0 (copy), v2 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = v2
    }):Play();
end);
l_Parent_0.InputBegan:connect(function(v6) --[[ Line: 18 ]]
    -- upvalues: l_Parent_0 (copy), v2 (copy)
    if v6.UserInputType == Enum.UserInputType.Touch and v6.UserInputState == Enum.UserInputState.Begin then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = v2
        }):Play();
    end;
end);
l_Parent_0.MouseLeave:connect(function() --[[ Line: 30 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundColor3 = l_BackgroundColor3_0
    }):Play();
end);
l_Parent_0.InputEnded:connect(function(v7) --[[ Line: 40 ]]
    -- upvalues: l_Parent_0 (copy), l_BackgroundColor3_0 (copy)
    if v7.UserInputType == Enum.UserInputType.MouseButton1 or v7.UserInputType == Enum.UserInputType.Touch then
        game:GetService("TweenService"):Create(l_Parent_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = l_BackgroundColor3_0
        }):Play();
    end;
end);
l_Parent_0.MouseButton1Click:connect(function() --[[ Line: 52 ]]
    -- upvalues: l_Parent_0 (copy), l_Name_0 (copy), l_BackgroundColor3_0 (copy), l_badges_0 (copy), l_LocalPlayer_0 (copy)
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemname.Text = l_Name_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame1.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Frame2.BackgroundColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel1.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel2.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel3.ImageColor3 = l_BackgroundColor3_0;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.ImageLabel4.ImageColor3 = l_BackgroundColor3_0;
    if l_Parent_0.hasbadge.Value then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Achieved";
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemprice.Text = "Unachieved";
    end;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.itemdesc.Text = l_badges_0[l_Name_0].desc.Value;
    l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.Image = l_Parent_0.itempic.Image;
    if l_Name_0 == "Minigame Master" then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.info.LocalScript.Disabled = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.claim.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.info.list.Value = "all";
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.info.Visible = true;
        return;
    elseif l_Name_0 == "Leader" and l_LocalPlayer_0.badges.Leader.Value and l_LocalPlayer_0.leaderstats.Level.Value > 40 and l_LocalPlayer_0.leaderstats.Wins.Value > 1560 then
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.claim.LocalScript.Disabled = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.info.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.claim.Visible = true;
        return;
    else
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.info.Visible = false;
        l_Parent_0.Parent.Parent.Parent.selecteditem.itempic.claim.Visible = false;
        return;
    end;
end);