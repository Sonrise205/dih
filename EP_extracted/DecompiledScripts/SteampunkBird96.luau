Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
Scripts = script:WaitForChild("Scripts");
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
    GetData = function(v0) --[[ Line: 27 ]]
        if not v0.Character then
            return;
        else
            return {
                CreateBird = function() --[[ Line: 32 ]] --[[ Name: CreateBird ]]
                    local v1 = InsertService:LoadAsset(355582853);
                    local v2 = v1:GetChildren()[1]:Clone();
                    Debris:AddItem(v1, 1);
                    for _, v4 in pairs(Scripts:GetChildren()) do
                        local v5 = v4:Clone();
                        if v4:IsA("BaseScript") then
                            v5.Disabled = false;
                        end;
                        v5.Parent = v2;
                    end;
                    return v2;
                end
            };
        end;
    end
};