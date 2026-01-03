return function() --[[ Line: 1 ]]
    local l_NPC_0 = script.Parent:WaitForChild("NPC");
    local l_Animator_0 = l_NPC_0:WaitForChild("Animator");
    anim = l_Animator_0:LoadAnimation(script:WaitForChild("Idle"));
    anim:Play();
    l_NPC_0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
    for _, v3 in next, script:GetChildren() do
        l_Animator_0:LoadAnimation(v3);
    end;
end;