Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
CarpetModel = InsertService:LoadAsset(402168290);
Carpet = CarpetModel:GetChildren()[1]:Clone();
Debris:AddItem(CarpetModel, 1);
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
Scripts = script:WaitForChild("Scripts");
BaseUrl = "http://www.roblox.com/asset/?id=";
Gravity = 196.1;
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
GetAllConnectedParts = function(v0) --[[ Line: 33 ]] --[[ Name: GetAllConnectedParts ]]
    local v1 = {};
    local function v2(v3) --[[ Line: 35 ]] --[[ Name: GetConnectedParts ]]
        -- upvalues: v1 (copy), v2 (copy)
        for _, v5 in pairs(v3:GetConnectedParts()) do
            local v6 = false;
            for _, v8 in pairs(v1) do
                if v5 == v8 then
                    v6 = true;
                end;
            end;
            if not v6 then
                table.insert(v1, v5);
                v2(v5);
            end;
        end;
    end;
    v2(v0);
    return v1;
end;
GetData = function(v9) --[[ Line: 53 ]] --[[ Name: GetData ]]
    local l_Player_0 = v9.Player;
    local l_Tool_0 = v9.Tool;
    if not l_Player_0 or not l_Tool_0 then
        return;
    else
        local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
        if not l_Handle_0 then
            return;
        else
            local function v20(_) --[[ Line: 63 ]] --[[ Name: MakeCarpet ]]
                local v14 = Carpet:Clone();
                for _, v16 in pairs(Scripts:GetChildren()) do
                    local v17 = v16:Clone();
                    if v17:IsA("BaseScript") then
                        v17.Disabled = false;
                    end;
                    v17.Parent = v14;
                end;
                for _, v19 in pairs(v14:GetChildren()) do
                    if v19:IsA("BasePart") then
                        v19.Friction = 2;
                        v19.Elasticity = 0;
                    end;
                end;
                return v14;
            end;
            return {
                MakeCarpet = v20, 
                SpawnCarpet = function() --[[ Line: 80 ]] --[[ Name: SpawnCarpet ]]
                    -- upvalues: v20 (copy), l_Handle_0 (copy), l_Player_0 (copy), l_Tool_0 (copy)
                    local v21 = v20():Clone();
                    local l_HumanoidRootPart_0 = v21:FindFirstChild("HumanoidRootPart");
                    local l_Seat_0 = v21:FindFirstChild("Seat");
                    if l_HumanoidRootPart_0 then
                        Debris:AddItem(v21, 60);
                        v21.Parent = workspace:WaitForChild("Stuff");
                        l_HumanoidRootPart_0.CFrame = (l_Handle_0.CFrame * CFrame.new(0, 0, 0) + Vector3.new(0, 30, 0, 0)) * CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0);
                        l_HumanoidRootPart_0.Velocity = (l_HumanoidRootPart_0.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)).lookVector * 25;
                        local v24 = 0;
                        local v25 = GetAllConnectedParts(l_HumanoidRootPart_0);
                        for _, v27 in pairs(v25) do
                            v24 = v24 + v27:GetMass();
                        end;
                        v24 = v24 * Gravity;
                        local v28 = Create("BodyVelocity")({
                            Name = "BodyVelocity", 
                            maxForce = Vector3.new(v24, v24 * 100, v24), 
                            velocity = (l_HumanoidRootPart_0.CFrame * CFrame.Angles(0, 0, 0)).lookVector * 100, 
                            Parent = l_HumanoidRootPart_0
                        });
                        v28.velocity = v28.velocity + Vector3.new(0, -10, 0, 0);
                        local _ = Create("BodyGyro")({
                            Name = "BodyGyro", 
                            maxTorque = Vector3.new(100000000, 100000000, 100000000, 0), 
                            cframe = l_HumanoidRootPart_0.CFrame, 
                            Parent = l_HumanoidRootPart_0
                        });
                        if l_Seat_0 then
                            local l_Character_0 = l_Player_0.Character;
                            if l_Character_0 and l_Character_0.Parent then
                                local l_HumanoidRootPart_1 = l_Character_0:FindFirstChild("HumanoidRootPart");
                                if l_HumanoidRootPart_1 then
                                    local _ = Create("Weld")({
                                        Name = "SeatWeld", 
                                        Part0 = l_Seat_0, 
                                        Part1 = l_HumanoidRootPart_1, 
                                        C0 = CFrame.new(0, l_Seat_0.Size.Y / 2, 0), 
                                        C1 = CFrame.new(0, -1.5, 0), 
                                        Parent = l_Seat_0
                                    });
                                end;
                            end;
                        end;
                        l_Handle_0.Transparency = 1;
                        Debris:AddItem(l_Tool_0, 0);
                        l_Tool_0:Destroy();
                        return true;
                    else
                        return false;
                    end;
                end
            };
        end;
    end;
end;
return {
    GetData = GetData
};