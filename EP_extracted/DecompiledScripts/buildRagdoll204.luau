local l_buildConstraints_0 = require(script:WaitForChild("buildConstraints"));
local l_buildCollisionFilters_0 = require(script:WaitForChild("buildCollisionFilters"));
buildAttachmentMap = function(v2, v3) --[[ Line: 23 ]] --[[ Name: buildAttachmentMap ]]
    local v4 = {};
    if v3 then
        local v5 = {
            ["Left Arm"] = {
                "Left Shoulder", 
                Vector3.new(-1, 0.5, 0, 0), 
                Vector3.new(0.5, 0.5, 0, 0), 
                Vector3.new(0, -90, 0, 0), 
                script.left.Value
            }, 
            ["Right Arm"] = {
                "Right Shoulder", 
                Vector3.new(1, 0.5, 0, 0), 
                Vector3.new(-0.5, 0.5, 0, 0), 
                Vector3.new(0, 90, 0, 0), 
                script.right.Value
            }, 
            ["Left Leg"] = {
                "Left Hip", 
                Vector3.new(-0.5, -1, 0, 0), 
                (Vector3.new(0, 1, 0, 0))
            }, 
            ["Right Leg"] = {
                "Right Hip", 
                Vector3.new(0.5, -1, 0, 0), 
                (Vector3.new(0, 1, 0, 0))
            }, 
            Head = {
                "Neck", 
                Vector3.new(0, 1, 0, 0), 
                (Vector3.new(0, -0.5, 0, 0))
            }
        };
        for v6, v7 in next, v5 do
            local v8 = v2[v6];
            local v9 = v2.Torso[v7[1]];
            local l_Attachment_0 = Instance.new("Attachment");
            l_Attachment_0.Name = "RagdollAttachment0_" .. v9.Name;
            l_Attachment_0.Position = v7[2];
            l_Attachment_0.Orientation = v7[4] or Vector3.new();
            l_Attachment_0.Parent = v2.Torso;
            local l_Attachment_1 = Instance.new("Attachment");
            l_Attachment_1.Name = "RagdollAttachment1_" .. v9.Name;
            l_Attachment_1.Position = v7[3];
            l_Attachment_1.Orientation = v7[5] or Vector3.new();
            l_Attachment_1.Parent = v8;
            v4[v7[1]] = {
                Joint = v9, 
                Attachment0 = l_Attachment_0, 
                Attachment1 = l_Attachment_1
            };
        end;
        return v4;
    else
        for _, v13 in pairs(v2:GetChildren()) do
            if v13:IsA("BasePart") then
                for _, v15 in pairs(v13:GetChildren()) do
                    if v15:IsA("Attachment") then
                        local v16 = v15.Name:match("^(.+)RigAttachment$");
                        local v17 = v16 and v15.Parent:FindFirstChild(v16) or nil;
                        if v17 then
                            if v15.Name:match("RightShoulder") then
                                local v18 = v17.Part0[v15.Name]:Clone();
                                v18.Orientation = v18.Orientation + Vector3.new(0, 90, 0, 0);
                                v18.Name = "RightShoulderRagAttachment";
                                v18.Parent = v17.Part0;
                                local v19 = v17.Part1[v15.Name]:Clone();
                                v19.Orientation = v19.Orientation + script.right.Value;
                                v19.Name = "RightShoulderRagAttachment";
                                v19.Parent = v17.Part1;
                                v4[v15.Name] = {
                                    Joint = v17, 
                                    Attachment0 = v18, 
                                    Attachment1 = v19
                                };
                            elseif v15.Name:match("LeftShoulder") then
                                local v20 = v17.Part0[v15.Name]:Clone();
                                v20.Orientation = v20.Orientation + Vector3.new(0, -90, 0, 0);
                                v20.Name = "LeftShoulderRagAttachment";
                                v20.Parent = v17.Part0;
                                local v21 = v17.Part1[v15.Name]:Clone();
                                v21.Orientation = v21.Orientation + script.left.Value;
                                v21.Name = "LeftShoulderRagAttachment";
                                v21.Parent = v17.Part1;
                                v4[v15.Name] = {
                                    Joint = v17, 
                                    Attachment0 = v20, 
                                    Attachment1 = v21
                                };
                            else
                                v4[v15.Name] = {
                                    Joint = v17, 
                                    Attachment0 = v17.Part0[v15.Name], 
                                    Attachment1 = v17.Part1[v15.Name]
                                };
                            end;
                        end;
                    end;
                end;
            end;
        end;
        return v4;
    end;
end;
return function(v22) --[[ Line: 109 ]]
    -- upvalues: l_buildConstraints_0 (copy), l_buildCollisionFilters_0 (copy)
    local l_Parent_0 = v22.Parent;
    local v24 = v22.RigType == Enum.HumanoidRigType.R6;
    v22.BreakJointsOnDeath = false;
    local l_HumanoidRootPart_0 = l_Parent_0:FindFirstChild("HumanoidRootPart");
    if l_HumanoidRootPart_0 then
        l_HumanoidRootPart_0.CanCollide = false;
    end;
    local v26 = buildAttachmentMap(l_Parent_0, v24);
    local v27 = l_buildConstraints_0(v26, v24);
    l_buildCollisionFilters_0(v26, l_Parent_0.PrimaryPart, v24).Parent = v27;
    v27.Parent = l_Parent_0;
    game:GetService("CollectionService"):AddTag(v22, "Ragdoll");
end;