Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
RbxUtility = LoadLibrary("RbxUtility");
Create = RbxUtility.Create;
ControllerScript = script:WaitForChild("ControllerScript");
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
        local l_Tool_0 = v0.Tool;
        if not l_Tool_0 then
            return;
        else
            return {
                FunctionNunchucks = function() --[[ Line: 32 ]] --[[ Name: FunctionNunchucks ]]
                    -- upvalues: l_Tool_0 (copy)
                    if not l_Tool_0:FindFirstChild(ControllerScript.Name) then
                        local v2 = ControllerScript:Clone();
                        v2.Disabled = false;
                        v2.Parent = l_Tool_0;
                    end;
                end
            };
        end;
    end
};