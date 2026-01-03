local _ = game:GetService("Debris");
local l_Sword_0 = script:WaitForChild("Contents"):WaitForChild("Sword");
return {
    Functions = {
        Slash = function(v2, _) --[[ Line: 8 ]] --[[ Name: Slash ]]
            -- upvalues: l_Sword_0 (copy)
            if not v2 then
                return;
            else
                local l_Character_0 = v2.Character;
                if not l_Character_0 then
                    return;
                else
                    local l_Humanoid_0 = l_Character_0:FindFirstChildOfClass("Humanoid");
                    if not l_Humanoid_0 then
                        return;
                    else
                        local _ = nil;
                        if l_Humanoid_0.RigType == Enum.HumanoidRigType.R15 then
                            l_Humanoid_0:LoadAnimation(l_Sword_0.Animations.R15.Slash):Play();
                            return;
                        else
                            if l_Humanoid_0.RigType == Enum.HumanoidRigType.R6 then
                                l_Humanoid_0:LoadAnimation(l_Sword_0.Animations.R6.Slash):Play();
                            end;
                            return;
                        end;
                    end;
                end;
            end;
        end, 
        LoadSounds = function(v7) --[[ Line: 26 ]] --[[ Name: LoadSounds ]]
            -- upvalues: l_Sword_0 (copy)
            local v8 = l_Sword_0.Unsheath:Clone();
            local v9 = l_Sword_0.Slash:Clone();
            local v10 = l_Sword_0.SecondSlash:Clone();
            v8.Parent = v7;
            v9.Parent = v7;
            v10.Parent = v7;
        end
    }, 
    Sword = l_Sword_0:Clone()
};