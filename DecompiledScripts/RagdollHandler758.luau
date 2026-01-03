local l_CollectionService_0 = game:GetService("CollectionService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local _ = {
    [Enum.HumanoidStateType.Dead] = true, 
    [Enum.HumanoidStateType.Physics] = true
};
local v4 = {};
setRagdollEnabled = function(v5, v6) --[[ Line: 17 ]] --[[ Name: setRagdollEnabled ]]
    local l_RagdollConstraints_0 = v5.Parent:FindFirstChild("RagdollConstraints");
    for _, v9 in pairs(l_RagdollConstraints_0:GetChildren()) do
        if v9:IsA("Constraint") then
            local l_Value_0 = v9.RigidJoint.Value;
            if v6 or not v9.Attachment1.Parent then
                local _ = nil;
            end;
            l_Value_0.Part1 = nil;
        end;
    end;
    if v5.RigType == Enum.HumanoidRigType.R6 then
        local l_Part_0 = Instance.new("Part");
        l_Part_0.Size = Vector3.new(0.800000011920929, 0.800000011920929, 0.800000011920929, 0);
        l_Part_0.Transparency = 1;
        l_Part_0.CFrame = v5.Parent["Left Arm"].CFrame * CFrame.new(0, -0.6, 0);
        local v13 = Instance.new("Weld", l_Part_0);
        v13.C0 = CFrame.new(0, -1, 0);
        v13.C1 = CFrame.new(0, -0.4, 0);
        v13.Part0 = v5.Parent["Left Arm"];
        v13.Part1 = l_Part_0;
        local v14 = l_Part_0:Clone();
        v14.CFrame = v5.Parent["Right Arm"].CFrame * CFrame.new(0, -0.6, 0);
        local l_Weld_0 = v14.Weld;
        l_Weld_0.Part0 = v5.Parent["Right Arm"];
        l_Weld_0.Part1 = v14;
        l_Part_0.Parent = v5.Parent;
        v14.Parent = v5.Parent;
    end;
end;
hasRagdollOwnership = function(v16) --[[ Line: 47 ]] --[[ Name: hasRagdollOwnership ]]
    -- upvalues: l_RunService_0 (copy), l_Players_0 (copy)
    if l_RunService_0:IsServer() then
        return true;
    else
        return l_Players_0:GetPlayerFromCharacter(v16.Parent) == l_Players_0.LocalPlayer;
    end;
end;
ragdollAdded = function(v17) --[[ Line: 59 ]] --[[ Name: ragdollAdded ]]
    -- upvalues: v4 (copy)
    v4[v17] = v17.Died:Connect(function() --[[ Line: 60 ]]
        -- upvalues: v17 (copy)
        setRagdollEnabled(v17, true);
    end);
end;
ragdollRemoved = function(v18) --[[ Line: 71 ]] --[[ Name: ragdollRemoved ]]
    -- upvalues: v4 (copy)
    v4[v18]:Disconnect();
    v4[v18] = nil;
end;
l_CollectionService_0:GetInstanceAddedSignal("Ragdoll"):Connect(ragdollAdded);
l_CollectionService_0:GetInstanceRemovedSignal("Ragdoll"):Connect(ragdollRemoved);
for _, v20 in pairs(l_CollectionService_0:GetTagged("Ragdoll")) do
    ragdollAdded(v20);
end;
return nil;