Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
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
StunScript = script:WaitForChild("StunScript");
GetData = function(v0) --[[ Line: 24 ]] --[[ Name: GetData ]]
    local _ = v0.Player;
    local _ = v0.Tool;
    return {
        CatchPlayer = function(v3) --[[ Line: 27 ]] --[[ Name: CatchPlayer ]]
            if not v3 or not v3.Parent then
                return;
            else
                local l_Humanoid_0 = v3:FindFirstChild("Humanoid");
                if not l_Humanoid_0 or l_Humanoid_0.Health == 0 then
                    return;
                elseif v3:FindFirstChild(StunScript.Name) then
                    return;
                else
                    local v5 = StunScript:Clone();
                    v5.Disabled = false;
                    v5.Parent = v3;
                    return;
                end;
            end;
        end
    };
end;
return {
    GetData = GetData
};