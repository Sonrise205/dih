local l_Players_0 = game:GetService("Players");
local l_ToolModules_0 = script.ToolModules;
local l_Scripts_0 = script.Scripts;
local v3 = {};
for _, v5 in next, l_ToolModules_0:GetChildren() do
    if v5:IsA("ModuleScript") then
        v3[v5.Name] = require(v5);
    end;
end;
local v6 = {};
local v7 = {};
v7.__index = v7;
v7.BindActivateFunction = function(v8, v9, v10) --[[ Line: 19 ]] --[[ Name: BindActivateFunction ]]
    v8.BindedActivateFunctions[v9] = v10;
end;
v7.UnbindActivateFunction = function(v11, v12) --[[ Line: 23 ]] --[[ Name: UnbindActivateFunction ]]
    v11.BindedActivateFunctions[v12] = nil;
end;
v7.BindEquippedFunction = function(v13, v14, v15) --[[ Line: 27 ]] --[[ Name: BindEquippedFunction ]]
    v13.BindedEquippedFunctions[v14] = v15;
end;
v7.UnbindEquippedFunction = function(v16, v17) --[[ Line: 31 ]] --[[ Name: UnbindEquippedFunction ]]
    v16.BindedEquippedFunctions[v17] = nil;
end;
v7.BindUnequippedFunction = function(v18, v19, v20) --[[ Line: 35 ]] --[[ Name: BindUnequippedFunction ]]
    v18.BindedUnequippedFunctions[v19] = v20;
end;
v7.UnbindUnequippedFunction = function(v21, v22) --[[ Line: 39 ]] --[[ Name: UnbindUnequippedFunction ]]
    v21.BindedUnequippedFunctions[v22] = nil;
end;
v7.IsPlayerAlive = function(v23) --[[ Line: 43 ]] --[[ Name: IsPlayerAlive ]]
    return v23.Player and v23.Player.Parent and v23.Character and v23.Character.Parent and v23.Humanoid and v23.Humanoid.Parent and v23.Humanoid.Health > 0 and v23.Character:FindFirstChild("Head") and v23.Character.Head.Parent and v23.RootPart and v23.RootPart.Parent;
end;
v7.SetupLocalScript = function(v24, v25) --[[ Line: 47 ]] --[[ Name: SetupLocalScript ]]
    -- upvalues: l_Scripts_0 (copy)
    if not v25 or type(v25) ~= "string" then
        return;
    else
        local l_l_Scripts_0_FirstChild_0 = l_Scripts_0:FindFirstChild(v25);
        if not l_l_Scripts_0_FirstChild_0 then
            return;
        else
            l_l_Scripts_0_FirstChild_0 = l_l_Scripts_0_FirstChild_0:Clone();
            l_l_Scripts_0_FirstChild_0.Parent = v24.Tool;
            l_l_Scripts_0_FirstChild_0.Disabled = false;
            return;
        end;
    end;
end;
v7.SetupRemoteFunctions = function(v27) --[[ Line: 58 ]] --[[ Name: SetupRemoteFunctions ]]
    v27.Remotes = v27.Tool:FindFirstChild("Remotes") or Instance.new("Folder");
    v27.Remotes.Name = "Remotes";
    v27.Remotes.Parent = v27.Tool;
    v27.ClientControls = v27.Remotes:FindFirstChild("ClientControls") or Instance.new("RemoteFunction");
    v27.ClientControls.Name = "ClientControls";
    v27.ClientControls.Parent = v27.Remotes;
    v27.ServerControls = v27.Remotes:FindFirstChild("ServerControls") or Instance.new("RemoteFunction");
    v27.ServerControls.Name = "ServerControls";
    v27.ServerControls.Parent = v27.Remotes;
    v27:SetupLocalScript("RemoteScript");
end;
v6.new = function(v28, v29, v30) --[[ Line: 75 ]] --[[ Name: new ]]
    -- upvalues: v7 (copy), l_Players_0 (copy), v3 (copy)
    local v31 = setmetatable({}, v7);
    v31.Service = v28;
    v31.Tool = v29;
    v31.BindedActivateFunctions = {};
    v31.BindedEquippedFunctions = {};
    v31.BindedUnequippedFunctions = {};
    v31:BindActivateFunction("default_function", function() --[[ Line: 83 ]]
        -- upvalues: v31 (copy)
        if not v31.Class then
            return;
        else
            v31.Class:OnActivated();
            return;
        end;
    end);
    v31:BindEquippedFunction("default_function", function() --[[ Line: 84 ]]
        -- upvalues: v31 (copy)
        if not v31.Class then
            return;
        else
            v31.Class:OnEquipped();
            return;
        end;
    end);
    v31:BindUnequippedFunction("default_function", function() --[[ Line: 85 ]]
        -- upvalues: v31 (copy)
        if not v31.Class then
            return;
        else
            v31.Class:OnUnequipped();
            return;
        end;
    end);
    v31.Tool.Activated:Connect(function() --[[ Line: 87 ]]
        -- upvalues: v31 (copy)
        if not v31.Tool.Enabled then
            return;
        elseif not v31:IsPlayerAlive() then
            return;
        else
            v31.Tool.Enabled = false;
            for _, v33 in next, v31.BindedActivateFunctions do
                v33();
            end;
            v31.Tool.Enabled = true;
            return;
        end;
    end);
    v31.Tool.Equipped:Connect(function() --[[ Line: 99 ]]
        -- upvalues: v31 (copy), l_Players_0 (ref)
        v31.Character = v31.Tool.Parent;
        v31.Player = l_Players_0:GetPlayerFromCharacter(v31.Character);
        v31.Humanoid = v31.Character:FindFirstChildOfClass("Humanoid");
        v31.RootPart = v31.Humanoid.RootPart;
        if not v31:IsPlayerAlive() then
            return;
        else
            for _, v35 in next, v31.BindedEquippedFunctions do
                v35();
            end;
            return;
        end;
    end);
    v31.Tool.Unequipped:Connect(function() --[[ Line: 112 ]]
        -- upvalues: v31 (copy)
        for _, v37 in next, v31.BindedUnequippedFunctions do
            v37();
        end;
        v31.Player = nil;
        v31.Character = nil;
        v31.RootPart = nil;
        v31.Humanoid = nil;
    end);
    if v30 then
        v31.Class = v3[v30].new(v29, v31);
    end;
    return v31;
end;
return v6;