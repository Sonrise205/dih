Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
HatTable = require(script:WaitForChild("Hats"));
ShirtTable = require(script:WaitForChild("Shirts"));
PantsTable = require(script:WaitForChild("Pants"));
Banned = {
    "SparkleTimeFedora", 
    "Dominus", 
    "Federation", 
    "DominoCrown", 
    "):"
};
for v0, v1 in pairs(Banned) do
    for _, v3 in pairs(HatTable) do
        if string.find(string.lower(string.gsub(v3.Name, " ", "")), string.lower(v1)) then
            table.remove(HatTable, v0);
        end;
    end;
end;
InsertAsset = function(v4) --[[ Line: 21 ]] --[[ Name: InsertAsset ]]
    local v5 = InsertService:LoadAsset(v4);
    local v6 = v5:GetChildren()[1]:Clone();
    Debris:AddItem(v5, 0);
    return v6;
end;
GetRandomAssets = function() --[[ Line: 28 ]] --[[ Name: GetRandomAssets ]]
    local v7 = {};
    for _ = 1, 3 do
        local v9 = HatTable[math.random(1, #HatTable)];
        table.insert(v7, (InsertAsset(v9.AssetId)));
    end;
    local v10 = InsertAsset(ShirtTable[math.random(1, #ShirtTable)].AssetId);
    local v11 = InsertAsset(PantsTable[math.random(1, #PantsTable)].AssetId);
    for _, v13 in pairs({
        v10, 
        v11
    }) do
        table.insert(v7, v13);
    end;
    return v7;
end;
GetData = function(v14) --[[ Line: 43 ]] --[[ Name: GetData ]]
    local l_Player_0 = v14.Player;
    local l_Tool_0 = v14.Tool;
    return {
        ActivateDisguise = function() --[[ Line: 46 ]] --[[ Name: ActivateDisguise ]]
            -- upvalues: l_Player_0 (copy), l_Tool_0 (copy)
            local l_Character_0 = l_Player_0.Character;
            if not l_Character_0 then
                return;
            else
                l_Tool_0.Enabled = false;
                local v18 = {};
                for _, v20 in pairs(l_Character_0:GetChildren()) do
                    if v20:IsA("Accoutrement") or v20:IsA("Clothing") then
                        table.insert(v18, v20);
                        v20.Parent = nil;
                    end;
                end;
                local v21 = GetRandomAssets();
                for _, v23 in pairs(v21) do
                    v23.Parent = l_Character_0;
                end;
                local v24 = nil;
                if l_Character_0:FindFirstChild("Torso") then
                    v24 = l_Character_0.Torso:FindFirstChild("roblox");
                    if v24 then
                        v24.Parent = nil;
                    end;
                end;
                wait(30);
                for _, v26 in pairs(v21) do
                    v26:Destroy();
                end;
                for _, v28 in pairs(v18) do
                    v28.Parent = l_Character_0;
                end;
                if v24 then
                    v24.Parent = l_Character_0:FindFirstChild("Torso");
                end;
                wait(8);
                l_Tool_0.Enabled = true;
                return;
            end;
        end
    };
end;
return {
    GetData = GetData
};