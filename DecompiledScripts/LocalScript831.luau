Tool = script.Parent;
Handle = Tool:WaitForChild("Handle");
Players = game:GetService("Players");
Animations = {};
ServerControl = Tool:WaitForChild("ServerControl");
ClientControl = Tool:WaitForChild("ClientControl");
Rate = 0.016666666666666666;
ToolEquipped = false;
SetAnimation = function(v0, v1) --[[ Line: 17 ]] --[[ Name: SetAnimation ]]
    if v0 == "PlayAnimation" and v1 and ToolEquipped and Humanoid then
        for v2, v3 in pairs(Animations) do
            if v3.Animation == v1.Animation then
                v3.AnimationTrack:Stop();
                table.remove(Animations, v2);
            end;
        end;
        local v4 = Humanoid:LoadAnimation(v1.Animation);
        table.insert(Animations, {
            Animation = v1.Animation, 
            AnimationTrack = v4
        });
        v4:Play(v1.FadeTime, v1.Weight, v1.Speed);
        return;
    else
        if v0 == "StopAnimation" and v1 then
            for v5, v6 in pairs(Animations) do
                if v6.Animation == v1.Animation then
                    v6.AnimationTrack:Stop(v1.FadeTime);
                    table.remove(Animations, v5);
                end;
            end;
        end;
        return;
    end;
end;
CheckIfAlive = function() --[[ Line: 38 ]] --[[ Name: CheckIfAlive ]]
    if Character and Character.Parent and Humanoid and Humanoid.Parent and Humanoid.Health > 0 and Player and Player.Parent then
        return true;
    else
        return false;
    end;
end;
Equipped = function(v7) --[[ Line: 42 ]] --[[ Name: Equipped ]]
    Character = Tool.Parent;
    Player = Players:GetPlayerFromCharacter(Character);
    Humanoid = Character:FindFirstChild("Humanoid");
    ToolEquipped = true;
    if not CheckIfAlive() then
        return;
    else
        spawn(function() --[[ Line: 50 ]]
            -- upvalues: v7 (copy)
            PlayerMouse = v7;
            v7.Button1Down:connect(function() --[[ Line: 52 ]]
                InvokeServer("Button1Click", {
                    Down = true
                });
            end);
            v7.Button1Up:connect(function() --[[ Line: 55 ]]
                InvokeServer("Button1Click", {
                    Down = false
                });
            end);
            v7.KeyDown:connect(function(v8) --[[ Line: 58 ]]
                InvokeServer("KeyPress", {
                    Key = v8, 
                    Down = true
                });
            end);
            v7.KeyUp:connect(function(v9) --[[ Line: 61 ]]
                InvokeServer("KeyPress", {
                    Key = v9, 
                    Down = false
                });
            end);
        end);
        return;
    end;
end;
Unequipped = function() --[[ Line: 67 ]] --[[ Name: Unequipped ]]
    for _, v11 in pairs(Animations) do
        if v11 and v11.AnimationTrack then
            v11.AnimationTrack:Stop();
        end;
    end;
    Animations = {};
    ToolEquipped = false;
end;
InvokeServer = function(v12, v13) --[[ Line: 77 ]] --[[ Name: InvokeServer ]]
    local v14 = nil;
    pcall(function() --[[ Line: 79 ]]
        -- upvalues: v14 (ref), v12 (copy), v13 (copy)
        v14 = ServerControl:InvokeServer(v12, v13);
    end);
    return v14;
end;
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Mouse_0 = game.Players.LocalPlayer:GetMouse();
local l_Hit_0 = l_Mouse_0.Hit;
l_UserInputService_0.InputBegan:connect(function(v18, v19) --[[ Line: 89 ]]
    -- upvalues: l_Hit_0 (ref), l_Mouse_0 (copy)
    if v18.UserInputState == Enum.UserInputState.Begin and not v19 then
        if v18.UserInputType == Enum.UserInputType.Touch then
            if v18.Position.X > game.Players.LocalPlayer.PlayerGui.GameGui.AbsoluteSize.X * 0.333 or v18.Position.Y < game.Players.LocalPlayer.PlayerGui.GameGui.AbsoluteSize.Y * 0.5 then
                l_Hit_0 = l_Mouse_0.Hit;
                return;
            end;
        else
            l_Hit_0 = l_Mouse_0.Hit;
        end;
    end;
end);
l_UserInputService_0.InputChanged:connect(function(v20, v21) --[[ Line: 101 ]]
    -- upvalues: l_Hit_0 (ref), l_Mouse_0 (copy)
    if not v21 then
        if v20.UserInputType == Enum.UserInputType.Touch then
            if v20.Position.X > game.Players.LocalPlayer.PlayerGui.GameGui.AbsoluteSize.X * 0.333 or v20.Position.Y < game.Players.LocalPlayer.PlayerGui.GameGui.AbsoluteSize.Y * 0.5 then
                l_Hit_0 = l_Mouse_0.Hit;
                return;
            end;
        else
            l_Hit_0 = l_Mouse_0.Hit;
        end;
    end;
end);
OnClientInvoke = function(v22, v23) --[[ Line: 113 ]] --[[ Name: OnClientInvoke ]]
    -- upvalues: l_Hit_0 (ref)
    if v22 == "PlayAnimation" and v23 and ToolEquipped and Humanoid then
        SetAnimation("PlayAnimation", v23);
        return;
    elseif v22 == "StopAnimation" and v23 then
        SetAnimation("StopAnimation", v23);
        return;
    elseif v22 == "PlaySound" and v23 then
        v23:Play();
        return;
    elseif v22 == "StopSound" and v23 then
        v23:Stop();
        return;
    elseif v22 == "MousePosition" then
        return PlayerMouse and {
            Position = l_Hit_0.p, 
            Target = PlayerMouse.Target
        } or nil;
    else
        return;
    end;
end;
ClientControl.OnClientInvoke = OnClientInvoke;
Tool.Equipped:connect(Equipped);
Tool.Unequipped:connect(Unequipped);