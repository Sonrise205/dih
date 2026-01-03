http = game:GetService("HttpService");
rs = game:GetService("RunService");
step = rs.RenderStepped;
inventory = require(game.ReplicatedStorage:WaitForChild("Inventory"));
easing = require(game.ReplicatedStorage:WaitForChild("Easing"));
inOutQuad = easing.inOutQuad;
item = "Living Snowball";
return {
    Server = function(v0, v1, v2) --[[ Line: 11 ]] --[[ Name: Server ]]
        local v3 = require(game.ServerScriptService.MiniModule);
        local l_Parent_0 = v1.Parent.Parent;
        local _ = require(l_Parent_0.items);
        local _ = http:JSONDecode(v2.Value);
        local l_Misc_0 = v0:FindFirstChild("Misc");
        if l_Misc_0 then
            local l_xmas2025Baubles_0 = l_Misc_0:FindFirstChild("xmas2025Baubles");
            if l_xmas2025Baubles_0 and not inventory.getawarded(v0, item) and l_xmas2025Baubles_0.Value >= 1000 then
                l_xmas2025Baubles_0.Value = l_xmas2025Baubles_0.Value - 1000;
                inventory.add(v0, item, 1);
                v3.ObtainItem(v0, item);
                if inventory.getamount(v0, item) == 1 then
                    game.ReplicatedStorage.newitem:FireClient(v0, item);
                    v0.Misc.alerto.Value = true;
                end;
                local l_saveval_0 = l_Misc_0.saveval;
                l_saveval_0.Value = l_saveval_0.Value + 1;
            end;
        end;
    end, 
    Client = function(_, v11, _) --[[ Line: 33 ]] --[[ Name: Client ]]
        local _ = v11.Parent.Parent.PrimaryPart:FindFirstChildOfClass("ProximityPrompt");
    end
};