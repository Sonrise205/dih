return function(v0) --[[ Line: 8 ]]
    local v1 = {};
    local v2 = nil;
    v2 = function(v3) --[[ Line: 11 ]]
        -- upvalues: v1 (copy), v2 (ref)
        for _, v5 in next, v3:GetChildren() do
            table.insert(v1, v5);
            v2(v5);
        end;
    end;
    v2(v0);
    return v1;
end;