Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
Scaling = require(game.ReplicatedStorage.Scaling);
ContentsFolder = script:WaitForChild("Contents");
Contents = {};
for _, v1 in pairs(ContentsFolder:GetChildren()) do
    local v2 = v1:Clone();
    if v1:IsA("ModuleScript") then
        Contents[v1.Name] = {
            Object = v1, 
            Module = require(v1)
        };
    else
        Contents[v1.Name] = v2;
    end;
end;
BaseUrl = "http://www.roblox.com/asset/?id=";
Rate = 0.016666666666666666;
BasePart = Create("Part")({
    Shape = Enum.PartType.Block, 
    Material = Enum.Material.Plastic, 
    TopSurface = Enum.SurfaceType.Smooth, 
    BottomSurface = Enum.SurfaceType.Smooth, 
    FormFactor = Enum.FormFactor.Custom, 
    Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0), 
    CanCollide = true, 
    Locked = true, 
    Anchored = false
});
CopyClothing = function(v3, v4) --[[ Line: 39 ]] --[[ Name: CopyClothing ]]
    local l_Head_0 = v4:FindFirstChild("Head");
    local l_Torso_0 = v4:FindFirstChild("Torso");
    if l_Head_0 then
        for _, v8 in pairs(l_Head_0:GetChildren()) do
            if v8:IsA("DataModelMesh") or v8:IsA("Decal") then
                v8:Destroy();
            end;
        end;
    end;
    if l_Torso_0 then
        for _, v10 in pairs(l_Torso_0:GetChildren()) do
            if v10:IsA("Decal") then
                v10:Destroy();
            end;
        end;
    end;
    for _, v12 in pairs(v3:GetChildren()) do
        if v12:IsA("Accoutrement") or v12:IsA("Clothing") or v12:IsA("CharacterMesh") then
            v12:Clone().Parent = v4;
        elseif v12:IsA("BasePart") then
            local l_v4_FirstChild_0 = v4:FindFirstChild(v12.Name);
            if l_v4_FirstChild_0 then
                l_v4_FirstChild_0.BrickColor = v12.BrickColor;
                for _, v15 in pairs(v12:GetChildren()) do
                    if v15.Archivable and not v15:IsA("JointInstance") then
                        v15:Clone().Parent = l_v4_FirstChild_0;
                    end;
                end;
            end;
        end;
    end;
