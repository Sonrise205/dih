local l_Debris_0 = game:GetService("Debris");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_Sword_0 = script:WaitForChild("Contents"):WaitForChild("Sword");
local v4 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local v5 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local v6 = {
    Size = Vector3.new(0.5, 0.5, 0.5, 0)
};
CreateLaserBall = function(v7) --[[ Line: 25 ]] --[[ Name: CreateLaserBall ]]
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Shape = Enum.PartType.Ball;
    l_Part_0.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806, 0);
    l_Part_0.Material = Enum.Material.Neon;
    l_Part_0.Color = v7;
    l_Part_0.Anchored = true;
    l_Part_0.CanCollide = false;
    return l_Part_0;
end;
CreateLaserBeam = function(v9) --[[ Line: 37 ]] --[[ Name: CreateLaserBeam ]]
    local l_Part_1 = Instance.new("Part");
    l_Part_1.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
    l_Part_1.Material = Enum.Material.Neon;
    l_Part_1.Color = v9;
    l_Part_1.Anchored = true;
    l_Part_1.CanCollide = false;
    return l_Part_1;
end;
return {
    Functions = {
        Lunge = function(v11, v12, v13) --[[ Line: 49 ]] --[[ Name: Lunge ]]
            -- upvalues: l_Debris_0 (copy), l_TweenService_0 (copy), v4 (copy), v6 (copy), l_RunService_0 (copy), v5 (copy)
            v13 = v13 or Color3.new(0, 1, 0);
            if not v11 then
                return;
            else
                local l_Character_0 = v11.Character;
                if not l_Character_0 then
                    return;
                elseif not l_Character_0:FindFirstChildOfClass("Humanoid") then
                    return;
                else
                    local l_HumanoidRootPart_0 = l_Character_0:FindFirstChild("HumanoidRootPart");
                    local l_StringValue_0 = Instance.new("StringValue");
                    l_StringValue_0.Name = "toolanim";
                    l_StringValue_0.Value = "Lunge";
                    l_StringValue_0.Parent = v12;
                    l_Debris_0:AddItem(l_StringValue_0, 2);
                    local v17 = CreateLaserBall(v13);
                    v17.CFrame = CFrame.new(v12.Handle.TopAttachment.WorldPosition);
                    v17.Parent = workspace;
                    local v18 = l_TweenService_0:Create(v17, v4, v6);
                    v18.Completed:Connect(function() --[[ Line: 70 ]]
                        -- upvalues: v17 (ref)
                        v17:Destroy();
                        v17 = nil;
                    end);
                    v18:Play();
                    while v17 do
                        local _ = l_RunService_0.Heartbeat:wait();
                        if v17 then
                            v17.CFrame = CFrame.new(v12.Handle.TopAttachment.WorldPosition);
                        end;
                    end;
                    local l_WorldPosition_0 = v12.Handle.TopAttachment.WorldPosition;
                    local v21 = Ray.new(l_HumanoidRootPart_0.Position, l_HumanoidRootPart_0.CFrame.lookVector.Unit * 999);
                    local v22 = CreateLaserBeam(v13);
                    local _, v24 = workspace:FindPartOnRayWithIgnoreList(v21, {
                        v12, 
                        l_Character_0, 
                        v17
                    });
                    local l_Magnitude_0 = (v24 - l_WorldPosition_0).Magnitude;
                    v22.Size = Vector3.new(0.2, 0.2, l_Magnitude_0);
                    v22.CFrame = CFrame.new(l_WorldPosition_0, v24) * CFrame.new(0, 0, -l_Magnitude_0 * 0.5);
                    local v26 = l_TweenService_0:Create(v22, v5, {
                        Transparency = 1, 
                        Size = v22.Size * Vector3.new(0, 0, 1, 0)
                    });
                    v26.Completed:Connect(function() --[[ Line: 92 ]]
                        -- upvalues: v22 (copy)
                        v22:Destroy();
                    end);
                    v22.Parent = workspace;
                    v26:Play();
                    return;
                end;
            end;
        end, 
        Slash = function(v27, v28) --[[ Line: 99 ]] --[[ Name: Slash ]]
            -- upvalues: l_Debris_0 (copy)
            if not v27 then
                return;
            else
                local l_Character_1 = v27.Character;
                if not l_Character_1 then
                    return;
                elseif not l_Character_1:FindFirstChildOfClass("Humanoid") then
                    return;
                else
                    local l_StringValue_1 = Instance.new("StringValue");
                    l_StringValue_1.Name = "toolanim";
                    l_StringValue_1.Value = "Slash";
                    l_StringValue_1.Parent = v28;
                    l_Debris_0:AddItem(l_StringValue_1, 2);
                    return;
                end;
            end;
        end, 
        LoadSounds = function(v31) --[[ Line: 113 ]] --[[ Name: LoadSounds ]]
            -- upvalues: l_Sword_0 (copy)
            local v32 = l_Sword_0.Unsheath:Clone();
            local v33 = l_Sword_0.Lunge:Clone();
            local v34 = l_Sword_0.Slash:Clone();
            v32.Parent = v31;
            v33.Parent = v31;
            v34.Parent = v31;
        end
    }, 
    Sword = l_Sword_0:Clone()
};