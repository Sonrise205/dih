local l_minigames_0 = script.Parent.Parent:WaitForChild("Frame"):WaitForChild("Frame"):WaitForChild("ScrollingFrame"):WaitForChild("minigames");
local function v9() --[[ Line: 2 ]] --[[ Name: ConfirmChoice ]]
    -- upvalues: l_minigames_0 (copy)
    script.Parent.Parent.Visible = false;
    local v1 = string.split(game.Players.LocalPlayer.hideprompts.Value, ",");
    v1[6] = "0";
    game.Players.LocalPlayer.hideprompts.Value = table.concat(v1, ",");
    local v2 = string.split(game.Players.LocalPlayer.hidebackpack.Value, ",");
    v2[6] = "0";
    game.Players.LocalPlayer.hidebackpack.Value = table.concat(v2, ",");
    local v3 = string.split(game.Players.LocalPlayer.hidechat.Value, ",");
    v3[6] = "0";
    game.Players.LocalPlayer.hidechat.Value = table.concat(v3, ",");
    local v4 = string.split(game.Players.LocalPlayer.hideleaderboard.Value, ",");
    v4[6] = "0";
    game.Players.LocalPlayer.hideleaderboard.Value = table.concat(v4, ",");
    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("GuiService").SelectedObject = nil;
    end;
    if game.Players.LocalPlayer.CameraMinZoomDistance == 2.5 then
        game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;
    end;
    script.Parent.Parent.cmini.Value = "";
    script.Parent.Parent.cmap.Value = "";
    script.Parent.buttonon.Value = false;
    script.Parent.Parent.Position = UDim2.new(0.5, 0, -0.69, -1);
    for _, v6 in pairs(l_minigames_0:GetChildren()) do
        if v6:FindFirstChild("inside") then
            for _, v8 in pairs(v6.inside:GetChildren()) do
                if v8.Name ~= "TextLabel" and v8.Name ~= "SubLabel" then
                    v8.BackgroundTransparency = 1;
                    v8.ZIndex = 8;
                end;
            end;
        end;
    end;
    script.Parent.Parent.Parent.shopbadges.canshop.Value = true;
    game.Players.LocalPlayer.canpick.Value = false;
    game.Players.LocalPlayer.choosingm.Value = false;
    workspace.REs.chooseMinigame:FireServer();
end;
script.Parent.MouseButton1Click:connect(v9);
local l_UserInputService_0 = game:GetService("UserInputService");
if l_UserInputService_0.GamepadEnabled then
    l_UserInputService_0.InputBegan:connect(function(v11, _) --[[ Line: 48 ]]
        -- upvalues: v9 (copy)
        if v11.KeyCode == Enum.KeyCode.ButtonB and script.Parent.Parent.Visible then
            v9();
        end;
    end);
end;