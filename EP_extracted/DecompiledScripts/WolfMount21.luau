local l_Wolf_0 = script:WaitForChild("Wolf");
return {
    GetData = function(v1) --[[ Line: 6 ]] --[[ Name: GetData ]]
        -- upvalues: l_Wolf_0 (copy)
        local _ = v1.Tool;
        local _ = v1.Player;
        return {
            CraftMount = function() --[[ Line: 9 ]] --[[ Name: CraftMount ]]
                -- upvalues: l_Wolf_0 (ref)
                return (l_Wolf_0:Clone());
            end
        };
    end
};