local l_Players_0 = game:GetService("Players");
local l_CurrentCamera_0 = game.Workspace.CurrentCamera;
local l_CommonUtils_0 = script.Parent.Parent.Parent:WaitForChild("CommonUtils");
local v3 = require(l_CommonUtils_0:WaitForChild("FlagUtil")).getUserFlag("UserRaycastPerformanceImprovements");
local l_min_0 = math.min;
local l_tan_0 = math.tan;
local l_rad_0 = math.rad;
local l_new_0 = Ray.new;
local v8 = RaycastParams.new();
v8.IgnoreWater = true;
v8.FilterType = Enum.RaycastFilterType.Exclude;
local v9 = RaycastParams.new();
v9.IgnoreWater = true;
v9.FilterType = Enum.RaycastFilterType.Include;
local function _(v10) --[[ Line: 31 ]] --[[ Name: getTotalTransparency ]]
    return 1 - (1 - v10.Transparency) * (1 - v10.LocalTransparencyModifier);
end;
local function _(v12, v13) --[[ Line: 35 ]] --[[ Name: eraseFromEnd ]]
    for v14 = #v12, v13 + 1, -1 do
        v12[v14] = nil;
    end;
end;
local v16 = nil;
local v17 = nil;
local v18 = nil;
local function v22() --[[ Line: 42 ]] --[[ Name: updateProjection ]]
    -- upvalues: l_CurrentCamera_0 (copy), l_rad_0 (copy), v18 (ref), l_tan_0 (copy), v17 (ref)
    local v19 = l_rad_0(l_CurrentCamera_0.FieldOfView);
    local l_ViewportSize_0 = l_CurrentCamera_0.ViewportSize;
    local v21 = l_ViewportSize_0.X / l_ViewportSize_0.Y;
    v18 = l_tan_0(v19 / 2) * 2;
    v17 = v21 * v18;
end;
l_CurrentCamera_0:GetPropertyChangedSignal("FieldOfView"):Connect(v22);
l_CurrentCamera_0:GetPropertyChangedSignal("ViewportSize"):Connect(v22);
local v23 = l_rad_0(l_CurrentCamera_0.FieldOfView);
local l_ViewportSize_1 = l_CurrentCamera_0.ViewportSize;
local v25 = l_ViewportSize_1.X / l_ViewportSize_1.Y;
v18 = l_tan_0(v23 / 2) * 2;
v17 = v25 * v18;
v16 = l_CurrentCamera_0.NearPlaneZ;
l_CurrentCamera_0:GetPropertyChangedSignal("NearPlaneZ"):Connect(function() --[[ Line: 57 ]]
    -- upvalues: v16 (ref), l_CurrentCamera_0 (copy)
    v16 = l_CurrentCamera_0.NearPlaneZ;
end);
v22 = {};
v23 = {};
local l_v23_0 = v23 --[[ copy: 17 -> 27 ]];
l_ViewportSize_1 = function() --[[ Line: 65 ]] --[[ Name: refreshIgnoreList ]]
    -- upvalues: v22 (ref), l_v23_0 (copy)
    local v27 = 2;
    v22 = {};
    for _, v29 in pairs(l_v23_0) do
        v22[v27] = v29;
        v27 = v27 + 1;
    end;
end;
v25 = function(v30) --[[ Line: 74 ]] --[[ Name: playerAdded ]]
    -- upvalues: l_v23_0 (copy), v22 (ref)
    local function v35(v31) --[[ Line: 75 ]] --[[ Name: characterAdded ]]
        -- upvalues: l_v23_0 (ref), v30 (copy), v22 (ref)
        l_v23_0[v30] = v31;
        local v32 = 2;
        v22 = {};
        for _, v34 in pairs(l_v23_0) do
            v22[v32] = v34;
            v32 = v32 + 1;
        end;
    end;
    local function v39() --[[ Line: 79 ]] --[[ Name: characterRemoving ]]
        -- upvalues: l_v23_0 (ref), v30 (copy), v22 (ref)
        l_v23_0[v30] = nil;
        local v36 = 2;
        v22 = {};
        for _, v38 in pairs(l_v23_0) do
            v22[v36] = v38;
            v36 = v36 + 1;
        end;
    end;
    v30.CharacterAdded:Connect(v35);
    v30.CharacterRemoving:Connect(v39);
    if v30.Character then
        l_v23_0[v30] = v30.Character;
        local v40 = 2;
        v22 = {};
        for _, v42 in pairs(l_v23_0) do
            v22[v40] = v42;
            v40 = v40 + 1;
        end;
    end;
