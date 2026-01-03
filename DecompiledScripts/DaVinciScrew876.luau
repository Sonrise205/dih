Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
BaseUrl = "http://www.roblox.com/asset/?id=";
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
DaVinciScrew = Create("Model")({
    Name = "DaVinciScrew"
});
Body = BasePart:Clone();
Body.Name = "Body";
Body.Size = Vector3.new(1, 2, 1, 0);
Body.CanCollide = false;
Body.Parent = DaVinciScrew;
Create("SpecialMesh")({
    Name = "Mesh", 
    MeshType = Enum.MeshType.FileMesh, 
    MeshId = BaseUrl .. "454699218", 
    TextureId = BaseUrl .. "460591474", 
    Scale = Vector3.new(0.18799999356269836, 0.18799999356269836, 0.18799999356269836, 0), 
    VertexColor = Vector3.new(1, 1, 1, 0), 
    Offset = Vector3.new(0, 0, 0, 0), 
    Parent = Body
});
Sail = BasePart:Clone();
Sail.Name = "Sail";
Sail.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224, 0);
Sail.CanCollide = false;
Sail.Parent = DaVinciScrew;
Create("SpecialMesh")({
    Name = "Mesh", 
    MeshType = Enum.MeshType.FileMesh, 
    MeshId = BaseUrl .. "454699281", 
    TextureId = BaseUrl .. "460591474", 
    Scale = Vector3.new(0.18799999356269836, 0.18799999356269836, 0.18799999356269836, 0), 
    VertexColor = Vector3.new(1, 1, 1, 0), 
    Offset = Vector3.new(0, 0, 0, 0), 
    Parent = Sail
});
Create("Motor6D")({
    Name = "Motor", 
    Part0 = Body, 
    Part1 = Sail, 
    C0 = CFrame.new(0, 0.518864632, 0, 1, 0, 0, 0, 0, -1, 0, 1, 0), 
    C1 = CFrame.new(-0, 0, -0, 1, 0, 0, 0, 0, -1, 0, 1, 0), 
    DesiredAngle = 99999999, 
    CurrentAngle = 0, 
    MaxVelocity = 0.05, 
    Parent = Body
});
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
GetData = function(v3) --[[ Line: 96 ]] --[[ Name: GetData ]]
    local l_Player_0 = v3.Player;
    local l_Tool_0 = v3.Tool;
    local v6 = nil;
    local function v18(_) --[[ Line: 100 ]] --[[ Name: MakeNPC ]]
        -- upvalues: v6 (ref), l_Player_0 (copy), l_Tool_0 (copy)
        v6 = DaVinciScrew:Clone();
        local v8 = {
            {
                Name = "Creator", 
                Value = l_Player_0, 
                Class = "ObjectValue"
            }, 
            {
                Name = "Tool", 
                Value = l_Tool_0, 
                Class = "ObjectValue"
            }, 
            {
                Name = "Offset", 
                Value = Vector3.new(4.5, 2.049999952316284, -0.5, 0), 
                Class = "Vector3Value"
            }
        };
        for _, v10 in pairs(v8) do
            local _ = Create(v10.Class)({
                Name = v10.Name, 
                Value = v10.Value, 
                Parent = v6
            });
        end;
        for _, v13 in pairs({
            Contents.Controller, 
            Contents.Remover
        }) do
            local v14 = v13:Clone();
            v14.Disabled = false;
            v14.Parent = v6;
        end;
        for _, v16 in pairs(Contents) do
            local v17 = v16:Clone();
            if v17:IsA("BaseScript") then
                v17.Disabled = false;
            end;
            v17.Parent = v6;
        end;
        return v6;
    end;
    local function v22() --[[ Line: 128 ]] --[[ Name: InsertNPC ]]
        -- upvalues: v6 (ref), l_Player_0 (copy)
        if not v6 then
            return;
        else
            local l_Character_0 = l_Player_0.Character;
            if not l_Character_0 then
                return;
            else
                local l_HumanoidRootPart_0 = l_Character_0:FindFirstChild("HumanoidRootPart");
                local l_Body_0 = v6:FindFirstChild("Body");
                if not l_Body_0 then
                    return;
                else
                    v6.Parent = game:GetService("Workspace");
                    l_Body_0.CFrame = l_HumanoidRootPart_0.CFrame * CFrame.new(v6.Offset.Value);
                    return;
                end;
            end;
        end;
    end;
    return {
        MakeNPC = v18, 
        InsertNPC = v22
    };
end;
return {
    GetData = GetData
};