Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
BaseUrl = "http://www.roblox.com/asset/?id=";
ToolScripts = script:WaitForChild("ToolScripts");
SleighScripts = script:WaitForChild("SleighScripts");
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
return {
    GetData = function(v0) --[[ Line: 32 ]]
        local l_Tool_0 = v0.Tool;
        local l_Sleigh_0 = v0.Sleigh;
        local l_Player_0 = v0.Player;
        return {
            CraftSleigh = function() --[[ Line: 36 ]] --[[ Name: CraftSleigh ]]
                local v4 = Create("Model")({
                    Name = "RocketSleigh"
                });
                local v5 = BasePart:Clone();
                v5.Name = "Body";
                v5.Size = Vector3.new(1, 1, 1, 0);
                v5.CanCollide = false;
                Create("SpecialMesh")({
                    Name = "Mesh", 
                    MeshType = Enum.MeshType.FileMesh, 
                    MeshId = BaseUrl .. "327133741", 
                    TextureId = BaseUrl .. "327128563", 
                    Scale = Vector3.new(10, 10, 10, 0), 
                    VertexColor = Vector3.new(1, 1, 1, 0), 
                    Offset = Vector3.new(0, 0, 0, 0), 
                    Parent = v5
                });
                v5.Parent = v4;
                local v6 = Create("VehicleSeat")({
                    Name = "Seat", 
                    Transparency = 1, 
                    Material = Enum.Material.Plastic, 
                    TopSurface = Enum.SurfaceType.Smooth, 
                    BottomSurface = Enum.SurfaceType.Smooth, 
                    Size = Vector3.new(1, 1, 1, 0), 
                    MaxSpeed = 25, 
                    Steer = 0, 
                    Throttle = 0, 
                    Torque = 10, 
                    TurnSpeed = 1, 
                    Elasticity = 0.5, 
                    Friction = 0, 
                    HeadsUpDisplay = false, 
                    Anchored = false, 
                    CanCollide = false, 
                    Locked = true, 
                    Parent = v4
                });
                local _ = Create("Weld")({
                    Name = "Weld", 
                    Part0 = v5, 
                    Part1 = v6, 
                    C0 = CFrame.new(0, -0.5, 0), 
                    C1 = CFrame.new(0, 0, 0), 
                    Parent = v5
                });
                local v8 = {
                    Platform = {
                        Size = Vector3.new(4, 0.4000000059604645, 6, 0), 
                        Offset = CFrame.new(0, -0.5, 0)
                    }, 
                    Back = {
                        Size = Vector3.new(4, 2.5, 0.5, 0), 
                        Offset = CFrame.new(0, 0.75, 2.75) * CFrame.Angles(0.19634954084936207, 0, 0)
                    }, 
                    LeftLeg = {
                        Size = Vector3.new(0.5, 1, 6, 0), 
                        Offset = CFrame.new(-1.5, -1.1, 0)
                    }, 
                    RightLeg = {
                        Size = Vector3.new(0.5, 1, 6, 0), 
                        Offset = CFrame.new(1.5, -1.1, 0)
                    }
                };
                local v9 = {
                    CFrame.new(-1.85, -0.325, 3.85), 
                    CFrame.new(1.85, -0.325, 3.85)
                };
                for v10, v11 in pairs(v8) do
                    local v12 = BasePart:Clone();
                    v12.Name = tostring(v10);
                    v12.Transparency = 1;
                    v12.Elasticity = 0.5;
                    if string.find(string.lower(v12.Name), string.lower("Leg")) then
                        v12.Friction = 0;
                    else
                        v12.Friction = 0.3;
                    end;
                    v12.Size = v11.Size;
                    v12.CanCollide = true;
                    local _ = Create("Weld")({
                        Name = "Weld", 
                        Part0 = v5, 
                        Part1 = v12, 
                        C0 = v11.Offset, 
                        C1 = CFrame.new(0, 0, 0), 
                        Parent = v12
                    });
                    v12.Parent = v4;
                end;
                for _, v15 in pairs(v9) do
                    local v16 = BasePart:Clone();
                    v16.Name = "Flame";
                    v16.Transparency = 1;
                    v16.Size = Vector3.new(1, 1, 1, 0);
                    v16.CanCollide = false;
                    Create("SpecialMesh")({
                        Name = "Mesh", 
                        MeshType = Enum.MeshType.FileMesh, 
                        MeshId = BaseUrl .. "327133896", 
                        TextureId = BaseUrl .. "327128563", 
                        Scale = Vector3.new(10, 10, 10, 0), 
                        VertexColor = Vector3.new(1, 1, 1, 0), 
                        Offset = Vector3.new(0, 0, 0, 0), 
                        Parent = v16
                    });
                    local _ = Create("Weld")({
                        Name = "Weld", 
                        Part0 = v5, 
                        Part1 = v16, 
                        C0 = v15, 
                        C1 = CFrame.new(0, 0, 0), 
                        Parent = v16
                    });
                    v16.Parent = v4;
                end;
                for _, v19 in pairs(SleighScripts:GetChildren()) do
                    local v20 = v19:Clone();
                    if v20:IsA("BaseScript") then
                        v20.Disabled = false;
                    end;
                    v20.Parent = v6;
                end;
                return v4;
            end, 
            PlaceSleigh = function(v21) --[[ Line: 150 ]] --[[ Name: PlaceSleigh ]]
                -- upvalues: l_Player_0 (copy), l_Tool_0 (copy)
                local l_Sleigh_1 = v21.Sleigh;
                local l_Position_0 = v21.Position;
                if not l_Player_0 or not l_Sleigh_1 then
                    return;
                else
                    local l_Platform_0 = l_Sleigh_1:FindFirstChild("Platform");
                    if not l_Platform_0 then
                        return;
                    else
                        if l_Position_0 then
                            l_Sleigh_1.Parent = game:GetService("Workspace");
                            l_Platform_0.CFrame = l_Position_0;
                        elseif l_Player_0.Character then
                            local l_Torso_0 = l_Player_0.Character:FindFirstChild("Torso");
                            l_Player_0.Character:FindFirstChild("UpperTorso");
                            if l_Torso_0 then
                                l_Sleigh_1.Parent = game:GetService("Workspace");
                                l_Platform_0.CFrame = l_Torso_0.CFrame + l_Torso_0.CFrame.lookVector * (l_Torso_0.Size.Z / 2 + l_Platform_0.Size.Z);
                            end;
                        end;
                        if l_Tool_0 and l_Tool_0.Parent then
                            l_Tool_0:Destroy();
                        end;
                        return;
                    end;
                end;
            end, 
            GetTool = function() --[[ Line: 174 ]] --[[ Name: GetTool ]]
                -- upvalues: l_Sleigh_0 (copy), l_Player_0 (copy)
                local v26 = Create("Tool")({
                    Name = "RocketSleigh", 
                    TextureId = BaseUrl .. "327128616", 
                    Grip = CFrame.new(-0.1, 0.035, 0.1, 1, 0, 0, -0, 0, 1, 0, -1, 0), 
                    ToolTip = "", 
                    CanBeDropped = true, 
                    ManualActivationOnly = false, 
                    RequiresHandle = true, 
                    Enabled = true
                });
                local v27 = BasePart:Clone();
                v27.Name = "Handle";
                v27.Transparency = 0;
                v27.Size = Vector3.new(1.75, 2, 2, 0);
                v27.CanCollide = true;
                v27.Parent = v26;
                Create("SpecialMesh")({
                    Name = "Mesh", 
                    MeshType = Enum.MeshType.FileMesh, 
                    MeshId = BaseUrl .. "327128408", 
                    TextureId = BaseUrl .. "327128563", 
                    Scale = Vector3.new(3.5, 3.5, 3.5, 0), 
                    VertexColor = Vector3.new(1, 1, 1, 0), 
                    Offset = Vector3.new(0, 0, 0, 0), 
                    Parent = v27
                });
                Create("Sound")({
                    Name = "Drop", 
                    SoundId = BaseUrl .. "10548108", 
                    Pitch = 1, 
                    Volume = 1, 
                    Looped = false, 
                    PlayOnRemove = false, 
                    Parent = v27
                });
                for _, v29 in pairs(ToolScripts:GetChildren()) do
                    local v30 = v29:Clone();
                    if v30:IsA("BaseScript") then
                        v30.Disabled = false;
                    end;
                    v30.Parent = v26;
                end;
                if l_Sleigh_0 and l_Sleigh_0.Parent then
                    l_Sleigh_0:Destroy();
                end;
                if l_Player_0 then
                    local l_Backpack_0 = l_Player_0:FindFirstChild("Backpack");
                    if l_Backpack_0 then
                        v26.Parent = l_Backpack_0;
                    end;
                end;
                return v26;
            end
        };
    end
};