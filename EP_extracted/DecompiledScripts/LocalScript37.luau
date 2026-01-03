Tool = script.Parent;
Handle = Tool:WaitForChild("Handle");
Players = game:GetService("Players");
Debris = game:GetService("Debris");
RunService = game:GetService("RunService");
ContentProvider = game:GetService("ContentProvider");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
CF = CFrame.new;
An = CFrame.Angles;
V3 = Vector3.new;
BaseUrl = "http://www.roblox.com/asset/?id=";
Animations = {};
LocalObjects = {};
ServerControl = Tool:WaitForChild("ServerControl");
ClientControl = Tool:WaitForChild("ClientControl");
Rate = 0.016666666666666666;
ToolEquipped = false;
SetLocalTransparencyModifier = function(v0) --[[ Line: 30 ]] --[[ Name: SetLocalTransparencyModifier ]]
    for _, v2 in pairs(LocalObjects) do
        if v2 == v0 and v2.Object == v0.Object and v2.Transparency ~= v0.Transparency then
            v2.Transparency = v0.Transparency;
            return;
        end;
    end;
    table.insert(LocalObjects, v0);
    if ObjectLocalTransparencyModifier then
        ObjectLocalTransparencyModifier:disconnect();
    end;
    ObjectLocalTransparencyModifier = RunService.RenderStepped:connect(function() --[[ Line: 41 ]]
        for v3, v4 in pairs(LocalObjects) do
            if v4.Object and v4.Object.Parent then
                if not v4.AutoUpdate and (v4.Object.LocalTransparencyModifier == 1 or v4.Object.LocalTransparencyModifier == 0) or v4.AutoUpdate then
                    v4.Object.LocalTransparencyModifier = v4.Transparency;
                end;
            else
                table.remove(LocalObjects, v3);
            end;
        end;
    end);
