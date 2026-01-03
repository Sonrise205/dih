Tool = script.Parent;
Handle = Tool:WaitForChild("Handle");
Players = game:GetService("Players");
Debris = game:GetService("Debris");
RunService = game:GetService("RunService");
ContentProvider = game:GetService("ContentProvider");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
OverlayGui = script:WaitForChild("OverlayGui");
NameTag = script:WaitForChild("NameTag");
EffectedParts = {};
CameraMonitor = script:WaitForChild("CameraMonitor");
Sounds = {
    Activate = Handle:WaitForChild("Activate")
};
BaseUrl = "http://www.roblox.com/asset/?id=";
Rate = 0.5;
SightActivated = false;
ToolEquipped = false;
CheckTableForString = function(v0, v1) --[[ Line: 32 ]] --[[ Name: CheckTableForString ]]
    for _, v3 in pairs(v0) do
        if string.lower(v3) == string.lower(v1) then
            return true;
        end;
    end;
    return false;
end;
GetAllObjectsWithProperty = function(v4, v5, v6) --[[ Line: 41 ]] --[[ Name: GetAllObjectsWithProperty ]]
    local v7 = {};
    local function v8(v9) --[[ Line: 43 ]] --[[ Name: GetObjects ]]
        -- upvalues: v5 (copy), v6 (copy), v7 (copy), v8 (copy)
        for _, v11 in pairs(v9:GetChildren()) do
            local v12 = false;
            do
                local l_v12_0 = v12;
                pcall(function() --[[ Line: 46 ]]
                    -- upvalues: v11 (copy), v5 (ref), v6 (ref), l_v12_0 (ref)
                    if type(v11[v5]) == v6 then
                        l_v12_0 = true;
                    end;
                end);
                if l_v12_0 then
                    table.insert(v7, v11);
                end;
                v8(v11);
            end;
        end;
    end;
    v8(v4);
    return v7;
end;
GetTransparentObjects = function(v14) --[[ Line: 62 ]] --[[ Name: GetTransparentObjects ]]
    return GetAllObjectsWithProperty(v14, "LocalTransparencyModifier", "number");
end;
CheckIfAlive = function() --[[ Line: 66 ]] --[[ Name: CheckIfAlive ]]
    if Character and Character.Parent and Humanoid and Humanoid.Parent and Humanoid.Health > 0 and Player and Player.Parent then
        return true;
    else
        return false;
    end;
end;
ResetView = function() --[[ Line: 70 ]] --[[ Name: ResetView ]]
    TargetedCharacter = nil;
    SightActivated = false;
    local l_CurrentCamera_0 = game:GetService("Workspace").CurrentCamera;
    l_CurrentCamera_0.FieldOfView = 70;
    l_CurrentCamera_0.CameraSubject = Humanoid;
    Player.CameraMode = Enum.CameraMode.Classic;
    if OverlayGuiCopy then
        Debris:AddItem(OverlayGuiCopy, 0);
    end;
    for _, v17 in pairs({
        HeatSense, 
        TargetRemoved
    }) do
        if v17 then
            v17:disconnect();
        end;
    end;
    for _, v19 in pairs(Players:GetChildren()) do
        if v19:IsA("Player") and v19 ~= Player and v19.Character then
            local l_Character_0 = v19.Character;
            local v21 = GetTransparentObjects(l_Character_0);
            for _, v23 in pairs(v21) do
                v23.LocalTransparencyModifier = 0;
            end;
        end;
    end;
    for _, v25 in pairs(EffectedParts) do
        if v25 and v25.FakePart and v25.FakePart.Parent then
            local l_PartTag_0 = v25.FakePart:FindFirstChild("PartTag");
            if l_PartTag_0 and l_PartTag_0.Value and l_PartTag_0.Value.Parent then
                l_PartTag_0.Value.LocalTransparencyModifier = 0;
            end;
            Debris:AddItem(v25.FakePart, 0);
        end;
    end;
    EffectedParts = {};
