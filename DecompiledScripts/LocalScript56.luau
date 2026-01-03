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
        Spawn(function() --[[ Line: 50 ]]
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
        end);
        return;
    end;
end;
Unequipped = function() --[[ Line: 61 ]] --[[ Name: Unequipped ]]
    for _, v9 in pairs(Animations) do
        if v9 and v9.AnimationTrack then
            v9.AnimationTrack:Stop();
        end;
    end;
    Animations = {};
    ToolEquipped = false;
end;
InvokeServer = function(v10, v11) --[[ Line: 71 ]] --[[ Name: InvokeServer ]]
    local v12 = nil;
    pcall(function() --[[ Line: 73 ]]
        -- upvalues: v12 (ref), v10 (copy), v11 (copy)
        v12 = ServerControl:InvokeServer(v10, v11);
    end);
    return v12;
end;
OnClientInvoke = function(v13, v14) --[[ Line: 79 ]] --[[ Name: OnClientInvoke ]]
    if v13 == "PlayAnimation" and v14 and ToolEquipped and Humanoid then
        SetAnimation("PlayAnimation", v14);
        return;
    elseif v13 == "StopAnimation" and v14 then
        SetAnimation("StopAnimation", v14);
        return;
    elseif v13 == "PlaySound" and v14 then
        v14:Play();
        return;
    elseif v13 == "StopSound" and v14 then
        v14:Stop();
        return;
    elseif v13 == "MousePosition" then
        return PlayerMouse and {
            Position = PlayerMouse.Hit.p, 
            Target = PlayerMouse.Target
        } or nil;
    else
        return;
    end;
end;
ClientControl.OnClientInvoke = OnClientInvoke;
Tool.Equipped:connect(Equipped);
Tool.Unequipped:connect(Unequipped);