InsertService = game:GetService("InsertService");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
ScaleModule = require(game.ReplicatedStorage.scaleModuleJune2025);
ContentsFolder = script:WaitForChild("Contents");
Contents = {};
for _, v1 in pairs(ContentsFolder:GetChildren()) do
    local v2 = v1:Clone();
    if v1:IsA("ModuleScript") then
        Contents[v1.Name] = require(v2);
    else
        Contents[v1.Name] = v2;
    end;
end;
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
SetProperties = function(v3) --[[ Line: 35 ]] --[[ Name: SetProperties ]]
    local l_Object_0 = v3.Object;
    local l_Properties_0 = v3.Properties;
    if not l_Object_0 or not l_Properties_0 then
        return;
    else
        for v6, v7 in pairs(l_Properties_0) do
            pcall(function() --[[ Line: 42 ]]
                -- upvalues: l_Object_0 (copy), v6 (copy), v7 (copy)
                l_Object_0[v6] = v7;
            end);
        end;
        return l_Object_0;
    end;
end;
LoadAsset = function(v8) --[[ Line: 49 ]] --[[ Name: LoadAsset ]]
    local v9 = InsertService:LoadAsset(v8);
    local v10 = v9:GetChildren()[1]:Clone();
    Debris:AddItem(v9, 0);
    if v9 and v9.Parent then
        v9:Destroy();
    end;
    return v10;
