local v0 = {};
local v1 = {};
v1.__index = v1;
v1.OnActivated = function(_) --[[ Line: 6 ]] --[[ Name: OnActivated ]]

end;
v1.OnEquipped = function(_) --[[ Line: 10 ]] --[[ Name: OnEquipped ]]

end;
v1.OnUnequipped = function(_) --[[ Line: 14 ]] --[[ Name: OnUnequipped ]]

end;
v1.SetRangeDamage = function(v5, v6) --[[ Line: 19 ]] --[[ Name: SetRangeDamage ]]
    v5.RangeDamage = v6 or v5.RangeDamage;
end;
v1.SetMeleeDamage = function(v7, v8) --[[ Line: 23 ]] --[[ Name: SetMeleeDamage ]]
    v7.MeleeDamage = v8 or v7.MeleeDamage;
end;
v0.new = function(v9, _) --[[ Line: 28 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy)
    local v11 = setmetatable({}, v1);
    v11.RangeDamage = 10;
    v11.MeleeDamage = 10;
    v11.RemotesFolder = Instance.new("Folder");
    v11.RemotesFolder.Name = "Remotes";
    v11.RemoteEvent = Instance.new("RemoteEvent");
    v11.RemoteFunction = Instance.new("RemoteFunction");
    v11.RemoteFunction.Parent = v11.RemotesFolder;
    v11.RemoteEvent.Parent = v11.RemotesFolder;
    v11.RemotesFolder.Parent = v9;
    return v11;
end;
return v0;