end;
Activate = function() --[[ Line: 106 ]] --[[ Name: Activate ]]
    Sounds.Activate:Play();
    if OverlayGuiCopy then
        Debris:AddItem(OverlayGuiCopy, 0);
    end;
    OverlayGuiCopy = OverlayGui:Clone();
    OverlayGuiCopy.Parent = PlayerGui;
    SightActivated = true;
    local v27 = {
        "Head", 
        "Torso", 
        "Left Arm", 
        "Right Arm", 
        "Left Leg", 
        "Right Leg"
    };
    HeatSense = RunService.Stepped:connect(function() --[[ Line: 115 ]]
        -- upvalues: v27 (copy)
        if not SightActivated or not CheckIfAlive() or not ToolEquipped then
            if HeatSense then
                HeatSense:disconnect();
            end;
            return;
        else
            local l_CurrentCamera_1 = game:GetService("Workspace").CurrentCamera;
            for _, v30 in pairs(Players:GetChildren()) do
                if v30:IsA("Player") and v30 ~= Player and v30.Character and v30.Character ~= TargetedCharacter then
                    local l_Character_1 = v30.Character;
                    local v32 = GetTransparentObjects(l_Character_1);
                    for _, v34 in pairs(v32) do
                        local v35 = nil;
                        for v36, v37 in pairs(EffectedParts) do
                            if v37 and v37.Object and v37.Object == v34 then
                                v35 = {
                                    Index = v36, 
                                    Variable = v37
                                };
                                break;
                            end;
                        end;
                        if v35 and v35.Variable.FakePart and not v35.Variable.FakePart.Parent then
                            table.remove(EffectedParts, v35.Index);
                        end;
                        if v35 then
                            if not v34.Parent:IsA("Tool") then
                                v34.LocalTransparencyModifier = 1;
                            end;
                        elseif v34:IsA("BasePart") and CheckTableForString(v27, v34.Name) then
                            local v38 = v34:Clone();
                            v38.Name = "GhostEffect";
                            v38.BrickColor = BrickColor.new("Institutional white");
                            for _, v40 in pairs({
                                "Top", 
                                "Bottom", 
                                "Front", 
                                "Back", 
                                "Left", 
                                "Right"
                            }) do
                                v38[v40 .. "Surface"] = Enum.SurfaceType.SmoothNoOutlines;
                            end;
                            v38.Transparency = 0;
                            v38.LocalTransparencyModifier = 0.6;
                            v38.CanCollide = false;
                            for _, v42 in pairs(v38:GetChildren()) do
                                if not v42:IsA("DataModelMesh") then
                                    Debris:AddItem(v42, 0);
                                end;
                            end;
                            local v43 = {
                                {
                                    Name = "GhostTag", 
                                    Class = "ObjectValue", 
                                    Value = v30
                                }, 
                                {
                                    Name = "PartTag", 
                                    Class = "ObjectValue", 
                                    Value = v34
                                }
                            };
                            for _, v45 in pairs(v43) do
                                local _ = Create(v45.Class)({
                                    Name = v45.Name, 
                                    Value = v45.Value, 
                                    Parent = v38
                                });
                            end;
                            if v34.Name == "Head" and v34.Transparency >= 1 and PlayerGui then
                                local v47 = NameTag:Clone();
                                v47.Label.Text = v30.Name;
                                v47.Adornee = v34;
                                v47.Enabled = true;
                                v47.Parent = v38;
                            end;
                            local _ = Create("Weld")({
                                Part0 = v34, 
                                Part1 = v38, 
                                C0 = CFrame.new(0, 0, 0), 
                                C1 = CFrame.new(0, 0, 0), 
                                Parent = v38
                            });
                            for _, v50 in pairs(l_Character_1:GetChildren()) do
                                if v50:IsA("CharacterMesh") and string.gsub(v34.Name, " ", "") == v50.BodyPart.Name then
                                    local v51 = BaseUrl .. v50.MeshId;
                                    ContentProvider:Preload(v51);
                                    local _ = Create("SpecialMesh")({
                                        MeshType = Enum.MeshType.FileMesh, 
                                        MeshId = v51, 
                                        TextureId = "", 
                                        Scale = Vector3.new(1, 1, 1, 0), 
                                        VertexColor = Vector3.new(1, 1, 1, 0), 
                                        Offset = Vector3.new(0, 0, 0, 0), 
                                        Parent = v38
                                    });
                                end;
                            end;
                            table.insert(EffectedParts, {
                                Object = v34, 
                                FakePart = v38
                            });
                            v38.Parent = l_CurrentCamera_1;
                        elseif v34:IsA("FaceInstance") then
                            v34.LocalTransparencyModifier = 0.8;
                        end;
                    end;
                end;
            end;
            wait(Rate);
            return;
        end;
    end);
