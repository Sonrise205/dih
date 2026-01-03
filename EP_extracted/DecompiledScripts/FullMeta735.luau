local v0 = nil;
v0 = function(v1, v2) --[[ Line: 3 ]]
    -- upvalues: v0 (ref)
    setmetatable(v1, v2);
    for _, v4 in next, v1 do
        if type(v4) == "table" then
            v0(v4, v2);
        end;
    end;
    return v1;
end;
return v0;