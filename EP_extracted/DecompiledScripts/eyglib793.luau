local v17 = {
    CFrameModel = function(v0, v1, v2) --[[ Line: 8 ]] --[[ Name: CFrameModel ]]
        local v3 = require(script.Parent).GetDescendants(v0);
        local v4 = v2 or v1.CFrame;
        local v5 = {};
        for _, v7 in next, v3 do
            if v7:IsA("BasePart") then
                v5[v7] = v4.CFrame:toObjectSpace(v7.CFrame);
            end;
        end;
        v4.CFrame = v1;
        for v8, v9 in next, v5 do
            v8.CFrame = v1:toWorldSpace(v9);
        end;
    end, 
    Create = function(v10, v11) --[[ Line: 29 ]] --[[ Name: Create ]]
        return function(v12) --[[ Line: 30 ]]
            -- upvalues: v10 (copy), v11 (copy)
            local v13 = Instance.new(v10);
            local l_v11_0 = v11;
            for v15, v16 in next, v12 do
                if type(v15) == "string" then
                    if v15 == "Parent" then
                        l_v11_0 = v16;
                    else
                        v13[v15] = v16;
                    end;
                elseif type(v15) == "number" then
                    v16.Parent = v13;
                end;
            end;
            v13.Parent = l_v11_0;
            return v13;
        end;
    end
};
for _, v19 in next, script:GetChildren() do
    if v19:IsA("ModuleScript") then
        v17[v19.Name] = require(v19);
    end;
end;
setmetatable(v17, {
    __index = function(_, v21) --[[ Line: 62 ]] --[[ Name: __index ]]
        -- upvalues: v17 (copy)
        if v21 == "Script" then
            local v22 = script:Clone();
            v22.Name = "GLib";
            return v22;
        else
            if type(v21) == "string" then
                local l_script_FirstChild_0 = script:FindFirstChild(v21);
                if l_script_FirstChild_0 then
                    v17[l_script_FirstChild_0.Name] = require(l_script_FirstChild_0);
                end;
            end;
            return (rawget(v17, v21));
        end;
    end, 
    __call = function(v24) --[[ Line: 78 ]] --[[ Name: __call ]]
        return v24.Script;
    end
});
return v17;