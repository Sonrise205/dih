local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.LoadLibrary.RbxUtility).Create;
local l_Trident_0 = script:WaitForChild("Contents"):WaitForChild("Trident");
return {
    Functions = {
        Attack = function(v3, _) --[[ Line: 12 ]] --[[ Name: Attack ]]
            -- upvalues: l_Trident_0 (copy)
            if not v3 then
                return;
            else
                local l_Character_0 = v3.Character;
                if not l_Character_0 then
                    return;
                else
                    local l_Humanoid_0 = l_Character_0:FindFirstChildOfClass("Humanoid");
                    if not l_Humanoid_0 then
                        return;
                    else
                        local v7 = nil;
                        if l_Humanoid_0.RigType == Enum.HumanoidRigType.R15 then
                            v7 = l_Humanoid_0:LoadAnimation(l_Trident_0.Animations.R15.Attack);
                        elseif l_Humanoid_0.RigType == Enum.HumanoidRigType.R6 then
                            v7 = l_Humanoid_0:LoadAnimation(l_Trident_0.Animations.R6.Attack);
                        end;
                        if v7 then
                            v7:Play();
                        end;
                        return;
                    end;
                end;
            end;
        end
    }, 
    Trident = l_Trident_0:Clone()
};