end;
local function v47(v43) --[[ Line: 91 ]] --[[ Name: playerRemoving ]]
    -- upvalues: l_v23_0 (copy), v22 (ref)
    l_v23_0[v43] = nil;
    local v44 = 2;
    v22 = {};
    for _, v46 in pairs(l_v23_0) do
        v22[v44] = v46;
        v44 = v44 + 1;
    end;
end;
l_Players_0.PlayerAdded:Connect(v25);
l_Players_0.PlayerRemoving:Connect(v47);
for _, v49 in ipairs(l_Players_0:GetPlayers()) do
    v25(v49);
end;
local v50 = 2;
v22 = {};
for _, v52 in pairs(v23) do
    v22[v50] = v52;
    v50 = v50 + 1;
end;
v50 = workspace:FindFirstChild("Ragdolls");
if v50 then
    local l_v23_1 = v23 --[[ copy: 17 -> 28 ]];
    local function v58(v54) --[[ Line: 108 ]] --[[ Name: ragdollAdded ]]
        -- upvalues: l_v23_1 (copy), v22 (ref)
        l_v23_1[v54] = v54;
        local v55 = 2;
        v22 = {};
        for _, v57 in pairs(l_v23_1) do
            v22[v55] = v57;
            v55 = v55 + 1;
        end;
    end;
    local function v63(v59) --[[ Line: 112 ]] --[[ Name: ragdollRemoving ]]
        -- upvalues: l_v23_1 (copy), v22 (ref)
        l_v23_1[v59] = nil;
        local v60 = 2;
        v22 = {};
        for _, v62 in pairs(l_v23_1) do
            v22[v60] = v62;
            v60 = v60 + 1;
        end;
    end;
    v50.ChildAdded:Connect(v58);
    v50.ChildRemoved:Connect(v63);
end;
v23 = nil;
l_ViewportSize_1 = nil;
l_CurrentCamera_0:GetPropertyChangedSignal("CameraSubject"):Connect(function() --[[ Line: 141 ]]
    -- upvalues: l_CurrentCamera_0 (copy), l_ViewportSize_1 (ref)
    local l_CameraSubject_0 = l_CurrentCamera_0.CameraSubject;
    if l_CameraSubject_0:IsA("Humanoid") then
        l_ViewportSize_1 = l_CameraSubject_0.RootPart;
        return;
    elseif l_CameraSubject_0:IsA("BasePart") then
        l_ViewportSize_1 = l_CameraSubject_0;
        return;
    else
        l_ViewportSize_1 = nil;
        return;
    end;
end);
v25 = function(v65) --[[ Line: 152 ]] --[[ Name: canOcclude ]]
    -- upvalues: v23 (ref)
    local v66 = true;
    if v65.Name ~= "occludethis" then
        v66 = false;
        if 1 - (1 - v65.Transparency) * (1 - v65.LocalTransparencyModifier) < 0.25 then
            v66 = v65.CanCollide and v23 ~= (v65:GetRootPart() or v65) and not v65:IsA("TrussPart");
        end;
    end;
    return v66;