end;
Activated = function() --[[ Line: 215 ]] --[[ Name: Activated ]]
    local l_CurrentCamera_2 = game:GetService("Workspace").CurrentCamera;
    local v54 = nil;
    local v55 = nil;
    local v56 = nil;
    local l_Target_0 = PlayerMouse.Target;
    TargetedCharacter = nil;
    if l_Target_0 then
        v54 = l_Target_0.Parent;
        if v54:IsA("Accoutrement") or v54:IsA("Tool") then
            v54 = v54.Parent;
        end;
        if v54 == l_CurrentCamera_2 then
            local l_GhostTag_0 = l_Target_0:FindFirstChild("GhostTag");
            if l_GhostTag_0 and l_GhostTag_0:IsA("ObjectValue") and l_GhostTag_0.Value and l_GhostTag_0.Value.Parent and l_GhostTag_0.Value:IsA("Player") and l_GhostTag_0.Value.Character then
                v54 = l_GhostTag_0.Value.Character;
            end;
        end;
        if v54 ~= Character then
            for _, v60 in pairs(v54:GetChildren()) do
                if v60:IsA("Humanoid") and v60.Health > 0 then
                    v55 = v60;
                end;
            end;
            v56 = v54:FindFirstChild("Head");
        end;
    end;
    if v55 and v56 then
        TargetedCharacter = v54;
        if TargetRemoved then
            TargetRemoved:disconnect();
        end;
        TargetRemoved = v54.Changed:connect(function(_) --[[ Line: 245 ]]
            -- upvalues: v54 (ref), l_CurrentCamera_2 (copy)
            if not v54.Parent then
                l_CurrentCamera_2.FieldOfView = 70;
                Player.CameraMode = Enum.CameraMode.Classic;
                l_CurrentCamera_2.CameraSubject = Humanoid;
            end;
        end);
        l_CurrentCamera_2.FieldOfView = 80;
        Player.CameraMode = Enum.CameraMode.LockFirstPerson;
        l_CurrentCamera_2.CameraSubject = v55;
        for _, v63 in pairs(EffectedParts) do
            if v63 and v63.FakePart and v63.FakePart.Parent then
                local l_GhostTag_1 = v63.FakePart:FindFirstChild("GhostTag");
                if l_GhostTag_1 and l_GhostTag_1.Value and l_GhostTag_1.Value:IsA("Player") and l_GhostTag_1.Value.Parent and Players:GetPlayerFromCharacter(v54) == l_GhostTag_1.Value then
                    Debris:AddItem(v63.FakePart, 0);
                end;
            end;
        end;
    else
        if TargetRemoved then
            TargetRemoved:disconnect();
        end;
        l_CurrentCamera_2.FieldOfView = 70;
        Player.CameraMode = Enum.CameraMode.Classic;
        l_CurrentCamera_2.CameraSubject = Humanoid;
    end;
end;
Equipped = function(_) --[[ Line: 273 ]] --[[ Name: Equipped ]]
    Character = Tool.Parent;
    Player = Players:GetPlayerFromCharacter(Character);
    Humanoid = Character:FindFirstChild("Humanoid");
    PlayerGui = Player:FindFirstChild("PlayerGui");
    ToolEquipped = true;
    if not CheckIfAlive() then
        return;
    else
        PlayerMouse = Player:GetMouse();
        local v66 = {
            {
                Name = "Creator", 
                Class = "ObjectValue", 
                Value = Player
            }, 
            {
                Name = "Tool", 
                Class = "ObjectValue", 
                Value = Tool
            }, 
            {
                Name = "Humanoid", 
                Class = "ObjectValue", 
                Value = Humanoid
            }
        };
        local v67 = CameraMonitor:Clone();
        for _, v69 in pairs(v66) do
            local _ = Create(v69.Class)({
                Name = v69.Name, 
                Value = v69.Value, 
                Parent = v67
            });
        end;
        v67.Disabled = false;
        v67.Parent = workspace:WaitForChild("Stuff");
        ResetView();
        Activate();
        return;
    end;
end;
Unequipped = function() --[[ Line: 302 ]] --[[ Name: Unequipped ]]
    ResetView();
    ToolEquipped = false;
end;
Tool.Activated:connect(Activated);
Tool.Equipped:connect(Equipped);
Tool.Unequipped:connect(Unequipped);