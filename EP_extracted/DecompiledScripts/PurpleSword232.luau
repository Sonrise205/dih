Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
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
SkeletonRemains = {
    Head = {
        MeshId = "4770583", 
        TextureId = "36869975", 
        Scale = Vector3.new(3, 3, 3, 0)
    }, 
    Torso = {
        MeshId = "36780113", 
        TextureId = "36780292", 
        Scale = Vector3.new(1, 1, 1, 0)
    }, 
    ["Left Arm"] = {
        MeshId = "36780032", 
        TextureId = "36780292", 
        Scale = Vector3.new(1, 1, 1, 0)
    }, 
    ["Right Arm"] = {
        MeshId = "36780156", 
        TextureId = "36780292", 
        Scale = Vector3.new(1, 1, 1, 0)
    }, 
    ["Left Leg"] = {
        MeshId = "36780079", 
        TextureId = "36780292", 
        Scale = Vector3.new(1, 1, 1, 0)
    }, 
    ["Right Leg"] = {
        MeshId = "36780195", 
        TextureId = "36780292", 
        Scale = Vector3.new(1, 1, 1, 0)
    }
};
MakeNPCMinion = function(v3) --[[ Line: 46 ]] --[[ Name: MakeNPCMinion ]]
    local v4 = v3.HumanoidProperties or {};
    local v5 = v3.Values or {};
    local v6 = {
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
    local v7 = {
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
    local v8 = {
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
    local v9 = Create("Model")({
        Name = "NPC"
    });
    local v10 = Create("Humanoid")({
        Name = "Humanoid"
    });
    for v11, v12 in pairs(v4) do
        pcall(function() --[[ Line: 78 ]]
            -- upvalues: v10 (copy), v11 (copy), v12 (copy)
            v10[v11] = v12;
        end);
    end;
    v10.Name = "Humanoid";
    v10.Parent = v9;
    v10.Health = v10.MaxHealth;
    for _, v14 in pairs(v5) do
        local _ = Create(v14.Class)({
            Name = v14.Name, 
            Value = v14.Value, 
            Parent = v9
        });
    end;
    for v16, v17 in pairs(v6) do
        local v18 = BasePart:Clone();
        for v19, v20 in pairs(v17.Properties) do
            pcall(function() --[[ Line: 95 ]]
                -- upvalues: v18 (copy), v19 (copy), v20 (copy)
                v18[v19] = v20;
            end);
        end;
        v18.Name = v16;
        v18.Parent = v9;
    end;
    for v21, v22 in pairs(v7) do
        local v23 = Create("Motor")({});
        for v24, v25 in pairs(v22.Properties) do
            pcall(function() --[[ Line: 106 ]]
                -- upvalues: v23 (copy), v24 (copy), v25 (copy)
                v23[v24] = v25;
            end);
        end;
        v23.Name = v21;
        v23.Part0 = v9:FindFirstChild(v22.Part0);
        v23.Part1 = v9:FindFirstChild(v22.Part1);
        v23.Parent = v9:FindFirstChild(v22.Parent);
    end;
    for _, v27 in pairs(v8) do
        local v28 = Create(v27.Class)({});
        for v29, v30 in pairs(v27.Properties) do
            pcall(function() --[[ Line: 119 ]]
                -- upvalues: v28 (copy), v29 (copy), v30 (copy)
                v28[v29] = v30;
            end);
        end;
        v28.Parent = v9:FindFirstChild(v27.Parent);
    end;
    local _ = Create("Hat")({
        Name = "NoHat", 
        Parent = v9
    });
    for _, v33 in pairs(Contents.NPCScripts:GetChildren()) do
        if v33:IsA("Script") then
            local v34 = v33:Clone();
            v34.Disabled = false;
            v34.Parent = v9;
        end;
    end;
    return v9;
end;
GetData = function(v35) --[[ Line: 139 ]] --[[ Name: GetData ]]
    local l_Player_0 = v35.Player;
    local function v49(v37, v38, v39) --[[ Line: 142 ]] --[[ Name: MakePortal ]]
        -- upvalues: l_Player_0 (copy)
        local v40 = Create("Model")({
            Name = "Portal"
        });
        for v41 = 1, v39 do
            local v42 = BasePart:Clone();
            v42.Name = "Effect";
            v42.Transparency = 1;
            v42.Size = Vector3.new(6, 0.2, v38 * 2);
            v42.Anchored = true;
            v42.CanCollide = false;
            v42.CFrame = v37 * CFrame.Angles(0, 6.283185307179586 / (v39 / v41), 0);
            v42.CFrame = v42.CFrame + v42.CFrame.lookVector * (v38 / 2);
            for _, v44 in pairs({
                Contents.Particles, 
                Contents.Light
            }) do
                local v45 = v44:Clone();
                v45.Enabled = true;
                v45.Parent = v42;
            end;
            v42.Parent = v40;
        end;
        local v46 = BasePart:Clone();
        v46.Name = "Effect";
        v46.Transparency = 1;
        v46.Anchored = true;
        v46.CanCollide = false;
        v46.Parent = v40;
        v46.CFrame = v37;
        Create("Sound")({
            Name = "Sound", 
            SoundId = BaseUrl .. "268942903", 
            Pitch = 1, 
            Volume = 1, 
            Looped = true, 
            Parent = v46
        }):Play();
        local _ = Create("ObjectValue")({
            Name = "Creator", 
            Value = l_Player_0, 
            Parent = v40
        });
        local v48 = Contents.BlackHoleScript:Clone();
        v48.Disabled = false;
        v48.Parent = v40;
        return v40;
    end;
    local function v50(v51, v52) --[[ Line: 189 ]] --[[ Name: DeathEffect ]]
        -- upvalues: l_Player_0 (copy), v50 (copy)
        if v51:FindFirstChild("NoEffect") then
            return;
        else
            local function v61(v53) --[[ Line: 194 ]] --[[ Name: Materialize ]]
                -- upvalues: v52 (copy)
                if v53:IsA("BasePart") then
                    v53.BrickColor = BrickColor.new("Really black");
                    if not v52 then
                        local v54 = Contents.Fire:Clone();
                        v54.Enabled = true;
                        v54.Parent = v53;
                    end;
                    local v55 = SkeletonRemains[v53.Name];
                    if v55 then
                        for _, v57 in pairs(v53:GetChildren()) do
                            if v57:IsA("DataModelMesh") or v57:IsA("Decal") or v57:IsA("Texture") then
                                v57:Destroy();
                            end;
                        end;
                        local _ = Create("SpecialMesh")({
                            Name = "Mesh", 
                            MeshType = Enum.MeshType.FileMesh, 
                            MeshId = BaseUrl .. v55.MeshId, 
                            TextureId = BaseUrl .. v55.TextureId, 
                            Scale = v55.Scale, 
                            VertexColor = Vector3.new(0, 0, 0, 0), 
                            Offset = Vector3.new(0, 0, 0, 0), 
                            Parent = v53
                        });
                    end;
                    for _, v60 in pairs(v53:GetChildren()) do
                        if v60:IsA("DataModelMesh") then
                            v60.VertexColor = Vector3.new(0, 0, 0, 0);
                        end;
                    end;
                    return;
                elseif v53:IsA("CharacterMesh") or v53:IsA("Clothing") then
                    v53:Destroy();
                    return;
                else
                    if v53:IsA("DataModelMesh") then
                        v53.VertexColor = Vector3.new(0, 0, 0, 0);
                    end;
                    return;
                end;
            end;
            local function v62(v63) --[[ Line: 231 ]] --[[ Name: Effect ]]
                -- upvalues: v61 (copy), v62 (copy)
                for _, v65 in pairs(v63:GetChildren()) do
                    v61(v65);
                    v62(v65);
                end;
            end;
            local l_Humanoid_0 = v51:FindFirstChild("Humanoid");
            local l_Creator_0 = v51:FindFirstChild("Creator");
            if l_Humanoid_0 and l_Humanoid_0.Health <= 0 and (not l_Creator_0 or l_Creator_0 and l_Creator_0.Value ~= l_Player_0) then
                local v68 = v51:FindFirstChild("Torso") or v51:FindFirstChild("UpperTorso");
                local l_creator_0 = l_Humanoid_0:FindFirstChild("creator");
                if l_creator_0 and l_creator_0.Value == l_Player_0 and not l_creator_0:FindFirstChild("NoTransform") then
                    for _, v71 in pairs(v51:GetChildren()) do
                        if not v71:IsA("Humanoid") then
                            v71:Destroy();
                        end;
                    end;
                    local v72 = {
                        {
                            Name = "Damage", 
                            Class = "NumberValue", 
                            Value = 15
                        }, 
                        {
                            Name = "HitDelay", 
                            Class = "NumberValue", 
                            Value = 0.1
                        }, 
                        {
                            Name = "Creator", 
                            Class = "ObjectValue", 
                            Value = l_Player_0
                        }
                    };
                    local v73 = MakeNPCMinion({
                        HumanoidProperties = {
                            MaxHealth = 50, 
                            WalkSpeed = 24
                        }, 
                        Values = v72
                    });
                    v73.Name = "AzureSkeleton";
                    v73.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    for _, v75 in pairs(v73:GetChildren()) do
                        if v75:IsA("BaseScript") then
                            v75.Disabled = true;
                        end;
                    end;
                    local v76 = Create("ForceField")({});
                    Debris:AddItem(v76, 0.75);
                    v76.Parent = v73;
                    v50(v73, true);
                    local _ = Create("BoolValue")({
                        Name = "NoEffect", 
                        Value = true, 
                        Parent = v73
                    });
                    Debris:AddItem(v73, 20);
                    v73.Parent = workspace["Gear Battle"].map.ignore;
                    local l_Torso_0 = v73:FindFirstChild("Torso");
                    if l_Torso_0 then
                        local v79 = Contents.PinkFlame:Clone();
                        v79.Enabled = true;
                        v79.Parent = l_Torso_0;
                        l_Torso_0.CFrame = v68.CFrame;
                    end;
                    for _, v81 in pairs(v73:GetChildren()) do
                        if v81:IsA("BaseScript") then
                            v81.Disabled = false;
                        end;
                    end;
                end;
            end;
            v61(v51);
            v62(v51);
            return;
        end;
    end;
    return {
        MakePortal = v49, 
        DeathEffect = v50
    };
end;
return {
    GetData = GetData
};