end;
return {
    GetData = function(v11) --[[ Line: 60 ]]
        local v12 = {};
        for v13, v14 in pairs(Contents.Designs) do
            v12[v13] = v14;
        end;
        return {
            RandomizeDesign = function(v15) --[[ Line: 65 ]]
                -- upvalues: v12 (copy), v11 (copy)
                local l_Character_0 = v15.Character;
                if not l_Character_0 then
                    return;
                else
                    local function v26(v17) --[[ Line: 70 ]] --[[ Name: RandomByPercent ]]
                        local v18 = 0;
                        for _, v20 in pairs(v17) do
                            v18 = v18 + v20.Percentage;
                        end;
                        local v21 = math.random() * v18;
                        local v22 = nil;
                        local v23 = 0;
                        for v24, v25 in pairs(v17) do
                            v23 = v23 + v25.Percentage;
                            v22 = {
                                Index = v24, 
                                Variable = v25
                            };
                            if v21 <= v23 then
                                break;
                            end;
                        end;
                        return v22, v21;
                    end;
                    local v27 = {};
                    local v28 = nil;
                    v28 = v26(v12);
                    if v28 then
                        v12[v28.Index] = nil;
                        v28 = v28.Variable;
                    end;
                    if v28 then
                        for _, v30 in pairs({
                            v28.Hats, 
                            v28.Clothing, 
                            v28.CharacterMeshes
                        }) do
                            if v30 then
                                for _, v32 in pairs(v30) do
                                    local v33 = LoadAsset(v32);
                                    if v33:IsA("Hat") or v33:IsA("Tool") then
                                        local l_FakeHead_0 = l_Character_0:FindFirstChild("FakeHead");
                                        if l_FakeHead_0 then
                                            ScaleModule.ScaleCharacter(v33, v11.Scale * (v33:IsA("Hat") and 2 or 1), {
                                                ResizeModels = true, 
                                                IgnoreParent = true
                                            });
                                            local l_Handle_0 = v33:FindFirstChild("Handle");
                                            if l_Handle_0 then
                                                SetProperties({
                                                    Object = l_Handle_0, 
                                                    Properties = {
                                                        Name = v33.Name, 
                                                        FormFactor = Enum.FormFactor.Custom, 
                                                        Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0), 
                                                        CanCollide = false, 
                                                        Friction = 0.3, 
                                                        Elasticity = 0.5, 
                                                        Velocity = Vector3.new(0, 0, 0, 0), 
                                                        RotVelocity = Vector3.new(0, 0, 0, 0)
                                                    }
                                                });
                                                for _, v37 in pairs(l_Handle_0:GetChildren()) do
                                                    if not v37:IsA("DataModelMesh") then
                                                        v37:Destroy();
                                                    end;
                                                end;
                                            end;
                                            local _ = Create("Weld")({
                                                C0 = CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                                                C1 = v33:IsA("Hat") and v33.AttachmentPoint or v33:IsA("Tool") and v33.Grip, 
                                                Part0 = l_FakeHead_0, 
                                                Part1 = l_Handle_0, 
                                                Parent = l_Handle_0
                                            });
                                            table.insert(v27, l_Handle_0);
                                            l_Handle_0.Parent = l_Character_0;
                                        end;
                                    elseif v33:IsA("Clothing") or v33:IsA("ShirtGraphic") or v33:IsA("CharacterMesh") then
                                        v33.Parent = l_Character_0;
                                    elseif v33:IsA("Decal") then
                                        local l_Torso_0 = l_Character_0:FindFirstChild("Torso");
                                        if l_Torso_0 then
                                            v33.Paren = l_Torso_0;
                                        end;
                                    elseif v33:IsA("DataModelMesh") then
                                        local l_FakeHead_1 = l_Character_0:FindFirstChild("FakeHead");
                                        if l_FakeHead_1 then
                                            v33.Parent = l_FakeHead_1;
                                        end;
                                    end;
                                    table.insert(v27, v33);
                                end;
                            end;
                        end;
                        if v28.Face then
                            local v41 = LoadAsset(v28.Face);
                            table.insert(v27, v41);
                            local l_FakeHead_2 = l_Character_0:FindFirstChild("FakeHead");
                            if l_FakeHead_2 then
                                local l_face_0 = l_FakeHead_2:FindFirstChild("face");
                                if l_face_0 then
                                    l_face_0:Destroy();
                                end;
                                v41.Parent = l_FakeHead_2;
                            end;
                        end;
                        if v28.BodyColors then
                            for _, v45 in pairs(l_Character_0:GetChildren()) do
                                local v46 = v45.Name == "FakeHead" and "Head" or v45.Name;
                                if v45:IsA("BasePart") and v28.BodyColors[v46] then
                                    v45.BrickColor = BrickColor.new(v28.BodyColors[v46]);
                                end;
                            end;
                        end;
                    end;
                    return {
                        Assets = v27, 
                        BodyColors = v28 and v28.BodyColors and v28.BodyColors or {}
                    };
                end;
            end, 
            MakeBloxikin = function() --[[ Line: 171 ]]
                -- upvalues: v11 (copy)
                local v47 = Create("Model")({
                    Name = "Bloxikin"
                });
                local v48 = {
                    Head = Vector3.new(2, 2, 2, 0), 
                    Body = Vector3.new(2, 1.7000000476837158, 0.8999999761581421, 0), 
                    Limb = Vector3.new(0.699999988079071, 1.5, 0.699999988079071, 0)
                };
                local v49 = {
                    {
                        Name = "Head", 
                        Size = v48.Head
                    }, 
                    {
                        Name = "FakeHead", 
                        Size = v48.Head
                    }, 
                    {
                        Name = "Torso", 
                        Size = v48.Body
                    }, 
                    {
                        Name = "HumanoidRootPart", 
                        Size = v48.Body
                    }, 
                    {
                        Name = "Left Arm", 
                        Size = v48.Limb
                    }, 
                    {
                        Name = "Right Arm", 
                        Size = v48.Limb
                    }, 
                    {
                        Name = "Left Leg", 
                        Size = v48.Limb
                    }, 
                    {
                        Name = "Right Leg", 
                        Size = v48.Limb
                    }
                };
                local v50 = {
                    {
                        Name = "Left Hip", 
                        Part0 = "Torso", 
                        Part1 = "Left Leg", 
                        C0 = CFrame.new(-0.5, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
                    }, 
                    {
                        Name = "Left Shoulder", 
                        Part0 = "Torso", 
                        Part1 = "Left Arm", 
                        C0 = CFrame.new(-1, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(-0.1, 0.75, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1)
                    }, 
                    {
                        Name = "Neck", 
                        Part0 = "Torso", 
                        Part1 = "Head", 
                        C0 = CFrame.new(0, 0.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, -1.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
                    }, 
                    {
                        Name = "Right Hip", 
                        Part0 = "Torso", 
                        Part1 = "Right Leg", 
                        C0 = CFrame.new(0.5, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, 0.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
                    }, 
                    {
                        Name = "Right Shoulder", 
                        Part0 = "Torso", 
                        Part1 = "Right Arm", 
                        C0 = CFrame.new(1, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0.1, 0.75, 0, 0, 1, -0, -1, 0, 0, 0, 0, 1)
                    }, 
                    {
                        Name = "Root Hip", 
                        Part0 = "HumanoidRootPart", 
                        Part1 = "Torso", 
                        C0 = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                        C1 = CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
                    }, 
                    {
                        Name = "HeadWeld", 
                        Part0 = "Head", 
                        Part1 = "FakeHead", 
                        C0 = CFrame.new(), 
                        C1 = CFrame.new()
                    }
                };
                for _, v52 in pairs(v49) do
                    local _ = SetProperties({
                        Object = BasePart:Clone(), 
                        Properties = {
                            Name = v52.Name, 
                            Size = v52.Size, 
                            Elasticity = 1, 
                            Friction = 2, 
                            Parent = v47
                        }
                    });
                end;
                for _, v55 in pairs({
                    v47.Head, 
                    v47.HumanoidRootPart
                }) do
                    v55.Transparency = 1;
                end;
                local _ = Create("SpecialMesh")({
                    Name = "Mesh", 
                    MeshType = Enum.MeshType.Head, 
                    Scale = Vector3.new(1.25, 1.25, 1.25, 0), 
                    Offset = Vector3.new(0, 0, 0, 0), 
                    VertexColor = Vector3.new(1, 1, 1, 0), 
                    Parent = v47.FakeHead
                });
                local _ = Create("Decal")({
                    Name = "face", 
                    Shiny = 20, 
                    Specular = 0, 
                    Transparency = 0, 
                    Texture = "rbxasset://textures/face.png", 
                    Face = Enum.NormalId.Front, 
                    Parent = v47.FakeHead
                });
                for _, v59 in pairs(v50) do
                    local l_v47_FirstChild_0 = v47:FindFirstChild(v59.Part0);
                    local l_v47_FirstChild_1 = v47:FindFirstChild(v59.Part1);
                    local l_v47_FirstChild_2 = v47:FindFirstChild(v59.Part0);
                    if l_v47_FirstChild_0 and l_v47_FirstChild_1 and l_v47_FirstChild_2 then
                        local _ = Create("Motor6D")({
                            Name = v59.Name, 
                            Part0 = l_v47_FirstChild_0, 
                            Part1 = l_v47_FirstChild_1, 
                            C0 = v59.C0, 
                            C1 = v59.C1, 
                            MaxVelocity = 0, 
                            DesiredAngle = 0, 
                            CurrentAngle = 0, 
                            Parent = l_v47_FirstChild_2
                        });
                    end;
                end;
                Create("Hat")({
                    Name = "FakeHat", 
                    Parent = v47
                });
                local _ = Create("Humanoid")({
                    Name = "Humanoid", 
                    MaxHealth = 100, 
                    Health = 100, 
                    WalkSpeed = 16, 
                    Parent = v47
                });
                v47.Parent = game:GetService("Workspace");
                ScaleModule.ScaleCharacter(v47, v11.Scale, {
                    ResizeModels = true, 
                    IgnoreParent = true
                });
                v47.Parent = nil;
                local v65 = Contents.Animate:Clone();
                v65.Disabled = false;
                v65.Parent = v47;
                return v47;
            end
        };
    end
};