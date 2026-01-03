Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
BaseUrl = "http://www.roblox.com/asset/?id=";
Contents = script:WaitForChild("Contents");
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
    GetData = function(v0) --[[ Line: 29 ]]
        local _ = v0.Tool;
        local _ = v0.Player;
        return {
            CraftHorse = function() --[[ Line: 32 ]] --[[ Name: CraftHorse ]]
                return Contents.WesternHorseMount:Clone();
            end
        };
    end
};