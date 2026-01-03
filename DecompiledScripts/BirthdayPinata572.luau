Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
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
GetData = function(v0) --[[ Line: 22 ]] --[[ Name: GetData ]]
    local _ = v0.Player;
    local _ = v0.Tool;
    return {
        GetGearIds = function() --[[ Line: 25 ]] --[[ Name: GetGearIds ]]
            return {
                29100543, 
                10472779, 
                34399428, 
                20056642, 
                25695001, 
                16214845, 
                20056642, 
                12848902
            };
        end
    };
end;
return {
    GetData = GetData
};