http = game:GetService("HttpService");
min = math.min;
qid = "obseruvos";
step = 5;
return {
    Server = function(v0, v1, v2) --[[ Line: 7 ]] --[[ Name: Server ]]
        local l_Parent_0 = v1.Parent.Parent;
        local l_distracted_0 = l_Parent_0.distracted;
        local v5 = http:JSONDecode(v2.Value);
        print(v5[qid][1], v5[qid][2], l_distracted_0.Value);
        if v5[qid][1] == step and v5[qid][2] == 0 then
            if l_distracted_0.Value then
                game.ServerStorage.SpawnItem:Fire(v0.Name, "Bottle of Honey", "quest", "small", {
                    position = l_Parent_0.PrimaryPart.Position, 
                    attachment = nil, 
                    requirements = {
                        qid = qid, 
                        step = 5, 
                        max = 1
                    }, 
                    endpos = l_Parent_0.partPos.Position, 
                    oneatatime = true
                });
                return;
            else
                local l_inround_0 = v0.inround;
                local l_Character_0 = v0.Character;
                print(l_Character_0, l_inround_0);
                if l_Character_0 and not l_inround_0.Value then
                    local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                    local l_Head_0 = l_Character_0:FindFirstChild("Head");
                    print(l_Humanoid_0, l_Head_0);
                    if l_Head_0 and l_Humanoid_0 and l_Humanoid_0.Health > 0 then
                        local v10 = l_Parent_0.Part:Clone();
                        for _, v12 in next, v10:GetChildren() do
                            if v12:IsA("ParticleEmitter") then
                                v12.Enabled = true;
                            end;
                        end;
                        v10.buzzin.Playing = true;
                        v10.Parent = workspace.Stuff;
                        local l_Magnitude_0 = (v10.Position - l_Head_0.Position).Magnitude;
                        local l_CFrame_0 = l_Parent_0.PrimaryPart.CFrame;
                        local v15 = l_Magnitude_0 / 20;
                        local v16 = 0;
                        local v17 = 0;
                        while v17 < 1 do
                            v17 = min(1, v17 + v16 / v15);
                            v10.CFrame = l_CFrame_0:Lerp(l_Head_0.CFrame, v17);
                            v10.buzzin.Volume = v17 * 3;
                            v16 = task.wait(0);
                        end;
                        local v18 = 0;
                        for _ = 1, 90 do
                            v10.CFrame = l_Head_0.CFrame;
                            local v20 = tick();
                            if v20 - v18 > 0.25 then
                                v18 = v20;
                                l_Humanoid_0:TakeDamage(5);
                                l_Humanoid_0:MoveTo(l_Humanoid_0.RootPart.Position + CFrame.Angles(0, math.rad((math.random(0, 360))), 0).LookVector * 10);
                            end;
                            task.wait(0);
                            if l_Humanoid_0.Health == 0 or l_inround_0.Value then
                                break;
                            end;
                        end;
                        if not l_inround_0.Value then
                            local l_CFrame_1 = v10.CFrame;
                            local v22 = l_Magnitude_0 / 20;
                            local v23 = 0;
                            local v24 = 0;
                            while v24 < 1 do
                                v24 = min(1, v24 + v23 / v22);
                                v10.CFrame = l_CFrame_1:Lerp(l_Parent_0.PrimaryPart.CFrame, v24);
                                v23 = task.wait(0);
                                if l_inround_0.Value then
                                    break;
                                end;
                            end;
                        end;
                        v10:Destroy();
                    end;
                end;
            end;
        end;
    end, 
    Client = function(_, v26, _) --[[ Line: 78 ]] --[[ Name: Client ]]
        if v26.Parent.Parent.distracted.Value then
            v26.Enabled = false;
            return;
        else
            v26.Enabled = false;
            task.wait(5);
            v26.Enabled = true;
            return;
        end;
    end
};