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
    local _ = v9.Player;
    local l_Tool_0 = v9.Tool;
    return {
        SharpenKnife = function() --[[ Line: 54 ]] --[[ Name: SharpenKnife ]]
            -- upvalues: l_Tool_0 (copy)
            for _, v13 in pairs(Contents.Scripts) do
                for _, v15 in pairs(l_Tool_0:GetChildren()) do
                    if v15:IsA("BaseScript") and v15.Name == v13.Name then
                        v15:Destroy();
                    end;
                end;
            end;
            for _, v17 in pairs(Contents.Scripts) do
                if v17:IsA("Script") then
                    local v18 = v17:Clone();
                    v18.Disabled = false;
                    v18.Parent = l_Tool_0;
                else
                    v17:Clone().Parent = l_Tool_0;
                end;
            end;
            local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
            if l_Handle_0 then
                for _, v21 in pairs(l_Handle_0:GetChildren()) do
                    if v21:IsA("Sound") then
                        v21:Destroy();
                    end;
                end;
                for _, v23 in pairs(Contents.Sounds) do
                    v23:Clone().Parent = l_Handle_0;
                end;
            end;
        end
    };
end;
return {
    GetData = GetData
};