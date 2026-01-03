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
    v7.TargetFilter = workspace["Gear Battle"].map.ignore;
    Character = Tool.Parent;
    Player = Players:GetPlayerFromCharacter(Character);
    Humanoid = Character:FindFirstChild("Humanoid");
    ToolEquipped = true;
    if not CheckIfAlive() then
        return;
    else
        Spawn(function() --[[ Line: 51 ]]
            -- upvalues: v7 (copy)
            PlayerMouse = v7;
            v7.Button1Down:connect(function() --[[ Line: 53 ]]
                InvokeServer("Button1Click", {
                    Down = true
                });
            end);
            v7.Button1Up:connect(function() --[[ Line: 56 ]]
                InvokeServer("Button1Click", {
                    Down = false
                });
            end);
            v7.KeyDown:connect(function(v8) --[[ Line: 59 ]]
                InvokeServer("KeyPress", {
                    Key = v8, 
                    Down = true
                });
            end);
            v7.KeyUp:connect(function(v9) --[[ Line: 62 ]]
                InvokeServer("KeyPress", {
                    Key = v9, 
                    Down = false
                });
            end);
        end);
        return;
    end;
end;
Unequipped = function() --[[ Line: 68 ]] --[[ Name: Unequipped ]]
    for _, v11 in pairs(Animations) do
        if v11 and v11.AnimationTrack then
            v11.AnimationTrack:Stop();
        end;
    end;
    Animations = {};
    ToolEquipped = false;
end;
InvokeServer = function(v12, v13) --[[ Line: 78 ]] --[[ Name: InvokeServer ]]
    local v14 = nil;
    pcall(function() --[[ Line: 80 ]]
        -- upvalues: v14 (ref), v12 (copy), v13 (copy)
        v14 = ServerControl:InvokeServer(v12, v13);
    end);
    return v14;
end;
OnClientInvoke = function(v15, v16) --[[ Line: 86 ]] --[[ Name: OnClientInvoke ]]
    if v15 == "PlayAnimation" and v16 and ToolEquipped and Humanoid then
        SetAnimation("PlayAnimation", v16);
        return;
    elseif v15 == "StopAnimation" and v16 then
        SetAnimation("StopAnimation", v16);
        return;
    elseif v15 == "PlaySound" and v16 then
        v16:Play();
        return;
    elseif v15 == "StopSound" and v16 then
        v16:Stop();
        return;
    elseif v15 == "MousePosition" then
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