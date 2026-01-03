Players = game:GetService("Players");
Debris = game:GetService("Debris");
RbxUtility = LoadLibrary("RbxUtility");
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
GetData = function(v3) --[[ Line: 23 ]] --[[ Name: GetData ]]
    local _ = v3.Player;
    local l_Tool_0 = v3.Tool;
    local l_Handle_0 = l_Tool_0:FindFirstChild("Handle");
    if l_Handle_0 then
        for _, v8 in pairs(l_Handle_0:GetChildren()) do
            if v8:IsA("Sound") then
                v8:Destroy();
            end;
        end;
    end;
    local function v12() --[[ Line: 34 ]] --[[ Name: GetMusic ]]
        local v9 = {};
        for _, v11 in pairs(Contents.Music:GetChildren()) do
            if v11:IsA("Sound") then
                table.insert(v9, v11:Clone());
            end;
        end;
        return v9;
    end;
    return {
        GetMusic = v12, 
        PlayMusic = function() --[[ Line: 43 ]] --[[ Name: PlayMusic ]]
            -- upvalues: l_Tool_0 (copy), v12 (copy)
            local l_Handle_1 = l_Tool_0:FindFirstChild("Handle");
            if not l_Handle_1 then
                return;
            else
                local v14 = true;
                local v15 = v12();
                local v16 = v15[math.random(1, #v15)]:Clone();
                local v17 = nil;
                v17 = l_Tool_0.Unequipped:connect(function() --[[ Line: 52 ]]
                    -- upvalues: v14 (ref), v16 (copy)
                    v14 = false;
                    if v16 then
                        v16:Stop();
                        Debris:AddItem(v16, 0.5);
                    end;
                end);
                v16.Parent = l_Handle_1;
                v16:Play();
                wait(v16.Length.Value);
                if v17 then
                    v17:disconnect();
                end;
                if v14 then
                    v16:Stop();
                    Debris:AddItem(v16, 0.5);
                end;
                return;
            end;
        end
    };
end;
return {
    GetData = GetData
};