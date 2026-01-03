http = game:GetService("HttpService");
rs = game:GetService("RunService");
step = rs.RenderStepped;
inventory = require(game.ReplicatedStorage:WaitForChild("Inventory"));
easing = require(game.ReplicatedStorage:WaitForChild("Easing"));
inOutQuad = easing.inOutQuad;
qid = "xmas2024";
return {
    Server = function(v0, v1, v2) --[[ Line: 11 ]] --[[ Name: Server ]]
        local v3 = require(game.ServerScriptService.MiniModule);
        local l_Parent_0 = v1.Parent.Parent;
        local v5 = require(l_Parent_0.items);
        local v6 = http:JSONDecode(v2.Value);
        local l_Misc_0 = v0:FindFirstChild("Misc");
        if l_Misc_0 then
            local l_sackcharge24_0 = l_Misc_0:FindFirstChild("sackcharge24");
            local l_baublecharge24_0 = l_Misc_0:FindFirstChild("baublecharge24");
            if l_sackcharge24_0 and l_baublecharge24_0 then
                local v10 = v5.getNextItem(v0, l_sackcharge24_0.Value);
                if v10 and l_baublecharge24_0.Value >= v10[2] then
                    l_baublecharge24_0.Value = l_baublecharge24_0.Value - v10[2];
                    inventory.add(v0, v10[1], 1);
                    if v6[qid][1] == 3 and v6[qid][2] == 0 then
                        v6[qid][2] = 1;
                        v2.Value = http:JSONEncode(v6);
                    end;
                    v3.ObtainItem(v0, v10[1]);
                    if inventory.getamount(v0, v10[1]) == 1 then
                        game.ReplicatedStorage.newitem:FireClient(v0, v10[1]);
                        v0.Misc.alerto.Value = true;
                    end;
                    l_sackcharge24_0.Value = l_sackcharge24_0.Value + 1;
                    local l_saveval_0 = l_Misc_0.saveval;
                    l_saveval_0.Value = l_saveval_0.Value + 1;
                end;
            end;
        end;
    end, 
    Client = function(_, v13, _) --[[ Line: 40 ]] --[[ Name: Client ]]
        local _ = v13.Parent.Parent.PrimaryPart:FindFirstChildOfClass("ProximityPrompt");
    end
};