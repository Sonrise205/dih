Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
BasePart = Instance.new("Part");
BasePart.Material = Enum.Material.Plastic;
BasePart.Shape = Enum.PartType.Block;
BasePart.TopSurface = Enum.SurfaceType.Smooth;
BasePart.BottomSurface = Enum.SurfaceType.Smooth;
BasePart.FormFactor = Enum.FormFactor.Custom;
BasePart.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
BasePart.Locked = true;
BasePart.CanCollide = true;
BasePart.Anchored = false;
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
Snake = Contents.Snake:Clone();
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
GetData = function(v3) --[[ Line: 51 ]] --[[ Name: GetData ]]
    local l_Player_0 = v3.Player;
    local _ = v3.Tool;
    return {
        SummonSnakes = function(v6) --[[ Line: 54 ]] --[[ Name: SummonSnakes ]]
            -- upvalues: l_Player_0 (copy)
            local l_Character_0 = l_Player_0.Character;
            if not l_Character_0 or not l_Character_0.Parent then
                return;
            else
                local l_HumanoidRootPart_0 = l_Character_0:FindFirstChild("HumanoidRootPart");
                if not l_HumanoidRootPart_0 then
                    return;
                else
                    local _ = Create("ObjectValue")({
                        Name = "Creator", 
                        Value = l_Player_0, 
                        Parent = Snake
                    });
                    local l_Snake_ModelSize_0 = Snake:GetModelSize();
                    local l_CFrame_0 = l_HumanoidRootPart_0.CFrame;
                    local v12 = 0;
                    for _, v14 in pairs(Snake:GetChildren()) do
                        if v14:IsA("BasePart") then
                            v12 = v12 + v14:GetMass();
                        end;
                    end;
                    v12 = v12 * 196.2;
                    for v15 = 1, 5 do
                        local v16 = Snake:Clone();
                        local v17 = CFrame.new(l_CFrame_0.p, (Vector3.new(v6.X, l_CFrame_0.p.Y, v6.Z)));
                        local v18, _, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29 = (v17 + v17.lookVector * ((l_HumanoidRootPart_0.Size.Z / 2 + l_Snake_ModelSize_0.Z / 2) * 1.5 + 3)):components();
                        local v30 = CFrame.new(v18, l_CFrame_0.p.Y, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29) * CFrame.new(-5 + 3 * (v15 - 1), 0, 0);
                        local l_Head_0 = v16.Head;
                        l_Head_0.CFrame = v30;
                        v17 = CFrame.new(l_CFrame_0.p, l_Head_0.Position);
                        local v32 = v17.lookVector * 50;
                        local l_BodyVelocity_0 = Instance.new("BodyVelocity");
                        l_BodyVelocity_0.Name = "BodyVelocity";
                        l_BodyVelocity_0.MaxForce = Vector3.new(v12, 0, v12);
                        l_BodyVelocity_0.Velocity = v32;
                        l_BodyVelocity_0.Parent = l_Head_0;
                        local l_BodyGyro_0 = Instance.new("BodyGyro");
                        l_BodyGyro_0.Name = "BodyGyro";
                        l_BodyGyro_0.MaxTorque = Vector3.new(1e999, 1e999, 1e999, 0);
                        l_BodyGyro_0.CFrame = v17;
                        l_BodyGyro_0.Parent = l_Head_0;
                        l_Head_0.Velocity = v32;
                        Debris:AddItem(v16, 8);
                        v16.Parent = game:GetService("Workspace");
                    end;
                    return;
                end;
            end;
        end
    };
end;
return {
    GetData = GetData
};