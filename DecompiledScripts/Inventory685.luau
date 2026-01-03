http = game:GetService("HttpService");
cache = cache or {};
cache2 = cache2 or {};
gearsequippedcache = gearsequippedcache or {};
badgecache = badgecache or {};
setmetatable(cache, {
    __mode = "k"
});
setmetatable(cache2, {
    __mode = "k"
});
setmetatable(gearsequippedcache, {
    __mode = "k"
});
setmetatable(badgecache, {
    __mode = "k"
});
local v32 = {
    get = function(v0, v1) --[[ Line: 15 ]] --[[ Name: get ]]
        cache2[v0] = cache2[v0] or {};
        local v2 = cache2[v0][3];
        if not v2 then
            v2 = v0:FindFirstChild("Misc") and v0.Misc:FindFirstChild("inventory2");
            cache2[v0][3] = v2;
        end;
        if v2 then
            if cache2[v0][1] == v2.Value then
                if cache2[v0][2][v1] then
                    return cache2[v0][2][v1] >= 1;
                else
                    return false;
                end;
            else
                local v3 = http:JSONDecode(v2.Value);
                cache2[v0][1] = v2.Value;
                cache2[v0][2] = v3;
                if v3[v1] then
                    return v3[v1] >= 1;
                else
                    return false;
                end;
            end;
        else
            return false;
        end;
    end, 
    getawarded = function(v4, v5) --[[ Line: 44 ]] --[[ Name: getawarded ]]
        cache[v4] = cache[v4] or {};
        local v6 = cache[v4][3];
        if not v6 then
            v6 = v4:FindFirstChild("Misc") and v4.Misc:FindFirstChild("inventory");
            cache[v4][3] = v6;
        end;
        if v6 then
            if cache[v4][1] == v6.Value then
                if cache[v4][2][v5] and (cache[v4][2][v5] == true or cache[v4][2][v5] == "owned" or cache[v4][2][v5] == "equipped") then
                    return true;
                else
                    return false;
                end;
            else
                local v7 = http:JSONDecode(v6.Value);
                cache[v4][1] = v6.Value;
                cache[v4][2] = v7;
                if cache[v4][2][v5] and (cache[v4][2][v5] == true or cache[v4][2][v5] == "owned" or cache[v4][2][v5] == "equipped") then
                    return true;
                else
                    return false;
                end;
            end;
        else
            return false;
        end;
    end, 
    getamount = function(v8, v9) --[[ Line: 73 ]] --[[ Name: getamount ]]
        cache2[v8] = cache2[v8] or {};
        local v10 = cache2[v8][3];
        if not v10 then
            v10 = v8:FindFirstChild("Misc") and v8.Misc:FindFirstChild("inventory2");
            cache2[v8][3] = v10;
        end;
        if v10 then
            if cache2[v8][1] == v10.Value then
                if cache2[v8][2][v9] then
                    return cache2[v8][2][v9];
                else
                    return 0;
                end;
            else
                local v11 = http:JSONDecode(v10.Value);
                cache2[v8][1] = v10.Value;
                cache2[v8][2] = v11;
                if v11[v9] then
                    return v11[v9];
                else
                    return 0;
                end;
            end;
        else
            return 0;
        end;
    end, 
    setamount = function(v12, v13, v14) --[[ Line: 102 ]] --[[ Name: setamount ]]
        cache2[v12] = cache2[v12] or {};
        local v15 = cache2[v12][3];
        if not v15 then
            v15 = v12:FindFirstChild("Misc") and v12.Misc:FindFirstChild("inventory2");
            cache2[v12][3] = v15;
        end;
        if v15 then
            if cache2[v12][1] == v15.Value then
                cache2[v12][2][v13] = v14;
                cache2[v12][1] = http:JSONEncode(cache2[v12][2]);
                v15.Value = cache2[v12][1];
                return;
            else
                local v16 = http:JSONDecode(v15.Value);
                v16[v13] = v14;
                cache2[v12][2] = v16;
                cache2[v12][1] = http:JSONEncode(v16);
                v15.Value = cache2[v12][1];
            end;
        end;
    end, 
    getgearequipped = function(v17, v18) --[[ Line: 124 ]] --[[ Name: getgearequipped ]]
        gearsequippedcache[v17] = gearsequippedcache[v17] or {};
        local v19 = gearsequippedcache[v17][3];
        if not v19 then
            v19 = v17:FindFirstChild("Misc") and v17.Misc:FindFirstChild("gearsequipped");
            gearsequippedcache[v17][3] = v19;
        end;
        if v19 then
            if gearsequippedcache[v17][1] == v19.Value then
                if gearsequippedcache[v17][2][v18] then
                    return gearsequippedcache[v17][2][v18];
                else
                    return false;
                end;
            else
                local v20 = http:JSONDecode(v19.Value);
                gearsequippedcache[v17][1] = v19.Value;
                gearsequippedcache[v17][2] = v20;
                if gearsequippedcache[v17][2][v18] then
                    return gearsequippedcache[v17][2][v18];
                else
                    return false;
                end;
            end;
        else
            return false;
        end;
    end, 
    setgearequipped = function(v21, v22, v23) --[[ Line: 153 ]] --[[ Name: setgearequipped ]]
        gearsequippedcache[v21] = gearsequippedcache[v21] or {};
        local v24 = gearsequippedcache[v21][3];
        if not v24 then
            v24 = v21:FindFirstChild("Misc") and v21.Misc:FindFirstChild("gearsequipped");
            gearsequippedcache[v21][3] = v24;
        end;
        if v24 then
            if gearsequippedcache[v21][1] == v24.Value then
                if gearsequippedcache[v21][2][v22] ~= v23 then
                    gearsequippedcache[v21][2][v22] = v23;
                    gearsequippedcache[v21][1] = http:JSONEncode(gearsequippedcache[v21][2]);
                    v24.Value = gearsequippedcache[v21][1];
                    return;
                end;
            else
                local v25 = http:JSONDecode(v24.Value);
                if v25[v22] ~= v23 then
                    v25[v22] = v23;
                    gearsequippedcache[v21][2] = v25;
                    gearsequippedcache[v21][1] = http:JSONEncode(v25);
                    v24.Value = gearsequippedcache[v21][1];
                end;
            end;
        end;
    end, 
    add = function(v26, v27, v28) --[[ Line: 179 ]] --[[ Name: add ]]
        cache2[v26] = cache2[v26] or {};
        local v29 = cache2[v26][3];
        if not v29 then
            v29 = v26:FindFirstChild("Misc") and v26.Misc:FindFirstChild("inventory2");
            cache2[v26][3] = v29;
        end;
        if v29 then
            if cache2[v26][1] == v29.Value then
                if cache2[v26][2][v27] then
                    local v30 = cache2[v26][2];
                    v30[v27] = v30[v27] + v28;
                else
                    cache2[v26][2][v27] = v28;
                end;
                cache2[v26][1] = http:JSONEncode(cache2[v26][2]);
                v29.Value = cache2[v26][1];
                return;
            else
                local v31 = http:JSONDecode(v29.Value);
                if v31[v27] then
                    v31[v27] = v31[v27] + v28;
                else
                    v31[v27] = v28;
                end;
                cache2[v26][2] = v31;
                cache2[v26][1] = http:JSONEncode(v31);
                v29.Value = cache2[v26][1];
            end;
        end;
    end
};
v32.set = function(v33, v34, _) --[[ Line: 209 ]] --[[ Name: set ]]
    -- upvalues: v32 (copy)
    local v36 = v32.getawarded(v33, v34);
    if v36 == nil or v36 == false then
        v32.add(v33, v34, 1);
    end;
    cache[v33] = cache[v33] or {};
    local v37 = cache[v33][3];
    if not v37 then
        v37 = v33:FindFirstChild("Misc") and v33.Misc:FindFirstChild("inventory");
        cache[v33][3] = v37;
    end;
    if v37 then
        if cache[v33][1] == v37.Value then
            if cache[v33][2][v34] ~= true then
                cache[v33][2][v34] = true;
                cache[v33][1] = http:JSONEncode(cache[v33][2]);
                v37.Value = cache[v33][1];
                return;
            end;
        else
            local v38 = http:JSONDecode(v37.Value);
            if v38[v34] ~= true then
                v38[v34] = true;
                cache[v33][2] = v38;
                cache[v33][1] = http:JSONEncode(v38);
                v37.Value = cache[v33][1];
            end;
        end;
    end;
