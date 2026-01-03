return {
    PlaySound = function(v0, v1, v2) --[[ Line: 3 ]] --[[ Name: PlaySound ]]
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = "rbxassetid://" .. v0;
        l_Sound_0.Volume = v1;
        l_Sound_0.PlaybackSpeed = v2;
        l_Sound_0.Parent = workspace;
        l_Sound_0:Play();
        l_Sound_0.Ended:Connect(function() --[[ Line: 10 ]]
            -- upvalues: l_Sound_0 (copy)
            l_Sound_0:Destroy();
        end);
    end, 
    NumberToText = function(v4) --[[ Line: 15 ]] --[[ Name: NumberToText ]]
        v4 = tonumber(v4);
        local v5 = v4 < 0;
        local v6 = tostring((math.abs(v4)));
        if string.len(v6) >= 4 and not string.match(v6, "e") then
            v6 = string.reverse(v6);
            for v7 = 1, math.floor(string.len(v6) / 3 - 0.01) do
                v6 = string.sub(v6, 1, v7 * 3 + (v7 - 1)) .. "," .. string.sub(v6, v7 * 3 + v7);
            end;
            v6 = string.reverse(v6);
        end;
        if v5 then
            v6 = "-" .. v6;
        end;
        return v6;
    end, 
    SecondsToMinutes = function(v8, v9) --[[ Line: 32 ]] --[[ Name: SecondsToMinutes ]]
        local _ = nil;
        local v11 = math.floor(v8 / 60);
        local v12 = v8 - v11 * 60;
        if v9 then
            if v11 <= 9 then
                if v12 <= 9 then
                    return "0" .. v11 .. ":0" .. v12;
                else
                    return "0" .. v11 .. ":" .. v12;
                end;
            elseif v12 <= 9 then
                return v11 .. ":0" .. v12;
            else
                return v11 .. ":" .. v12;
            end;
        elseif v12 <= 9 then
            return v11 .. ":0" .. v12;
        else
            return v11 .. ":" .. v12;
        end;
    end, 
    SecondsToHours = function(v13) --[[ Line: 60 ]] --[[ Name: SecondsToHours ]]
        local v14 = nil;
        local v15 = math.floor(v13 / 3600);
        local v16 = math.floor((v13 - v15 * 3600) / 60);
        local v17 = v13 - v15 * 3600 - v16 * 60;
        v14 = tostring(v15);
        v14 = if v16 <= 9 then v14 .. ":0" .. v16 else v14 .. ":" .. v16;
        if v17 <= 9 then
            return v14 .. ":0" .. v17;
        else
            return v14 .. ":" .. v17;
        end;
    end, 
    SecondsToDays = function(v18) --[[ Line: 79 ]] --[[ Name: SecondsToDays ]]
        local v19 = nil;
        local v20 = math.floor(v18 / 86400);
        local v21 = math.floor((v18 - v20 * 86400) / 3600);
        local v22 = math.floor((v18 - v20 * 86400 - v21 * 3600) / 60);
        local v23 = v18 - v20 * 86400 - v21 * 3600 - v22 * 60;
        v19 = tostring(v20);
        v19 = if v21 <= 9 then v19 .. ":0" .. v21 else v19 .. ":" .. v21;
        v19 = if v22 <= 9 then v19 .. ":0" .. v22 else v19 .. ":" .. v22;
        if v23 <= 9 then
            return v19 .. ":0" .. v23;
        else
            return v19 .. ":" .. v23;
        end;
    end, 
    GetDateAndNumber = function(v24) --[[ Line: 104 ]] --[[ Name: GetDateAndNumber ]]
        local v25 = "";
        local v26 = 0;
        for v27 = 1, string.len(v24.Value) do
            if string.sub(v24.Value, v27, v27) == "~" then
                v25 = string.sub(v24.Value, 1, v27 - 1);
                v26 = tonumber((string.sub(v24.Value, v27 + 1)));
            end;
        end;
        return {
            v25, 
            v26
        };
    end, 
    FilterTag = function(v28, v29) --[[ Line: 116 ]] --[[ Name: FilterTag ]]
        local v30 = {
            "<", 
            ">", 
            "penl", 
            "p3nl", 
            "hit"
        };
        local v31 = true;
        if v28.UserId ~= 7568292 then
            v31 = true;
            if v28.UserId ~= 2996287 then
                v31 = true;
                if v28.UserId ~= 200646698 then
                    v31 = true;
                    if v28.UserId ~= 38173842 then
                        v31 = true;
                        if v28.UserId ~= 8291118 then
                            v31 = v28.UserId == 21473630;
                        end;
                    end;
                end;
            end;
        end;
        local l_v28_RankInGroup_0 = v28:GetRankInGroup(2649054);
        local v33 = true;
        if l_v28_RankInGroup_0 ~= 20 then
            v33 = v28.UserId == 7568292;
        end;
        local v34 = v33 or l_v28_RankInGroup_0 == 10 or v28.UserId == 7568292;
        local v35 = true;
        if v28.UserId ~= 7568292 then
            v35 = v28.UserId == 212550361;
        end;
        for _, v37 in pairs(game.ReplicatedStorage.mapmakers:GetChildren()) do
            if v37.Value == v28.userId then
                v35 = true;
            end;
        end;
        if v31 == false then
            v30[#v30 + 1] = "dev";
            v30[#v30 + 1] = "creat";
            v30[#v30 + 1] = "wner";
            v30[#v30 + 1] = "adm";
            v30[#v30 + 1] = "dmin";
            v30[#v30 + 1] = "exec";
            v30[#v30 + 1] = "manager";
            v30[#v30 + 1] = "m0d";
            v30[#v30 + 1] = "\240\159\155\160\239\184\143";
            v30[#v30 + 1] = "\240\159\148\167";
            v30[#v30 + 1] = "\195\161";
            v30[#v30 + 1] = "\195\160";
            v30[#v30 + 1] = "\195\162";
            v30[#v30 + 1] = "\195\164";
            v30[#v30 + 1] = "\195\163";
            v30[#v30 + 1] = "\195\165";
            v30[#v30 + 1] = "\195\167";
            v30[#v30 + 1] = "\195\169";
            v30[#v30 + 1] = "\195\168";
            v30[#v30 + 1] = "\195\170";
            v30[#v30 + 1] = "\195\171";
            v30[#v30 + 1] = "\195\173";
            v30[#v30 + 1] = "\195\172";
            v30[#v30 + 1] = "\195\174";
            v30[#v30 + 1] = "\195\175";
            v30[#v30 + 1] = "\195\177";
            v30[#v30 + 1] = "\195\179";
            v30[#v30 + 1] = "\195\178";
            v30[#v30 + 1] = "\195\180";
            v30[#v30 + 1] = "\195\182";
            v30[#v30 + 1] = "\195\181";
            v30[#v30 + 1] = "\195\184";
            v30[#v30 + 1] = "\195\186";
            v30[#v30 + 1] = "\195\185";
            v30[#v30 + 1] = "\195\187";
            v30[#v30 + 1] = "\195\188";
            v30[#v30 + 1] = "\197\140";
            v30[#v30 + 1] = "\208\156";
            v30[#v30 + 1] = "\208\176";
            v30[#v30 + 1] = "\201\145";
            v30[#v30 + 1] = "\225\186\161";
            v30[#v30 + 1] = "\208\181";
            v30[#v30 + 1] = "\201\155";
            v30[#v30 + 1] = "\196\151";
            v30[#v30 + 1] = "\209\150";
            v30[#v30 + 1] = "\206\185";
            v30[#v30 + 1] = "\208\190";
            v30[#v30 + 1] = "\206\191";
            v30[#v30 + 1] = "\214\133";
            v30[#v30 + 1] = "\207\133";
            v30[#v30 + 1] = "\213\189";
            v30[#v30 + 1] = "\200\175";
            v30[#v30 + 1] = "\225\187\141";
            v30[#v30 + 1] = "\225\187\143";
            v30[#v30 + 1] = "\198\161";
            v30[#v30 + 1] = "\209\128";
            v30[#v30 + 1] = "\213\166";
            v30[#v30 + 1] = "\202\130";
            v30[#v30 + 1] = "\206\189";
            v30[#v30 + 1] = "\209\181";
            v30[#v30 + 1] = "\209\133";
            v30[#v30 + 1] = "\210\179";
            v30[#v30 + 1] = "\209\131";
            v30[#v30 + 1] = "\195\189";
            v30[#v30 + 1] = "\202\144";
            v30[#v30 + 1] = "\197\188";
            v30[#v30 + 1] = "\213\184";
            v30[#v30 + 1] = "\211\143";
            v30[#v30 + 1] = "\225\184\183";
            v30[#v30 + 1] = "\206\186";
            v30[#v30 + 1] = "\209\152";
            v30[#v30 + 1] = "\202\157";
            v30[#v30 + 1] = "\210\187";
            v30[#v30 + 1] = "\196\161";
            v30[#v30 + 1] = "\225\186\185";
            v30[#v30 + 1] = "\212\129";
            v30[#v30 + 1] = "\201\151";
            v30[#v30 + 1] = "\209\129";
            v30[#v30 + 1] = "\198\136";
            v30[#v30 + 1] = "\196\139";
            v30[#v30 + 1] = "\196\133";
        end;
        if v33 == false then
            v30[#v30 + 1] = "hmod";
            v30[#v30 + 1] = "headmod";
        end;
        if v33 == false and v34 == false then
            v30[#v30 + 1] = "mod";
        end;
        if v31 == false and v33 == false and v34 == false then
            v30[#v30 + 1] = "staff";
            v30[#v30 + 1] = "5taff";
            v30[#v30 + 1] = "st4ff";
            v30[#v30 + 1] = "5t4ff";
            v30[#v30 + 1] = "support";
        end;
        if v31 == false and v35 == false then
            v30[#v30 + 1] = "builder";
            v30[#v30 + 1] = "\240\159\148\168";
        end;
        local v38 = true;
        for _, v40 in pairs(v30) do
            if string.match(string.lower(v29), string.lower(v40)) then
                v38 = false;
            end;
        end;
        if v38 and string.len(v29) <= 7 then
            return game:GetService("TextService"):FilterStringAsync(v29, v28.userId):GetNonChatStringForBroadcastAsync();
        else
            return false;
        end;
    end, 
    GetDefaultTag = function(v41) --[[ Line: 247 ]] --[[ Name: GetDefaultTag ]]
        local v42 = true;
        if v41.UserId ~= 7568292 then
            v42 = v41.UserId == 212550361;
        end;
        for _, v44 in pairs(game.ReplicatedStorage.mapmakers:GetChildren()) do
            if v44.Value == v41.userId then
                v42 = true;
            end;
        end;
        if v41.UserId == 7568292 then
            return {
                "DEV", 
                Color3.new(math.clamp(BrickColor.new("Royal purple").Color.r * 1.5, 0, 1), math.clamp(BrickColor.new("Royal purple").Color.g * 1.5, 0, 1), (math.clamp(BrickColor.new("Royal purple").Color.b * 1.5, 0, 1)))
            };
        elseif v41.UserId == 2996287 then
            return {
                "DEV", 
                Color3.new(BrickColor.new("Bright yellow").Color.r, BrickColor.new("Bright yellow").Color.g, BrickColor.new("Bright yellow").Color.b)
            };
        elseif v41.UserId == 200646698 then
            return {
                "DEV", 
                Color3.new(math.clamp(BrickColor.new("Navy blue").Color.r * 1.5, 0, 1), math.clamp(BrickColor.new("Navy blue").Color.g * 1.5, 0, 1), (math.clamp(BrickColor.new("Navy blue").Color.b * 1.5, 0, 1)))
            };
        elseif v41.UserId == 8291118 then
            return {
                "DEV", 
                Color3.new(1, 0.505882, 0.152941)
            };
        elseif v41.UserId == 38173842 then
            return {
                "DEV", 
                Color3.new(math.clamp(BrickColor.new("Dusty Rose").Color.r * 1.5, 0, 1), math.clamp(BrickColor.new("Dusty Rose").Color.g * 1.5, 0, 1), (math.clamp(BrickColor.new("Dusty Rose").Color.b * 1.5, 0, 1)))
            };
        elseif v41:GetRankInGroup(2649054) == 20 then
            return {
                "HMOD", 
                Color3.new(math.clamp(BrickColor.new("Dark green").Color.r * 1.5, 0, 1), math.clamp(BrickColor.new("Dark green").Color.g * 1.5, 0, 1), (math.clamp(BrickColor.new("Dark green").Color.b * 1.5, 0, 1)))
            };
        elseif v41:GetRankInGroup(2649054) == 10 then
            return {
                "MOD", 
                Color3.new(math.clamp(BrickColor.new("Deep blue").Color.r * 2, 0, 1), math.clamp(BrickColor.new("Deep blue").Color.g * 2, 0, 1), (math.clamp(BrickColor.new("Deep blue").Color.b * 2, 0, 1)))
            };
        elseif v42 then
            return {
                "Builder", 
                Color3.new(BrickColor.new("Bright orange").Color.r, BrickColor.new("Bright orange").Color.g, BrickColor.new("Bright orange").Color.b)
            };
        else
            return {
                "VIP", 
                Color3.fromHex("EFB838")
            };
        end;
    end
};