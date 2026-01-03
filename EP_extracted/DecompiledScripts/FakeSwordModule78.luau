local l_Debris_0 = game:GetService("Debris");
local l_InsertService_0 = game:GetService("InsertService");
local l_Create_0 = require(game.ReplicatedStorage.LoadLibrary.RbxUtility).Create;
local _ = l_Create_0("BoolValue")({
    Value = false
});
local v4 = {
    Classic = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Fancy = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Wooden = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Breaker = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Claymore = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -2.3499999, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -2.3499999, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Katana = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Katana2 = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Katana3 = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Katana4 = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    EpicKatana = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    ElfBlade = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0.150000006, 0, -1.10000002, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0.150000006, 0, -1.10000002, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Crowbar = {
        Tool = require(script:WaitForChild("Crowbar")).Tool, 
        Sword = require(script:WaitForChild("Crowbar")).Sword, 
        Functions = require(script:WaitForChild("Crowbar")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0.349999994, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0.349999994, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    SpiderKnife = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0.0500000007, 0, -1.29999995, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0.0500000007, 0, -1.29999995, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Ruler = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Nefertiti = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0.0500000007, 0, -1.54999995, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0.0500000007, 0, -1.54999995, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Scimitar = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    WoodenMallet = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    HeroesAxe = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.70000005, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.70000005, 0, 1, 0, 1, -0, 0, 0, 0, -1)
        }
    }, 
    Cane = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0.3, 0, 2, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, 2.4, 0, 1, -0, -1, 0, 0, 0, 0, 1)
        }
    }, 
    ThorHammer = {
        Tool = require(script:WaitForChild("Sword")).Tool, 
        Sword = require(script:WaitForChild("Sword")).Sword, 
        Functions = require(script:WaitForChild("Sword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, 0, -1.2999999, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(0, 0, -1.2999999, 0, 1, -0, -1, 0, 0, 0, 0, 1)
        }
    }, 
    ["8BitSword"] = {
        Tool = require(script:WaitForChild("8BitSword")).Tool, 
        Sword = require(script:WaitForChild("8BitSword")).Sword, 
        Functions = require(script:WaitForChild("8BitSword")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(2, 0, -0.100000001, 0, 0, 1, 1, 0, 0, 0, 1, 0), 
            Out = CFrame.new(2, 0, -0.100000001, 0, 1, -0, -1, 0, 0, 0, 0, 1)
        }
    }, 
    Trident = {
        Tool = require(script:WaitForChild("Trident")).Tool, 
        Sword = require(script:WaitForChild("Trident")).Trident, 
        Functions = require(script:WaitForChild("Trident")).Functions, 
        Damage = {
            Base = 0, 
            Attack = 0
        }
    }, 
    BladeOfTheFederation = {
        Tool = require(script:WaitForChild("BladeFederation")).Tool, 
        Sword = require(script:WaitForChild("BladeFederation")).Trident, 
        Functions = require(script:WaitForChild("BladeFederation")).Functions, 
        Damage = {
            Base = 0, 
            Slash = 0, 
            Lunge = 0
        }, 
        Grips = {
            Up = CFrame.new(0, -2.20000005, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), 
            Out = CFrame.new(0, -2.20000005, 0, 1, 0, 0, 0, 0, -1, -0, 1, 0)
        }
    }
};
local v18 = {
    TagHumanoid = function(v5, v6) --[[ Line: 242 ]] --[[ Name: TagHumanoid ]]
        -- upvalues: l_Create_0 (copy), l_Debris_0 (copy)
        local v7 = l_Create_0("ObjectValue")({
            Name = "creator", 
            Value = v6
        });
        l_Debris_0:AddItem(v7, 2);
        v7.Parent = v5;
    end, 
    UntagHumanoid = function(v8) --[[ Line: 251 ]] --[[ Name: UntagHumanoid ]]
        for _, v10 in pairs(v8:GetChildren()) do
            if v10:IsA("ObjectValue") and v10.Name == "creator" then
                v10:Destroy();
            end;
        end;
    end, 
    CheckIfAlive = function(v11, v12) --[[ Line: 259 ]] --[[ Name: CheckIfAlive ]]
        if v11 and v11.Parent and v12 and v12.Parent and v12.Health > 0 then
            return true;
        else
            return false;
        end;
    end, 
    IsTeamMate = function(v13, v14) --[[ Line: 263 ]] --[[ Name: IsTeamMate ]]
        return v13 and v14 and not v13.Neutral and not v14.Neutral and v13.TeamColor == v14.TeamColor;
    end, 
    InsertAsset = function(v15) --[[ Line: 267 ]] --[[ Name: InsertAsset ]]
        -- upvalues: l_InsertService_0 (copy)
        local v16 = l_InsertService_0:LoadAsset(v15);
        local v17 = v16:GetChildren()[1]:Clone();
        if v16 and v16.Parent then
            v16:Destroy();
        end;
        return v17;
    end
};
SwordFunctions = {
    Damage = function(_, v20, v21) --[[ Line: 278 ]] --[[ Name: Damage ]]
        v21 = v21 or 0;
        local l_Humanoid_0 = v20:FindFirstChildOfClass("Humanoid");
        local l_HumanoidRootPart_0 = v20:FindFirstChild("HumanoidRootPart");
        if not l_Humanoid_0 or l_Humanoid_0.Health == 0 or not l_HumanoidRootPart_0 then
            return;
        else
            return;
        end;
    end, 
    GetSword = function(v24) --[[ Line: 287 ]] --[[ Name: GetSword ]]
        -- upvalues: v4 (copy), v18 (copy)
        local v25 = v4[v24] or v4.Classic;
        local l_Sword_0 = v25.Sword;
        if type(l_Sword_0) == "number" then
            return v18.InsertAsset(v25.Sword);
        elseif type(l_Sword_0) == "userdata" then
            return l_Sword_0:Clone();
        else
            return;
        end;
    end, 
    GetData = function(v27) --[[ Line: 298 ]] --[[ Name: GetData ]]
        -- upvalues: v4 (copy)
        return v4[v27] or v4.Classic;
    end, 
    CreateConfiguration = function(v28, v29) --[[ Line: 304 ]] --[[ Name: CreateConfiguration ]]
        -- upvalues: v18 (copy)
        local l_Handle_0 = v28:FindFirstChild("Handle");
        if not l_Handle_0 then
            return;
        else
            local l_Parent_0 = v28.Parent;
            local l_PlayerFromCharacter_0 = game.Players:GetPlayerFromCharacter(l_Parent_0);
            local l_Humanoid_1 = l_Parent_0:FindFirstChildOfClass("Humanoid");
            local l_Configuration_0 = Instance.new("Configuration");
            local l_IntValue_0 = Instance.new("IntValue");
            l_IntValue_0.Value = v29.Damage.Base;
            l_IntValue_0.Name = "Damage";
            l_IntValue_0.Parent = l_Configuration_0;
            if v29.Functions.LoadSounds then
                v29.Functions.LoadSounds(l_Handle_0);
            end;
            l_Configuration_0.Parent = v28;
            local v36 = false;
            l_Handle_0.Touched:Connect(function(v37) --[[ Line: 324 ]]
                -- upvalues: v18 (ref), l_Parent_0 (copy), l_Humanoid_1 (copy), v36 (ref), l_PlayerFromCharacter_0 (copy), l_IntValue_0 (copy)
                if not v37 or not v37.Parent or v18.CheckIfAlive(l_Parent_0, l_Humanoid_1) or v36 then
                    return;
                else
                    local l_Parent_1 = v37.Parent;
                    if l_Parent_1 then
                        v36 = true;
                        SwordFunctions.Damage(l_PlayerFromCharacter_0, l_Parent_1, l_IntValue_0.Value);
                        wait(0.05);
                        v36 = false;
                    end;
                    return;
                end;
            end);
            return l_Configuration_0;
        end;
    end
};
return {
    Swords = v4, 
    Functions = v18, 
    SwordFunctions = SwordFunctions
};