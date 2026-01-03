Tool = script.Parent;
Handle = Tool:WaitForChild("Handle");
Players = game:GetService("Players");
RunService = game:GetService("RunService");
Animations = {};
ServerControl = Tool:WaitForChild("ServerControl");
ClientControl = Tool:WaitForChild("ClientControl");
Rate = 0.016666666666666666;
ToolEquipped = false;
SetAnimation = function(v0, v1) --[[ Line: 18 ]] --[[ Name: SetAnimation ]]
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
CheckIfAlive = function() --[[ Line: 39 ]] --[[ Name: CheckIfAlive ]]
    if Character and Character.Parent and Humanoid and Humanoid.Parent and Humanoid.Health > 0 and Player and Player.Parent then
        return true;
    else
        return false;
    end;
end;
Equipped = function(v7) --[[ Line: 43 ]] --[[ Name: Equipped ]]
    Character = Tool.Parent;
    Player = Players:GetPlayerFromCharacter(Character);
    Humanoid = Character:FindFirstChild("Humanoid");
    ToolEquipped = true;
    if not CheckIfAlive() then
        return;
    else
        PlayerMouse = v7;
        return;
    end;
end;
Unequipped = function() --[[ Line: 54 ]] --[[ Name: Unequipped ]]
    for _, v9 in pairs(Animations) do
        if v9 and v9.AnimationTrack then
            v9.AnimationTrack:Stop();
        end;
    end;
    Animations = {};
    ToolEquipped = false;
end;
InvokeServer = function(v10, v11) --[[ Line: 64 ]] --[[ Name: InvokeServer ]]
    pcall(function() --[[ Line: 65 ]]
        -- upvalues: v10 (copy), v11 (copy)
        return (ServerControl:InvokeServer(v10, v11));
    end);
end;
OnClientInvoke = function(v12, v13) --[[ Line: 71 ]] --[[ Name: OnClientInvoke ]]
    if v12 == "PlayAnimation" and v13 and ToolEquipped and Humanoid then
        SetAnimation("PlayAnimation", v13);
        return;
    elseif v12 == "StopAnimation" and v13 then
        SetAnimation("StopAnimation", v13);
        return;
    elseif v12 == "PlaySound" and v13 then
        v13:Play();
        return;
    elseif v12 == "StopSound" and v13 then
        v13:Stop();
        return;
    elseif v12 == "MouseData" then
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