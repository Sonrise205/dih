Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
LabTableModel = InsertService:LoadAsset(402168290);
LabTable = LabTableModel:GetChildren()[1]:Clone();
Debris:AddItem(LabTableModel, 1);
RbxUtility = require(game.ReplicatedStorage.LoadLibrary.RbxUtility);
Create = RbxUtility.Create;
LabTable = script:WaitForChild("DeluxeExplodingLabTable");
Scripts = script:WaitForChild("Scripts");
BaseUrl = "http://www.roblox.com/asset/?id=";
Gravity = 196.1;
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
GetAllConnectedParts = function(v0) --[[ Line: 34 ]] --[[ Name: GetAllConnectedParts ]]
    local v1 = {};
    local function v2(v3) --[[ Line: 36 ]] --[[ Name: GetConnectedParts ]]
        -- upvalues: v1 (copy), v2 (copy)
        for _, v5 in pairs(v3:GetConnectedParts()) do
            local v6 = false;
            for _, v8 in pairs(v1) do
                if v5 == v8 then
                    v6 = true;
                end;
            end;
            if not v6 then
                table.insert(v1, v5);
                v2(v5);
            end;
        end;
    end;
    v2(v0);
    return v1;
end;
GetData = function(v9) --[[ Line: 54 ]] --[[ Name: GetData ]]
    local l_Player_0 = v9.Player;
    local l_Tool_0 = v9.Tool;
    if not l_Player_0 or not l_Tool_0 then
        return;
    else
        local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
        if not l_Handle_0 then
            return;
        else
            return {
                SpawnLabTable = function() --[[ Line: 64 ]] --[[ Name: SpawnLabTable ]]
                    -- upvalues: l_Tool_0 (copy), l_Player_0 (copy), l_Handle_0 (copy)
                    local v13 = LabTable:Clone();
                    local l_TableTop_0 = v13:FindFirstChild("TableTop");
                    if l_TableTop_0 then
                        l_Tool_0.Enabled = false;
                        local _ = Create("ObjectValue")({
                            Name = "Creator", 
                            Value = l_Player_0, 
                            Parent = v13
                        });
                        l_TableTop_0.CFrame = l_Handle_0.CFrame;
                        local v16 = Scripts.ControlScript:Clone();
                        v16.Disabled = false;
                        v16.Parent = v13;
                        Debris:AddItem(v13, 60);
                        v13.Parent = workspace["Gear Battle"].map.ignore;
                        wait(15);
                        l_Tool_0.Enabled = true;
                        return true;
                    else
                        return false;
                    end;
                end
            };
        end;
    end;
end;
return {
    GetData = GetData
};