end;
ManageFirstPersonArms = function() --[[ Line: 54 ]] --[[ Name: ManageFirstPersonArms ]]
    local v5 = true;
    if ToolUnequipped then
        ToolUnequipped:disconnect();
    end;
    ToolUnequipped = Tool.Unequipped:connect(function() --[[ Line: 59 ]]
        -- upvalues: v5 (ref)
        v5 = false;
    end);
    Spawn(function() --[[ Line: 62 ]]
        -- upvalues: v5 (ref)
        local l_CurrentCamera_0 = game:GetService("Workspace").CurrentCamera;
        local l_Character_FirstChild_0 = Character:FindFirstChild("Left Arm");
        local l_Character_FirstChild_1 = Character:FindFirstChild("Right Arm");
        for _, v10 in pairs({
            l_Character_FirstChild_0, 
            l_Character_FirstChild_1
        }) do
            if v10 then
                local v11 = v10:Clone();
                v11.Name = "Part";
                v11.Transparency = 0;
                v11.FormFactor = Enum.FormFactor.Custom;
                v11.Size = V3(0.2, 0.2, 0.2);
                v11:ClearAllChildren();
                for _, v13 in pairs(Character:GetChildren()) do
                    if v13:IsA("CharacterMesh") and string.lower(string.gsub(v13.BodyPart.Name, " ", "")) == string.lower(string.gsub(v10.Name, " ", "")) then
                        local _ = Create("SpecialMesh")({
                            Name = "Mesh", 
                            MeshType = Enum.MeshType.FileMesh, 
                            MeshId = BaseUrl .. v13.MeshId, 
                            TextureId = "", 
                            Scale = V3(1, 1, 1), 
                            VertexColor = V3(1, 1, 1), 
                            Offset = V3(0, 0, 0), 
                            Parent = v11
                        });
                    end;
                end;
                if v10 == l_Character_FirstChild_0 then
                    v11.Name = "CamLeftArm";
                    CamLeftArm = v11;
                elseif v10 == l_Character_FirstChild_1 then
                    v11.Name = "CamRightArm";
                    CamRightArm = v11;
                end;
            end;
        end;
        CamWeapon = Handle:Clone();
        CamWeapon.Name = "CamFakeHandle";
        CamWeapon.Transparency = 0;
        local v15 = {
            {
                Name = "CamLeftWeld", 
                Part0 = Torso, 
                Part1 = CamLeftArm
            }, 
            {
                Name = "CamRightWeld", 
                Part0 = Torso, 
                Part1 = CamRightArm
            }, 
            {
                Name = "CamWeapon", 
                Part0 = CamRightArm, 
                Part1 = CamWeapon
            }
        };
        CamWelds = {};
        for v16, v17 in pairs(v15) do
            local v18 = Create("Snap")({
                Name = "Weld", 
                Part0 = v17.Part0, 
                Part1 = v17.Part1, 
                C0 = CF(0, 0, 0), 
                C1 = CF(0, 0, 0), 
                Parent = v17.Part1
            });
            CamWelds[v16] = v18;
        end;
        for _, v20 in pairs({
            CamLeftArm, 
            CamRightArm, 
            CamWeapon
        }) do
            v20.LocalTransparencyModifier = 1;
            v20.Parent = l_CurrentCamera_0;
        end;
        local v21 = CF(0.2, -0.37, 0.91) * An(0, 0, 0);
        local v22 = V3();
        local v23 = 0;
        if ArmAlign then
            ArmAlign:disconnect();
        end;
        ArmAlign = RunService.RenderStepped:connect(function() --[[ Line: 132 ]]
            -- upvalues: v5 (ref), v22 (ref), v23 (ref), v21 (copy)
            if not CheckIfAlive() or not ToolEquipped or not v5 then
                if ArmAlign then
                    ArmAlign:disconnect();
                end;
                return;
            else
                local l_CurrentCamera_1 = game:GetService("Workspace").CurrentCamera;
                local v25 = false;
                for _, v27 in pairs({
                    CamLeftArm, 
                    CamRightArm, 
                    CamWeapon
                }) do
                    if not v27 or not v27.Parent or not v27:FindFirstChild("Weld") then
                        v25 = true;
                    end;
                end;
                if not v25 then
                    local l_Position_0 = Torso.Position;
                    if (l_Position_0 - v22).Magnitude >= 0.1 then
                        v23 = math.min(1, v23 + 0.30000000000000004);
                    else
                        v23 = math.max(0, v23 - 0.30000000000000004);
                    end;
                    v22 = l_Position_0;
                    local v29 = 0;
                    local v30 = 0;
                    local v31 = {
                        0, 
                        0
                    };
                    local v32 = PlayerMouse and PlayerMouse.Hit.p or nil;
                    if v32 then
                        local l_Magnitude_0 = (Head.Position - v32).Magnitude;
                        l_Magnitude_0 = l_Magnitude_0 == 0 and 1.0E-4 or l_Magnitude_0;
                        local v34 = v32.Y - Head.Position.Y;
                        local v35 = v34 ~= 0 and math.deg((math.asin(math.abs(v34) / l_Magnitude_0))) * (math.abs(v34) / v34) or 0;
                        local v36 = math.sin((math.rad(tick() * 90 * 0.8))) * 2;
                        local v37 = {
                            0.05, 
                            0.05
                        };
                        local v38 = CF(math.sin((math.rad(tick() * 90 * 5))) * v23 * v37[1], 0, (math.abs(math.sin((math.rad(tick() * 90 * 5))) * v23 * v37[2])));
                        local l_CoordinateFrame_0 = l_CurrentCamera_1.CoordinateFrame;
                        local v40 = l_CoordinateFrame_0 * CF(0, 0, -100);
                        local v41 = math.deg((math.atan2(l_CoordinateFrame_0.p.x - v40.p.x, l_CoordinateFrame_0.p.z - v40.p.z))) + 180;
                        local v42 = math.abs(v35 - v29);
                        local v43 = nil;
                        local v44 = v42 ~= 0 and (v35 - v29) / v42 or 0;
                        local v45 = nil;
                        local v46 = {
                            math.abs(v41 - v30), 
                            360 - math.abs(v41 - v30)
                        };
                        v45 = v41 == v30 and 0 or v46[1] < v46[2] and (v41 - v30) / v46[1] or v41 < v30 and 1 or -1;
                        v43 = v41 == v30 and 0 or v46[1] < v46[2] and v46[1] or v46[2];
                        v29 = v35;
                        v30 = v41;
                        v31[1] = v31[1] / 2.5;
                        v31[2] = v31[2] / 2.5;
                        local v47 = v42 * v44 * 0.5;
                        if v47 ~= 0 then
                            v31[1] = v31[1] + math.min(4, (math.abs(v47))) * (v47 / math.abs(v47));
                        end;
                        local v48 = v43 * v45 * 0.5;
                        if v48 ~= 0 then
                            v31[2] = v31[2] + math.min(4, (math.abs(v48))) * (v48 / math.abs(v48));
                        end;
                        for v49, v50 in pairs(v31) do
                            if v50 ~= 0 then
                                v31[v49] = math.min(20, (math.abs(v50))) * (math.abs(v50) / v50);
                            end;
                        end;
                        l_CoordinateFrame_0 = l_CurrentCamera_1.CoordinateFrame * An(math.rad(v36 / 2 + 90 - v31[1]), 0, (math.rad(v31[2]))) * v38 * v21;
                        if CurrentAnimations then
                            local v51 = {
                                CamLeftArm, 
                                CamRightArm, 
                                CamWeapon
                            };
                            local v52 = {
                                Character:FindFirstChild("Left Arm"), 
                                Character:FindFirstChild("Right Arm"), 
                                Tool:FindFirstChild("FakeHandle")
                            };
                            local v53 = {
                                {
                                    Object = CamLeftArm, 
                                    Offset = (Torso.CFrame:inverse() * l_CoordinateFrame_0 * CF(-1.5, 0, 0) * CurrentAnimations[1] * CF(0, -0.5, 0)):inverse()
                                }, 
                                {
                                    Object = CamRightArm, 
                                    Offset = (Torso.CFrame:inverse() * l_CoordinateFrame_0 * CF(1.5, 0, 0) * CurrentAnimations[2] * CF(0, -0.5, 0)):inverse()
                                }, 
                                {
                                    Object = CamWeapon, 
                                    Offset = (CurrentAnimations[3] * An(90, 0, 0)):inverse()
                                }
                            };
                            if (Head.Position - l_CurrentCamera_1.CoordinateFrame.p).Magnitude < 1.5 then
                                for _, v55 in pairs(v52) do
                                    if v55 then
                                        SetLocalTransparencyModifier({
                                            Object = v55, 
                                            Transparency = 1, 
                                            AutoUpdate = true
                                        });
                                    end;
                                end;
                                for _, v57 in pairs(v51) do
                                    if v57 and v57.Parent then
                                        v57.LocalTransparencyModifier = v57.Transparency;
                                    end;
                                end;
                                for _, v59 in pairs(v53) do
                                    if v59.Object and v59.Object.Parent then
                                        local l_Weld_0 = v59.Object:FindFirstChild("Weld");
                                        if l_Weld_0 and l_Weld_0.Part0 and l_Weld_0.Part1 then
                                            l_Weld_0.C1 = v59.Offset;
                                        end;
                                    end;
                                end;
                            else
                                for _, v62 in pairs(v52) do
                                    if v62 then
                                        SetLocalTransparencyModifier({
                                            Object = v62, 
                                            Transparency = v62.Transparency, 
                                            AutoUpdate = true
                                        });
                                    end;
                                end;
                                for _, v64 in pairs(v51) do
                                    if v64 and v64.Parent then
                                        v64.LocalTransparencyModifier = 1;
                                    end;
                                end;
                            end;
                        end;
                        if PlayerMouse then
                            Spawn(function() --[[ Line: 253 ]]
                                -- upvalues: v32 (copy)
                                InvokeServer("SetTarget", {
                                    TargetPosition = v32
                                });
                            end);
                        end;
                    end;
                end;
                return;
            end;
        end);
        if ToolUnequipped then
            ToolUnequipped:disconnect();
        end;
    end);
