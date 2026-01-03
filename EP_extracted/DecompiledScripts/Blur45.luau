wait();
Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Player = Players.LocalPlayer;
Camera = game:GetService("Workspace").CurrentCamera;
Character = Player.Character;
Humanoid = Character:FindFirstChild("Humanoid");
TweenNumber = function(v0, v1, v2, v3) --[[ Line: 18 ]] --[[ Name: TweenNumber ]]
    v3 = v3 * 30;
    local v4 = (v2 - v0[v1]) / v3;
    for _ = 1, v3 do
        v0[v1] = v0[v1] + v4;
        wait();
    end;
    return true;
end;
if Humanoid then
    Humanoid.WalkSpeed = 8;
    local v6 = false;
    do
        local l_v6_0 = v6;
        pcall(function() --[[ Line: 31 ]]
            -- upvalues: l_v6_0 (ref)
            local v8 = Create("BlurEffect")({
                Name = "Blur", 
                Size = 0, 
                Enabled = true
            });
            Debris:AddItem(v8, 15);
            v8.Parent = Camera;
            TweenNumber(v8, "Size", 35, 1.5);
            wait(12);
            TweenNumber(v8, "Size", 0, 3);
            if v8 and v8.Parent then
                v8:Destroy();
            end;
            l_v6_0 = true;
        end);
        if not l_v6_0 then
            wait(15);
        end;
        Humanoid.WalkSpeed = 16;
    end;
end;
Debris:AddItem(script, 0.5);