end;
v47 = {
    Vector2.new(0.4, 0), 
    Vector2.new(-0.4, 0), 
    Vector2.new(0, -0.4), 
    Vector2.new(0, 0.4), 
    Vector2.new(0, 0.2)
};
v50 = function(v67, v68) --[[ Line: 181 ]] --[[ Name: getCollisionPoint ]]
    -- upvalues: v3 (copy), v8 (copy), v22 (ref), l_new_0 (copy)
    if v3 then
        v8.FilterDescendantsInstances = v22;
        repeat
            local v69 = workspace:Raycast(v67, v68, v8);
            if v69 then
                if v69.Instance.CanCollide then
                    return v69.Position, true;
                else
                    v8:AddToFilter(v69.Instance);
                end;
            end;
        until not v69;
    else
        local v70 = #v22;
        while true do
            local l_workspace_PartOnRayWithIgnoreList_0, v72 = workspace:FindPartOnRayWithIgnoreList(l_new_0(v67, v68), v22, false, true);
            if l_workspace_PartOnRayWithIgnoreList_0 then
                if l_workspace_PartOnRayWithIgnoreList_0.CanCollide then
                    local l_v22_0 = v22;
                    for v74 = #l_v22_0, v70 + 1, -1 do
                        l_v22_0[v74] = nil;
                    end;
                    return v72, true;
                else
                    v22[#v22 + 1] = l_workspace_PartOnRayWithIgnoreList_0;
                end;
            end;
            if not l_workspace_PartOnRayWithIgnoreList_0 then
                l_workspace_PartOnRayWithIgnoreList_0 = v22;
                for v75 = #l_workspace_PartOnRayWithIgnoreList_0, v70 + 1, -1 do
                    l_workspace_PartOnRayWithIgnoreList_0[v75] = nil;
                end;
                break;
            end;
        end;
    end;
    return v67 + v68, false;
end;
local function v102(v76, v77, v78, v79) --[[ Line: 219 ]] --[[ Name: queryPoint ]]
    -- upvalues: v22 (ref), v16 (ref), v3 (copy), v8 (copy), v23 (ref), v9 (copy), l_new_0 (copy)
    debug.profilebegin("queryPoint");
    local v80 = #v22;
    v78 = v78 + v16;
    local v81 = v76 + v77 * v78;
    local v82 = 1e999;
    local v83 = 1e999;
    local l_v76_0 = v76;
    local v85 = 0;
    if v3 then
        repeat
            v8.FilterDescendantsInstances = v22;
            local v86 = workspace:Raycast(l_v76_0, v81 - l_v76_0, v8);
            local v87 = nil;
            local v88 = nil;
            if v86 then
                v87 = v86.Instance;
                v88 = v86.Position;
                v85 = v85 + 1;
                local v89 = v85 >= 64;
                local l_v87_0 = v87;
                local v91 = true;
                if l_v87_0.Name ~= "occludethis" then
                    v91 = false;
                    if 1 - (1 - l_v87_0.Transparency) * (1 - l_v87_0.LocalTransparencyModifier) < 0.25 then
                        v91 = l_v87_0.CanCollide and v23 ~= (l_v87_0:GetRootPart() or l_v87_0) and not l_v87_0:IsA("TrussPart");
                    end;
                end;
                if v91 or v89 then
                    v9.FilterDescendantsInstances = {
                        v87
                    };
                    l_v87_0 = workspace:Raycast(v81, v88 - v81, v9);
                    local l_Magnitude_0 = (v88 - v76).Magnitude;
                    if l_v87_0 and not v89 then
                        if if v79 then workspace:Raycast(v79, v81 - v79, v9) or workspace:Raycast(v81, v79 - v81, v9) else nil then
                            v83 = l_Magnitude_0;
                        elseif v78 < v82 then
                            v82 = l_Magnitude_0;
                        end;
                    else
                        v83 = l_Magnitude_0;
                    end;
                end;
                v8:AddToFilter(v87);
                l_v76_0 = v88 - v77 * 0.001;
            end;
        until v83 < 1e999 or not v87;
    else
        repeat
            local l_workspace_PartOnRayWithIgnoreList_1, v94 = workspace:FindPartOnRayWithIgnoreList(l_new_0(l_v76_0, v81 - l_v76_0), v22, false, true);
            v85 = v85 + 1;
            if l_workspace_PartOnRayWithIgnoreList_1 then
                local v95 = v85 >= 64;
                local v96 = true;
                if l_workspace_PartOnRayWithIgnoreList_1.Name ~= "occludethis" then
                    v96 = false;
                    if 1 - (1 - l_workspace_PartOnRayWithIgnoreList_1.Transparency) * (1 - l_workspace_PartOnRayWithIgnoreList_1.LocalTransparencyModifier) < 0.25 then
                        v96 = l_workspace_PartOnRayWithIgnoreList_1.CanCollide and v23 ~= (l_workspace_PartOnRayWithIgnoreList_1:GetRootPart() or l_workspace_PartOnRayWithIgnoreList_1) and not l_workspace_PartOnRayWithIgnoreList_1:IsA("TrussPart");
                    end;
                end;
                if v96 or v95 then
                    v96 = {
                        l_workspace_PartOnRayWithIgnoreList_1
                    };
                    local l_workspace_PartOnRayWithWhitelist_0 = workspace:FindPartOnRayWithWhitelist(l_new_0(v81, v94 - v81), v96, true);
                    local l_Magnitude_1 = (v94 - v76).Magnitude;
                    if l_workspace_PartOnRayWithWhitelist_0 and not v95 then
                        local v99 = false;
                        if v79 then
                            v99 = workspace:FindPartOnRayWithWhitelist(l_new_0(v79, v81 - v79), v96, true) or workspace:FindPartOnRayWithWhitelist(l_new_0(v81, v79 - v81), v96, true);
                        end;
                        if v99 then
                            v83 = l_Magnitude_1;
                        elseif v78 < v82 then
                            v82 = l_Magnitude_1;
                        end;
                    else
                        v83 = l_Magnitude_1;
                    end;
                end;
                v22[#v22 + 1] = l_workspace_PartOnRayWithIgnoreList_1;
                l_v76_0 = v94 - v77 * 0.001;
            end;
        until v83 < 1e999 or not l_workspace_PartOnRayWithIgnoreList_1;
        local l_v22_1 = v22;
        for v101 = #l_v22_1, v80 + 1, -1 do
            l_v22_1[v101] = nil;
        end;
    end;
    debug.profileend();
    return v82 - v16, v83 - v16;
end;
local function v120(v103, v104) --[[ Line: 323 ]] --[[ Name: queryViewport ]]
    -- upvalues: l_CurrentCamera_0 (copy), v17 (ref), v18 (ref), v16 (ref), v102 (copy)
    debug.profilebegin("queryViewport");
    local l_p_0 = v103.p;
    local l_rightVector_0 = v103.rightVector;
    local l_upVector_0 = v103.upVector;
    local v108 = -v103.lookVector;
    local l_ViewportSize_2 = l_CurrentCamera_0.ViewportSize;
    local v110 = 1e999;
    local v111 = 1e999;
    for v112 = 0, 1 do
        local v113 = l_rightVector_0 * ((v112 - 0.5) * v17);
        for v114 = 0, 1 do
            local v115 = l_upVector_0 * ((v114 - 0.5) * v18);
            local v116 = l_p_0 + v16 * (v113 + v115);
            local l_Origin_0 = l_CurrentCamera_0:ViewportPointToRay(l_ViewportSize_2.x * v112, l_ViewportSize_2.y * v114).Origin;
            local v118, v119 = v102(v116, v108, v104, l_Origin_0);
            if v119 < v110 then
                v110 = v119;
            end;
            if v118 < v111 then
                v111 = v118;
            end;
        end;
    end;
    debug.profileend();
    return v111, v110;
end;
local function v135(v121, v122, v123) --[[ Line: 364 ]] --[[ Name: testPromotion ]]
    -- upvalues: v50 (copy), l_min_0 (copy), v102 (copy), v47 (copy)
    debug.profilebegin("testPromotion");
    local l_p_1 = v121.p;
    local l_rightVector_1 = v121.rightVector;
    local l_upVector_1 = v121.upVector;
    local v127 = -v121.lookVector;
    debug.profilebegin("extrapolate");
    local l_Magnitude_2 = (v50(l_p_1, v123.posVelocity * 1.25) - l_p_1).Magnitude;
    local l_magnitude_0 = v123.posVelocity.magnitude;
    for v130 = 0, l_min_0(1.25, v123.rotVelocity.magnitude + l_Magnitude_2 / l_magnitude_0), 0.0625 do
        local v131 = v123.extrapolate(v130);
        if v122 <= v102(v131.p, -v131.lookVector, v122) then
            return false;
        end;
    end;
    debug.profileend();
    debug.profilebegin("testOffsets");
    for _, v133 in ipairs(v47) do
        local v134 = v50(l_p_1, l_rightVector_1 * v133.x + l_upVector_1 * v133.y);
        if v102(v134, (l_p_1 + v127 * v122 - v134).Unit, v122) == 1e999 then
            return false;
        end;
    end;
    debug.profileend();
    debug.profileend();
    return true;
end;
return function(v136, v137, v138) --[[ Line: 413 ]] --[[ Name: Popper ]]
    -- upvalues: v23 (ref), l_ViewportSize_1 (ref), v120 (copy), v135 (copy)
    debug.profilebegin("popper");
    v23 = l_ViewportSize_1 and l_ViewportSize_1:GetRootPart() or l_ViewportSize_1;
    local l_v137_0 = v137;
    local v140, v141 = v120(v136, v137);
    if v141 < l_v137_0 then
        l_v137_0 = v141;
    end;
    if v140 < l_v137_0 and v135(v136, v137, v138) then
        l_v137_0 = v140;
    end;
    v23 = nil;
    debug.profileend();
    return l_v137_0;
end;