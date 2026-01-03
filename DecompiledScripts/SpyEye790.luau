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
GetData = function(v3) --[[ Line: 37 ]] --[[ Name: GetData ]]
    local _ = v3.Player;
    local l_Tool_0 = v3.Tool;
    return {
        AddThermal = function() --[[ Line: 41 ]] --[[ Name: AddThermal ]]
            -- upvalues: l_Tool_0 (copy)
            for _, v7 in pairs(l_Tool_0:GetChildren()) do
                if v7:IsA("BaseScript") and v7.Name == Contents.ThermalScript.Name then
                    v7:Destroy();
                end;
            end;
            local v8 = Contents.ThermalScript:Clone();
            v8.Disabled = false;
            v8.Parent = l_Tool_0;
        end
    };
end;
return {
    GetData = GetData
};