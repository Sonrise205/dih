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
Contents = {};
for _, v4 in pairs(ContentsFolder:GetChildren()) do
    local v5 = {};
    for _, v7 in pairs(v4:GetChildren()) do
        local v8 = v7:Clone();
        if v7:IsA("ModuleScript") then
            v8 = {
                Object = v8, 
                Module = require(v7)
            };
        end;
        v5[v7.Name] = v8;
    end;
    Contents[v4.Name] = v5;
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
GetData = function(v9) --[[ Line: 50 ]] --[[ Name: GetData ]]
    local l_Player_0 = v9.Player;
    local l_Torso_0 = l_Player_0.Character:WaitForChild("Torso");
    local l_Tool_0 = v9.Tool;
    local l_Handle_0 = l_Tool_0:WaitForChild("Handle");
    local _ = function() --[[ Line: 57 ]] --[[ Name: EnableTool ]]
        -- upvalues: l_Tool_0 (copy)
        for _, v15 in pairs(Contents.Scripts) do
            for _, v17 in pairs(l_Tool_0:GetChildren()) do
                if v17:IsA("BaseScript") and v17.Name == v15.Name then
                    v17:Destroy();
                end;
            end;
        end;
        for _, v19 in pairs(Contents.Scripts) do
            local v20 = v19:Clone();
            v20.Disabled = false;
            v20.Parent = l_Tool_0;
        end;
        local l_Handle_1 = l_Tool_0:FindFirstChild("Handle");
        if l_Handle_1 then
            for _, v23 in pairs(l_Handle_1:GetChildren()) do
                if v23:IsA("Sound") then
                    v23:Destroy();
                end;
            end;
            for _, v25 in pairs(Contents.Sounds) do
                v25:Clone().Parent = l_Handle_1;
            end;
        end;
    end;
    return {
        DamagePlayer = function(_) --[[ Line: 84 ]] --[[ Name: DamagePlayer ]]
            -- upvalues: l_Handle_0 (copy), l_Torso_0 (copy), l_Player_0 (copy)
            local function v29(v28) --[[ Line: 85 ]] --[[ Name: CreateCube ]]
                return (Create("Part")({
                    Name = "Cube", 
                    FormFactor = "Custom", 
                    Size = Vector3.new(2, 2, 2, 0), 
                    BrickColor = BrickColor.new("Teal"), 
                    CFrame = CFrame.new(v28), 
                    TopSurface = "Smooth", 
                    BottomSurface = "Smooth", 
                    CanCollide = false, 
                    Anchored = true; 
                    Create("PointLight")({
                        Color = Color3.new(0.11764705882352941, 0.9176470588235294, 1), 
                        Brightness = 6
                    })
                }));
            end;
            local v30 = {};
            table.insert(v30, (Vector3.new(-1, 0, 0, 0)));
            table.insert(v30, (Vector3.new(1, 0, 0, 0)));
            table.insert(v30, (Vector3.new(0, -1, 0, 0)));
            table.insert(v30, (Vector3.new(0, 1, 0, 0)));
            table.insert(v30, (Vector3.new(0, 0, -1, 0)));
            table.insert(v30, (Vector3.new(0, 0, 1, 0)));
            for _ = 1, 3 do
                local v32 = v30[math.random(1, #v30)];
                local v33 = v29(l_Handle_0.CFrame.p + l_Torso_0.CFrame.lookVector * 0.25);
                v33.Velocity = v32;
                v33.Parent = workspace:WaitForChild("Stuff");
                local v34 = Contents.Extra.CubeScript:Clone();
                v34.Parent = v33;
                v34:WaitForChild("Owner").Value = l_Player_0;
                v34.Disabled = false;
            end;
        end
    };
end;
return {
    GetData = GetData
};