Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
BaseUrl = "http://www.roblox.com/asset/?id=";
FaceModel = InsertService:LoadAsset(15395327);
Face = FaceModel:GetChildren()[1]:Clone();
Debris:AddItem(Face, 0.5);
Ragdoll = function(v0) --[[ Line: 16 ]] --[[ Name: Ragdoll ]]
    v0.Archivable = true;
    local v1 = v0:Clone();
    local v2 = {};
    local v3 = {};
    local l_Humanoid_0 = v1:FindFirstChild("Humanoid");
    local l_Head_0 = v1:FindFirstChild("Head");
    local v6 = v1:FindFirstChild("Torso") or v1:FindFirstChild("UpperTorso");
    local l_HumanoidRootPart_0 = v1:FindFirstChild("HumanoidRootPart");
    if not l_Humanoid_0 or not v6 then
        return;
    else
        for _, v9 in pairs(v0:GetChildren()) do
            if v9:IsA("BasePart") then
                if v9.Name == "Head" then
                    v9.Anchored = true;
                    v9.Name = "Part";
                    v9.CanCollide = false;
                    v9.Transparency = 1;
                    v9:ClearAllChildren();
                else
                    v9:Destroy();
                end;
            elseif v9:IsA("Accoutrement") or v9:IsA("Tool") then
                v9:Destroy();
            end;
        end;
        l_Humanoid_0.AutoRotate = false;
        if l_HumanoidRootPart_0 then
            l_HumanoidRootPart_0:Destroy();
        end;
        if l_Head_0 then
            for _, v11 in pairs(l_Head_0:GetChildren()) do
                if v11:IsA("Decal") and v11.Name == "face" then
                    v11:Destroy();
                end;
            end;
            Face:Clone().Parent = l_Head_0;
        end;
        for _, v13 in pairs(v6:GetChildren()) do
            if v13:IsA("JointInstance") then
                table.insert(v2, {
                    Joint = v13, 
                    Name = v13.Name, 
                    Part0 = v13.Part0, 
                    Part1 = v13.Part1, 
                    C0 = v13.C0, 
                    C1 = v13.C1
                });
            end;
        end;
        for _, v15 in pairs(v1:GetChildren()) do
            if v15:IsA("Accoutrement") then
                table.insert(v3, v15:Clone());
            end;
        end;
        for _, v17 in pairs(v1:GetChildren()) do
            if v17:IsA("BaseScript") or v17:IsA("Humanoid") then
                v17:Destroy();
            end;
        end;
        l_Humanoid_0.Health = 0;
        for _, v19 in pairs(v2) do
            v19.Joint.Parent = nil;
            local _ = Create("Rotate")({
                Name = "Fake" .. v19.Name, 
                Part0 = v19.Part0, 
                Part1 = v19.Part1, 
                C0 = v19.C0 * CFrame.new(v19.C0.p * 0.01), 
                C1 = v19.C1, 
                Parent = v6
            });
        end;
        for _, v22 in pairs(v1:GetChildren()) do
            if v22:IsA("CharacterMesh") then
                for _, v24 in pairs(v1:GetChildren()) do
                    if v24:IsA("BasePart") and string.lower(string.gsub(v24.Name, " ", "")) == string.lower(v22.BodyPart.Name) then
                        local _ = Create("SpecialMesh")({
                            Name = "Mesh", 
                            MeshType = Enum.MeshType.FileMesh, 
                            MeshId = BaseUrl .. v22.MeshId, 
                            TextureId = v22.OverlayTextureId == 0 and "" or BaseUrl .. v22.OverlayTextureId, 
                            Scale = Vector3.new(1, 1, 1, 0), 
                            Offset = Vector3.new(0, 0, 0, 0), 
                            VertexColor = Vector3.new(1, 1, 1, 0), 
                            Parent = v24
                        });
                    end;
                end;
                v22:Destroy();
            end;
        end;
        for _, v27 in pairs(v1:GetChildren()) do
            if v27:IsA("BasePart") then
                v27.Name = "Part";
                v27.CanCollide = true;
            end;
        end;
        for _, v29 in pairs(v3) do
            local l_Handle_0 = v29:FindFirstChild("Handle");
            if l_Handle_0 then
                local v31 = l_Handle_0:Clone();
                v31.Name = v29.Name;
                local _ = Create("Weld")({
                    Part0 = l_Head_0, 
                    Part1 = v31, 
                    C0 = CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
                    C1 = v29.AttachmentPoint, 
                    Parent = v31
                });
                v31.CanCollide = false;
                v31.Parent = v1;
            end;
        end;
        Debris:AddItem(v1, 5);
        v1.Parent = workspace["Gear Battle"].map.ignore;
        l_Humanoid_0.Jump = true;
        l_Humanoid_0:ChangeState(Enum.HumanoidStateType.Ragdoll);
        v6.Velocity = Vector3.new(math.random(), math.random(), math.random()) * 45;
        v6.RotVelocity = Vector3.new(math.random(), math.random(), math.random()) * 10;
        return;
    end;
end;
return Ragdoll;