end;
MakeNPC = function(v16) --[[ Line: 75 ]] --[[ Name: MakeNPC ]]
    local v17 = v16.NPC or nil;
    local v18 = v16.HumanoidProperties or {};
    local v19 = v16.Values or {};
    local v20 = v16.Scale or 1;
    local v21 = v16.AIControl or nil;
    local v22 = not v21 or v21.SelfSufficient == nil or v21.SelfSufficient;
    local v23 = {
        Head = {
            Properties = {
                BrickColor = BrickColor.new("Bright yellow"), 
                Size = Vector3.new(2, 1, 1, 0)
            }
        }, 
        HumanoidRootPart = {
            Properties = {
                BrickColor = BrickColor.new("Bright blue"), 
                Transparency = 1, 
                Size = Vector3.new(2, 2, 1, 0)
            }
        }, 
        Torso = {
            Properties = {
                BrickColor = BrickColor.new("Bright blue"), 
                Size = Vector3.new(2, 2, 1, 0)
            }
        }, 
        ["Left Arm"] = {
            Properties = {
                BrickColor = BrickColor.new("Bright yellow"), 
                Size = Vector3.new(1, 2, 1, 0)
            }
        }, 
        ["Right Arm"] = {
            Properties = {
                BrickColor = BrickColor.new("Bright yellow"), 
                Size = Vector3.new(1, 2, 1, 0)
            }
        }, 
        ["Left Leg"] = {
            Properties = {
                BrickColor = BrickColor.new("Br. yellowish green"), 
                Size = Vector3.new(1, 2, 1, 0)
            }
        }, 
        ["Right Leg"] = {
            Properties = {
                BrickColor = BrickColor.new("Br. yellowish green"), 
                Size = Vector3.new(1, 2, 1, 0)
            }
        }
    };
    local v24 = {
        RootJoint = {
            Parent = "HumanoidRootPart", 
            Part0 = "HumanoidRootPart", 
            Part1 = "Torso", 
            Properties = {
                C0 = CFrame.new(0, 0, 0, -1, -0, -0, 0, 0, 1, 0, 1, 0), 
                C1 = CFrame.new(0, 0, 0, -1, -0, -0, 0, 0, 1, 0, 1, 0), 
                MaxVelocity = 0.1, 
                DesiredAngle = 0, 
                CurrentAngle = 0
            }
        }, 
        Neck = {
            Parent = "Torso", 
            Part0 = "Torso", 
            Part1 = "Head", 
            Properties = {
                C0 = CFrame.new(0, 1, 0, -1, -0, -0, 0, 0, 1, 0, 1, 0), 
                C1 = CFrame.new(0, -0.5, 0, -1, -0, -0, 0, 0, 1, 0, 1, 0), 
                MaxVelocity = 0.1, 
                DesiredAngle = 0, 
                CurrentAngle = 0
            }
        }, 
        ["Left Shoulder"] = {
            Parent = "Torso", 
            Part0 = "Torso", 
            Part1 = "Left Arm", 
            Properties = {
                C0 = CFrame.new(-1, 0.5, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0), 
                C1 = CFrame.new(0.5, 0.5, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0), 
                MaxVelocity = 0.1, 
                DesiredAngle = 0, 
                CurrentAngle = 0
            }
        }, 
        ["Right Shoulder"] = {
            Parent = "Torso", 
            Part0 = "Torso", 
            Part1 = "Right Arm", 
            Properties = {
                C0 = CFrame.new(1, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0), 
                C1 = CFrame.new(-0.5, 0.5, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0), 
                MaxVelocity = 0.1, 
                DesiredAngle = 0, 
                CurrentAngle = 0
            }
        }, 
        ["Left Hip"] = {
            Parent = "Torso", 
            Part0 = "Torso", 
            Part1 = "Left Leg", 
            Properties = {
                C0 = CFrame.new(-1, -1, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0), 
                C1 = CFrame.new(-0.5, 1, 0, -0, -0, -1, 0, 1, 0, 1, 0, 0), 
                MaxVelocity = 0.1, 
                DesiredAngle = 0, 
                CurrentAngle = 0
            }
        }, 
        ["Right Hip"] = {
            Parent = "Torso", 
            Part0 = "Torso", 
            Part1 = "Right Leg", 
            Properties = {
                C0 = CFrame.new(1, -1, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0), 
                C1 = CFrame.new(0.5, 1, 0, 0, 0, 1, 0, 1, 0, -1, -0, -0), 
                MaxVelocity = 0.1, 
                DesiredAngle = 0, 
                CurrentAngle = 0
            }
        }
    };
    local v25 = {
        {
            Class = "Decal", 
            Parent = "Head", 
            Properties = {
                Name = "face", 
                Texture = BaseUrl .. "144080495", 
                Shiny = 20, 
                Specular = 0, 
                Transparency = 0, 
                Face = Enum.NormalId.Front
            }
        }, 
        {
            Class = "Decal", 
            Parent = "Torso", 
            Properties = {
                Name = "roblox", 
                Texture = "", 
                Shiny = 20, 
                Specular = 0, 
                Transparency = 0, 
                Face = Enum.NormalId.Front
            }
        }, 
        {
            Class = "SpecialMesh", 
            Parent = "Head", 
            Properties = {
                MeshType = Enum.MeshType.Head, 
                Scale = Vector3.new(1.25, 1.25, 1.25, 0)
            }
        }
    };
    local v26 = nil;
    local _ = nil;
    if v17 then
        v26 = v17;
    elseif not v17 then
        v26 = Create("Model")({
            Name = "NPC"
        });
        local v28 = Create("Humanoid")({
            Name = "Humanoid", 
            DisplayDistanceType = Enum.HumanoidDisplayDistanceType[v16.NameTagHidden and "None" or "Viewer"], 
            MaxHealth = v16.MaxHealth or 100
        });
        v28.Parent = v26;
        v28.Health = v28.MaxHealth;
        for _, v30 in pairs(v19) do
            local _ = Create(v30.Class)({
                Name = v30.Name, 
                Value = v30.Value, 
                Parent = v26
            });
        end;
        for v32, v33 in pairs(v23) do
            local v34 = BasePart:Clone();
            for v35, v36 in pairs(v33.Properties) do
                pcall(function() --[[ Line: 128 ]]
                    -- upvalues: v34 (copy), v35 (copy), v36 (copy)
                    v34[v35] = v36;
                end);
            end;
            v34.Name = v32;
            v34.Parent = v26;
        end;
        for v37, v38 in pairs(v24) do
            local v39 = Create("Motor6D")({});
            for v40, v41 in pairs(v38.Properties) do
                pcall(function() --[[ Line: 139 ]]
                    -- upvalues: v39 (copy), v40 (copy), v41 (copy)
                    v39[v40] = v41;
                end);
            end;
            v39.Name = v37;
            v39.Part0 = v26:FindFirstChild(v38.Part0);
            v39.Part1 = v26:FindFirstChild(v38.Part1);
            v39.Parent = v26:FindFirstChild(v38.Parent);
        end;
        for _, v43 in pairs(v25) do
            local v44 = Create(v43.Class)({});
            for v45, v46 in pairs(v43.Properties) do
                pcall(function() --[[ Line: 152 ]]
                    -- upvalues: v44 (copy), v45 (copy), v46 (copy)
                    v44[v45] = v46;
                end);
            end;
            v44.Parent = v26:FindFirstChild(v43.Parent);
        end;
        local _ = Create("Accessory")({
            Name = "NoHat", 
            Parent = v26
        });
        for _, v49 in pairs(Contents.NPCScripts:GetChildren()) do
            if v49:IsA("Script") then
                local v50 = v49:Clone();
                v50.Disabled = false;
                v50.Parent = v26;
            end;
        end;
    end;
    for v51, v52 in pairs(v18) do
        pcall(function() --[[ Line: 171 ]]
            -- upvalues: v51 (copy), v52 (copy)
            (nil)[v51] = v52;
        end);
    end;
    if v16.Appearance then
        CopyClothing(v16.Appearance, v26);
    end;
    if v20 ~= 1 then
        v26.Parent = workspace:WaitForChild("Stuff");
        Scaling.ScaleCharacter(v26, v20, {
            ResizeModels = true
        });
        v26.Parent = nil;
    end;
    if v21 then
        if v26:FindFirstChild("Humanoid") then
            local v53 = {
                {
                    Name = "Creator", 
                    Class = "ObjectValue", 
                    Value = v21.Creator
                }, 
                {
                    Name = "Mode", 
                    Class = "StringValue", 
                    Value = v21.Mode or "Follow"
                }, 
                {
                    Name = "LockedToPoint", 
                    Class = "BoolValue", 
                    Value = if v21.Wander then type(v21.Wander) == "table" and v21.Wander.LockedToPoint ~= nil and (v21.Wander.LockedToPoint or false) else false
                }, 
                {
                    Name = "WanderRange", 
                    Class = "Vector3Value", 
                    Value = v21.Wander and type(v21.Wander) == "table" and v21.Wander.Range and v21.Wander.Range or Vector3.new(15, 15, 15, 0)
                }, 
                {
                    Name = "AutoWander", 
                    Class = "BoolValue", 
                    Value = v21.AutoWander ~= nil and (v21.AutoWander or false)
                }, 
                {
                    Name = "MoveDelay", 
                    Class = "NumberValue", 
                    Value = v21.Wander and type(v21.Wander) == "table" and v21.Wander.Delay and v21.Wander.Delay or 2
                }, 
                {
                    Name = "MaxDistance", 
                    Class = "NumberValue", 
                    Value = v21.MaxDistance or 150
                }, 
                {
                    Name = "Follow", 
                    Class = "ObjectValue", 
                    Value = v21.Follow
                }, 
                {
                    Name = "Offset", 
                    Class = "Vector3Value", 
                    Value = v21.Offset
                }, 
                {
                    Name = "GeneralOffset", 
                    Class = "BoolValue", 
                    Value = v21.GeneralOffset or false
                }, 
                {
                    Name = "MoveOffset", 
                    Class = "Vector3Value", 
                    Value = v21.MoveOffset or Vector3.new(0, 0, 0, 0)
                }, 
                {
                    Name = "Chase", 
                    Class = "BoolValue", 
                    Value = v21.Chase or false
                }, 
                {
                    Name = "ChaseRange", 
                    Class = "NumberValue", 
                    Value = v21.ChaseRange or 0
                }, 
                {
                    Name = "ChaseDistance", 
                    Class = "NumberValue", 
                    Value = v21.ChaseDistance or 0
                }, 
                {
                    Name = "ChaseSpeed", 
                    Class = "NumberValue", 
                    Value = v21.ChaseSpeed or 18
                }, 
                {
                    Name = "Target", 
                    Class = "ObjectValue", 
                    Value = v21.Target
                }, 
                {
                    Name = "TargetPos", 
                    Class = "Vector3Value", 
                    Value = v21.TargetPos
                }, 
                {
                    Name = "Damage", 
                    Class = "NumberValue", 
                    Value = v21.Damage and (type(v21.Damage) == "table" and v21.Damage.Value and v21.Damage.Value or v21.Damage) or 0.25
                }, 
                {
                    Name = "DamageDelay", 
                    Class = "NumberValue", 
                    Value = v21.DamageDelay or v21.Damage and type(v21.Damage) == "table" and v21.Damage.Delay and v21.Damage.Delay or 0.25
                }, 
                {
                    Name = "NormalSpeed", 
                    Class = "NumberValue", 
                    Value = v21.NormalSpeed or 16
                }
            };
            for _, v55 in pairs(v53) do
                local v56 = Create(v55.Class)({
                    Name = v55.Name, 
                    Value = v55.Value
                });
                if string.find(string.lower(v56.ClassName), string.lower("ConstrainedValue")) then
                    pcall(function() --[[ Line: 218 ]]
                        -- upvalues: v56 (copy), v55 (copy)
                        v56.MinValue = v55.MinValue;
                        v56.MaxValue = v55.MaxValue;
                    end);
                end;
                v56.Parent = v26;
            end;
        end;
        if v22 then
            local v57 = Contents.AIScript:Clone();
            v57.Disabled = false;
            v57.Parent = v26;
        end;
    end;
    return v26;
end;
GetData = function(v58) --[[ Line: 236 ]] --[[ Name: GetData ]]
    local _ = v58.Player;
    local _ = v58.Tool;
    return {
        MakeNPC = MakeNPC
    };
end;
return {
    GetData = GetData
};