end;
v32.setawarded = function(v39, v40, _) --[[ Line: 240 ]] --[[ Name: setawarded ]]
    cache[v39] = cache[v39] or {};
    local v42 = cache[v39][3];
    if not v42 then
        v42 = v39:FindFirstChild("Misc") and v39.Misc:FindFirstChild("inventory");
        cache[v39][3] = v42;
    end;
    if v42 then
        if cache[v39][1] == v42.Value then
            if cache[v39][2][v40] ~= true then
                cache[v39][2][v40] = true;
                cache[v39][1] = http:JSONEncode(cache[v39][2]);
                v42.Value = cache[v39][1];
                return;
            end;
        else
            local v43 = http:JSONDecode(v42.Value);
            if v43[v40] ~= true then
                v43[v40] = true;
                cache[v39][2] = v43;
                cache[v39][1] = http:JSONEncode(v43);
                v42.Value = cache[v39][1];
            end;
        end;
    end;
end;
v32.getbadge = function(v44, v45) --[[ Line: 266 ]] --[[ Name: getbadge ]]
    badgecache[v44] = badgecache[v44] or {};
    local v46 = badgecache[v44][3];
    if not v46 then
        v46 = v44:FindFirstChild("Misc") and v44.Misc:FindFirstChild("badgeinventory");
        badgecache[v44][3] = v46;
    end;
    if v46 then
        if badgecache[v44][1] == v46.Value then
            if badgecache[v44][2][v45] == true then
                return true;
            else
                return false;
            end;
        else
            local v47 = http:JSONDecode(v46.Value);
            badgecache[v44][1] = v46.Value;
            badgecache[v44][2] = v47;
            if v47[v45] == true then
                return true;
            else
                return false;
            end;
        end;
    else
        return false;
    end;
