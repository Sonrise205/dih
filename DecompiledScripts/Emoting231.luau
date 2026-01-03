local l_LocalPlayer_0 = game.Players.LocalPlayer;
local l_Parent_0 = script.Parent;
local l_Humanoid_0 = l_Parent_0:WaitForChild("Humanoid");
local l_Animator_0 = l_Humanoid_0:WaitForChild("Animator");
local l_hidebackpack_0 = l_LocalPlayer_0:WaitForChild("hidebackpack");
local v5 = {
    10214319518, 
    14352343065, 
    11453082181, 
    10714076981, 
    14024642130, 
    10370351535, 
    10714342957, 
    10275008655, 
    10714383856, 
    10714336041, 
    10714395175, 
    12992262118, 
    10714345459, 
    10714389396, 
    11753474067, 
    10214406616, 
    15505459811, 
    15609995579, 
    97311229290836, 
    14123781004
};
local v6 = string.split(l_hidebackpack_0.Value, ",");
v6[8] = "0";
l_hidebackpack_0.Value = table.concat(v6, ",");
local function v16() --[[ Line: 34 ]] --[[ Name: CheckAnims ]]
    -- upvalues: l_Animator_0 (copy), v5 (copy), l_hidebackpack_0 (copy), l_Parent_0 (copy), l_Humanoid_0 (copy)
    local v7 = false;
    local l_l_Animator_0_PlayingAnimationTracks_0 = l_Animator_0:GetPlayingAnimationTracks();
    for _, v10 in pairs(l_l_Animator_0_PlayingAnimationTracks_0) do
        local l_Animation_0 = v10.Animation;
        for _, v13 in pairs(v5) do
            if string.match(l_Animation_0.AnimationId, (tostring(v13))) then
                v7 = true;
                break;
            end;
        end;
    end;
    if v7 then
        backpackhidden = true;
        local v14 = string.split(l_hidebackpack_0.Value, ",");
        v14[8] = "1";
        l_hidebackpack_0.Value = table.concat(v14, ",");
        if l_Parent_0:FindFirstChildOfClass("Tool") and workspace.WorkspaceVals.catalog:FindFirstChild(l_Parent_0:FindFirstChildOfClass("Tool").Name) then
            l_Humanoid_0:UnequipTools();
            return;
        end;
    else
        backpackhidden = false;
        local v15 = string.split(l_hidebackpack_0.Value, ",");
        v15[8] = "0";
        l_hidebackpack_0.Value = table.concat(v15, ",");
    end;
end;
l_Animator_0.AnimationPlayed:Connect(function(v17) --[[ Line: 62 ]]
    -- upvalues: v5 (copy), v16 (copy)
    local l_Animation_1 = v17.Animation;
    local v19 = false;
    for _, v21 in pairs(v5) do
        if string.match(l_Animation_1.AnimationId, (tostring(v21))) then
            v19 = true;
            break;
        end;
    end;
    if v19 then
        v16();
        while backpackhidden do
            wait();
            v16();
        end;
    elseif backpackhidden then
        v16();
    end;
end);