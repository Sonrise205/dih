runService = game:GetService("RunService");
step = runService.RenderStepped;
return function() --[[ Line: 4 ]]
    task.wait();
    if workspace:WaitForChild("WorkspaceVals"):WaitForChild("isparty").Value then
        return;
    else
        local l_seagulls_0 = workspace:WaitForChild("Lobby"):WaitForChild("localother"):WaitForChild("seagulls");
        local v1 = {};
        for _, v3 in ipairs(l_seagulls_0:GetChildren()) do
            if v3.Name == "seagull" then
                v1[#v1 + 1] = v3;
            end;
        end;
        for _, v5 in ipairs(v1) do
            task.spawn(function() --[[ Line: 22 ]]
                -- upvalues: v5 (copy)
                local v6 = 10;
                local v7 = 0.6;
                local v8 = v5:WaitForChild("Part", 10);
                local v9 = v8.CFrame * CFrame.new(math.random() > 0.5 and 5 or -5, math.random() > 0.5 and 5 or -5, math.random() > 0.5 and 5 or -5);
                local l_v9_0 = v9;
                local l_v9_1 = v9;
                local l_Rig_0 = v5:WaitForChild("Rig");
                local l_Body_0 = l_Rig_0:WaitForChild("Body");
                local l_Animator_0 = l_Rig_0:WaitForChild("NPC"):WaitForChild("Animator");
                local l_Anims_0 = l_Rig_0:WaitForChild("Anims");
                local v16 = l_Animator_0:LoadAnimation(l_Anims_0:WaitForChild("run"));
                local _ = l_Animator_0:LoadAnimation(l_Anims_0:WaitForChild("flap"));
                v16:Play(0, 1, 0.6);
                l_Body_0.Anchored = false;
                task.spawn(function() --[[ Line: 40 ]]
                    -- upvalues: l_Body_0 (copy)
                    while task.wait(math.random(24, 36)) do
                        local v18 = l_Body_0["noot" .. math.random(1, 3)];
                        v18.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.1;
                        v18:Play();
                    end;
                end);
                local v19 = 0;
                local v20 = 10;
                local v21 = 0;
                while v5.Parent do
                    local l_Unit_0 = (l_v9_0.Position - v8.Position).Unit;
                    v8.CFrame = v8.CFrame:Lerp(CFrame.new(v8.Position, v8.Position + l_Unit_0), v7 * v21);
                    v8.CFrame = v8.CFrame * CFrame.new(0, 0, -v21 * v6);
                    l_v9_0 = l_v9_0:Lerp(l_v9_1, v21 / 3);
                    local v23 = tick();
                    if v20 < v23 - v19 then
                        v19 = v23;
                        v20 = math.random(12, 18);
                        l_v9_1 = v9 + Vector3.new(math.random(-250, 250) / 10, math.random(-100, 100) / 10, math.random(-250, 250) / 10);
                        v7 = math.random(25, 75) / 100;
                        v6 = math.random(100, 150) / 10;
                    end;
                    v21 = step:Wait();
                end;
            end);
        end;
        return;
    end;
end;