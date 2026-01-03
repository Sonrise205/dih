Players = game:GetService("Players");
Debris = game:GetService("Debris");
InsertService = game:GetService("InsertService");
Contents = script:WaitForChild("Contents");
Effects = script:WaitForChild("Effects");
InsertAsset = function(v0) --[[ Line: 10 ]] --[[ Name: InsertAsset ]]
    local v1 = InsertService:LoadAsset(v0);
    local v2 = v1:GetChildren()[1]:Clone();
    Debris:AddItem(v1, 0);
    return v2;
end;
GetData = function(v3) --[[ Line: 17 ]] --[[ Name: GetData ]]
    local _ = v3.Player;
    local l_Tool_0 = v3.Tool;
    local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
    if not l_Handle_0 then
        return;
    else
        local function v7() --[[ Line: 24 ]] --[[ Name: LaunchFirework ]]

        end;
        (function() --[[ Line: 26 ]] --[[ Name: SetUpFirework ]]
            -- upvalues: l_Tool_0 (copy), l_Handle_0 (copy)
            if l_Tool_0:FindFirstChild("ToolScript") then
                return;
            else
                for _, v9 in pairs(Contents:GetChildren()) do
                    local v10 = v9:Clone();
                    if v10:IsA("BaseScript") then
                        v10.Disabled = false;
                    end;
                    v10.Parent = l_Tool_0;
                end;
                for _, v12 in pairs(Effects:GetChildren()) do
                    v12:Clone().Parent = l_Handle_0;
                end;
                return;
            end;
        end)();
        return {
            LaunchFirework = v7
        };
    end;
end;
return {
    GetData = GetData
};