end;
CheckIfAlive = function() --[[ Line: 266 ]] --[[ Name: CheckIfAlive ]]
    if Character and Character.Parent and Humanoid and Humanoid.Parent and Humanoid.Health > 0 and Head and Head.Parent and Torso and Torso.Parent and Player and Player.Parent then
        return true;
    else
        return false;
    end;
end;
Equipped = function(_) --[[ Line: 270 ]] --[[ Name: Equipped ]]
    Character = Tool.Parent;
    Player = Players:GetPlayerFromCharacter(Character);
    Humanoid = Character:FindFirstChild("Humanoid");
    Head = Character:FindFirstChild("Head");
    Torso = Character:FindFirstChild("Torso");
    ToolEquipped = true;
    if not CheckIfAlive() then
        return;
    else
        Spawn(function() --[[ Line: 280 ]]
            PlayerMouse = Player:GetMouse();
            Spawn(function() --[[ Line: 282 ]]
                for _, v67 in pairs(Tool:GetChildren()) do
                    if v67:IsA("Animation") then
                        ContentProvider:Preload(v67.AnimationId);
                    end;
                end;
                ManageFirstPersonArms();
            end);
        end);
        return;
    end;
end;
Unequipped = function() --[[ Line: 293 ]] --[[ Name: Unequipped ]]
    for _, v69 in pairs(Animations) do
        if v69 and v69.AnimationTrack then
            v69.AnimationTrack:Stop();
        end;
    end;
    for _, v71 in pairs(CamWelds) do
        if v71 and v71.Parent then
            v71.Part0 = nil;
            v71.Part1 = nil;
            Debris:AddItem(v71, 0);
        end;
    end;
    for _, v73 in pairs({
        CamLeftArm, 
        CamRightArm, 
        CamWeapon
    }) do
        if v73 and v73.Parent then
            Debris:AddItem(v73, 0);
        end;
    end;
    if ObjectLocalTransparencyModifier then
        ObjectLocalTransparencyModifier:disconnect();
    end;
    LocalObjects = {};
    Animations = {};
    ToolEquipped = false;
end;
InvokeServer = function(v74, v75) --[[ Line: 319 ]] --[[ Name: InvokeServer ]]
    local v76 = nil;
    pcall(function() --[[ Line: 321 ]]
        -- upvalues: v76 (ref), v74 (copy), v75 (copy)
        v76 = ServerControl:InvokeServer(v74, v75);
    end);
    return v76;
end;
OnClientInvoke = function(v77, v78) --[[ Line: 327 ]] --[[ Name: OnClientInvoke ]]
    if not ToolEquipped or not CheckIfAlive() then
        return;
    elseif v77 == "MousePosition" then
        return PlayerMouse and {
            Position = PlayerMouse.Hit.p, 
            Target = PlayerMouse.Target
        } or nil;
    else
        if v77 == "CurrentAnimation" then
            CurrentAnimations = v78.Animations;
        end;
        return;
    end;
end;
ClientControl.OnClientInvoke = OnClientInvoke;
Tool.Equipped:connect(Equipped);
Tool.Unequipped:connect(Unequipped);
Tool.Unequipped:connect(Unequipped);