end;
v32.setbadge = function(v48, v49, v50, v51) --[[ Line: 295 ]] --[[ Name: setbadge ]]
    badgecache[v48] = badgecache[v48] or {};
    local v52 = badgecache[v48][3];
    if not v52 then
        v52 = v48:FindFirstChild("Misc") and v48.Misc:FindFirstChild("badgeinventory");
        badgecache[v48][3] = v52;
    end;
    if v52 then
        if badgecache[v48][1] == v52.Value then
            if badgecache[v48][2][v49] ~= true or v51 then
                badgecache[v48][2][v49] = true;
                badgecache[v48][1] = http:JSONEncode(badgecache[v48][2]);
                v52.Value = badgecache[v48][1];
                v48.badges[v49].Value = true;
                if not v50 then
                    coroutine.wrap(function() --[[ Line: 310 ]]
                        -- upvalues: v48 (copy), v49 (copy)
                        wait();
                        game:GetService("BadgeService"):AwardBadge(v48.UserId, workspace.WorkspaceVals.badges[v49].bid.Value);
                    end)();
                    return;
                end;
            end;
        else
            local v53 = http:JSONDecode(v52.Value);
            if v53[v49] ~= true or v51 then
                v53[v49] = true;
                badgecache[v48][2] = v53;
                badgecache[v48][1] = http:JSONEncode(v53);
                v52.Value = badgecache[v48][1];
                v48.badges[v49].Value = true;
                if not v50 then
                    coroutine.wrap(function() --[[ Line: 325 ]]
                        -- upvalues: v48 (copy), v49 (copy)
                        wait();
                        game:GetService("BadgeService"):AwardBadge(v48.UserId, workspace.WorkspaceVals.badges[v49].bid.Value);
                    end)();
                    return;
                end;
            end;
        end;
    else
        if v48:FindFirstChild("badges") and v48.badges:FindFirstChild(v49) then
            v48.badges[v49].Value = true;
        end;
        if not v50 then
            coroutine.wrap(function() --[[ Line: 337 ]]
                -- upvalues: v48 (copy), v49 (copy)
                wait();
                game:GetService("BadgeService"):AwardBadge(v48.UserId, workspace.WorkspaceVals.badges[v49].bid.Value);
            end)();
        end;
    end;
end;
return v32;