runService = game:GetService("RunService");
hb = runService.Heartbeat;
pack = script.Parent;
gulls = {};
for _, v1 in next, pack:GetChildren() do
    if v1 ~= script then
        gulls[#gulls + 1] = v1;
    end;
end;
pi = 3.141592653589793;
fullCircle = pi * 2;
for _, v3 in next, gulls do
    task.spawn(function() --[[ Line: 17 ]]
        -- upvalues: v3 (copy)
        local v4 = 10;
        local v5 = 0.01;
        local l_Part_0 = v3:WaitForChild("Part");
        local v7 = l_Part_0.CFrame * CFrame.new(5, 5, 5);
        local l_v7_0 = v7;
        local l_v7_1 = v7;
        local l_Rig_0 = v3:WaitForChild("Rig");
        local l_Body_0 = l_Rig_0:WaitForChild("Body");
        local l_Animator_0 = l_Rig_0:WaitForChild("NPC"):WaitForChild("Animator");
        local l_Anims_0 = l_Rig_0:WaitForChild("Anims");
        local v14 = l_Animator_0:LoadAnimation(l_Anims_0:WaitForChild("run"));
        local _ = l_Animator_0:LoadAnimation(l_Anims_0:WaitForChild("flap"));
        v14:Play(0, 1, 1);
        l_Body_0.Anchored = false;
        task.spawn(function() --[[ Line: 36 ]]
            -- upvalues: l_Body_0 (copy)
            while task.wait(math.random(24, 36)) do
                local v16 = l_Body_0["noot" .. math.random(1, 3)];
                v16.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                v16:Play();
            end;
        end);
        local v17 = 0;
        local v18 = 10;
        local v19 = 0;
        while v3.Parent do
            local l_Unit_0 = (l_v7_0.Position - l_Part_0.Position).Unit;
            l_Part_0.CFrame = l_Part_0.CFrame:Lerp(CFrame.new(l_Part_0.Position, l_Part_0.Position + l_Unit_0), v5);
            l_Part_0.CFrame = l_Part_0.CFrame * CFrame.new(0, 0, -v19 * v4);
            l_v7_0 = l_v7_0:Lerp(l_v7_1, 0.005);
            local v21 = tick();
            if v18 < v21 - v17 then
                v17 = v21;
                v18 = math.random(12, 18);
                l_v7_1 = v7 + Vector3.new(math.random(-100, 100) / 10, math.random(-100, 100) / 10, math.random(-100, 100) / 10);
                v5 = math.random(80, 120) / 10000;
                v4 = math.random(100, 150) / 10;
            end;
            v19 = hb:Wait();
        end;
    end);
end;