local l_new_0 = Instance.new;
local v1 = l_new_0("BindableEvent");
local l_connect_0 = v1.Event.connect;
local l_Fire_0 = v1.Fire;
local l_Destroy_0 = v1.Destroy;
return function(v5, ...) --[[ Line: 14 ]]
    -- upvalues: l_new_0 (copy), l_connect_0 (copy), l_Fire_0 (copy), l_Destroy_0 (copy)
    local v6 = l_new_0("BindableEvent");
    l_connect_0(v6.Event, v5);
    l_Fire_0(v6, ...);
    l_Destroy_0(v6);
end;