players = game:GetService("Players");
repstorage = game:GetService("ReplicatedStorage");
storage = game:GetService("ServerStorage");
ts = game:GetService("TweenService");
debris = game:GetService("Debris");
rs = game:GetService("RunService");
v2n = Vector2.new;
v3n = Vector3.new;
cfn = CFrame.new;
cfa = CFrame.Angles;
min = math.min;
max = math.max;
rad = math.rad;
random = math.random;
ceil = math.ceil;
floor = math.floor;
clamp = math.clamp;
deg = math.deg;
atan2 = math.atan2;
acos = math.acos;
module = {};
module.AbsoluteMaxRank = 10000;
module.MaxRank = 10000;
floor = math.floor;
module.leveltoxp = function(v0) --[[ Line: 29 ]] --[[ Name: leveltoxp ]]
    local v1 = 0;
    for v2 = 1, v0 do
        v1 = v1 + (15 + (v2 - 1) * 5);
    end;
    return floor(v1 * 10);
end;
module.CrystalCost = 20;
module.TokenFormations = {
    [1] = {}
};
module.Die3SidedAngles = {
    CFrame.Angles(0, 0, 3.141592653589793), 
    CFrame.Angles(3.141592653589793, 0, 0), 
    CFrame.Angles(1.5707963267948966, 3.141592653589793, 0)
};
module.Die6SidedAngles = {
    CFrame.Angles(0, 4.71238898038469, 0), 
    CFrame.Angles(0, 1.5707963267948966, 0), 
    CFrame.Angles(4.71238898038469, 0, 0), 
    CFrame.Angles(1.5707963267948966, 3.141592653589793, 0), 
    CFrame.Angles(3.141592653589793, 0, 3.141592653589793), 
    CFrame.Angles(0, 0, 0)
};
module.Dice12SidedAngles = {
    CFrame.Angles(-1.5707963267948966, -0.03490658503988659, 0), 
    CFrame.Angles(-5.82939970166106, -3.1764992386296798, 0), 
    CFrame.Angles(-2.705260340591211, -3.1764992386296798, 0), 
    CFrame.Angles(-5.82939970166106, -8.203047484373348, 0), 
    CFrame.Angles(-2.705260340591211, -8.203047484373348, 0), 
    CFrame.Angles(-5.82939970166106, -6.946410422937432, 0), 
    CFrame.Angles(-2.705260340591211, -6.946410422937432, 0), 
    CFrame.Angles(-5.82939970166106, -5.689773361501515, 0), 
    CFrame.Angles(-2.705260340591211, -5.689773361501515, 0), 
    CFrame.Angles(-5.82939970166106, -4.4331363000655974, 0), 
    CFrame.Angles(-2.705260340591211, -4.4331363000655974, 0), 
    CFrame.Angles(-4.71238898038469, -0.03490658503988659, 0)
};
module.DiceAngles = {
    ["10"] = {
        {
            1, 
            0
        }, 
        {
            5, 
            1
        }, 
        {
            3, 
            0
        }, 
        {
            3, 
            1
        }, 
        {
            5, 
            0
        }, 
        {
            1, 
            1
        }, 
        {
            7, 
            0
        }, 
        {
            9, 
            1
        }, 
        {
            9, 
            0
        }, 
        {
            7, 
            1
        }
    }, 
    ["12"] = {
        {
            1, 
            0
        }, 
        {
            5, 
            1
        }, 
        {
            3, 
            0
        }, 
        {
            3, 
            1
        }, 
        {
            5, 
            0
        }, 
        {
            1, 
            1
        }, 
        {
            7, 
            0
        }, 
        {
            9, 
            1
        }, 
        {
            9, 
            0
        }, 
        {
            7, 
            1
        }
    }, 
    ["15"] = {
        {
            1, 
            0
        }, 
        {
            5, 
            1
        }, 
        {
            3, 
            0
        }, 
        {
            3, 
            1
        }, 
        {
            5, 
            0
        }, 
        {
            1, 
            1
        }, 
        {
            7, 
            0
        }, 
        {
            9, 
            1
        }, 
        {
            9, 
            0
        }, 
        {
            7, 
            1
        }
    }, 
    ["20"] = {
        {
            1, 
            0
        }, 
        {
            5, 
            1
        }, 
        {
            3, 
            0
        }, 
        {
            3, 
            1
        }, 
        {
            5, 
            0
        }, 
        {
            1, 
            1
        }, 
        {
            7, 
            0
        }, 
        {
            9, 
            1
        }, 
        {
            9, 
            0
        }, 
        {
            7, 
            1
        }
    }
};
module.DiceRolls = {
    ["10"] = function() --[[ Line: 127 ]]
        return 1, 10;
    end, 
    ["12"] = function() --[[ Line: 130 ]]
        return 3, 12;
    end, 
    ["15"] = function() --[[ Line: 133 ]]
        return 6, 15;
    end, 
    ["20"] = function() --[[ Line: 136 ]]
        return 11, 20;
    end, 
    ["6"] = function() --[[ Line: 139 ]]
        return 1, 6;
    end, 
    ["3"] = function() --[[ Line: 142 ]]
        return 1, 6;
    end
};
module.ExtraDice = {
    "Die10", 
    "Die12", 
    "Die15", 
    "Die20", 
    "Die6"
};
module.DieImages = {
    "12663505994", 
    "12333164480", 
    "12333164107", 
    "12333165624", 
    ""
};
module.GetShopList = function(_) --[[ Line: 163 ]] --[[ Name: GetShopList ]]
    return {
        "Coins", 
        "Coins", 
        "Coins", 
        "DoubleRoll", 
        "DoubleRoll", 
        "Thief", 
        "Thief", 
        "TrapBear", 
        "TrapBear", 
        "TrapBear", 
        "TrapBomb", 
        "TrapBomb", 
        "TrapShield", 
        "TrapShield", 
        "TrapShield", 
        "TrapShield", 
        "TrapShield", 
        "TrapShield", 
        "Teleporter", 
        "BronzeDie", 
        "BronzeDie", 
        "BronzeDie", 
        "BronzeDie", 
        "SilverDie", 
        "SilverDie", 
        "SilverDie"
    };
end;
module.Items = {
    Coins = {
        Title = "Token Magnet", 
        Thumbnail = "7259723903", 
        Colour = Color3.fromRGB(255, 125, 0), 
        Description = "Gain 3 tokens from every Green space you pass", 
        Cost = 15, 
        Stock = 1, 
        StockMax = 6
    }, 
    DoubleRoll = {
        Title = "Gold Die", 
        Thumbnail = "12333165624", 
        Colour = Color3.fromRGB(255, 204, 0), 
        Description = "Converts your regular die into a Gold die", 
        Statistics = "Roll: 11 - 20", 
        Cost = 15, 
        Stock = 1, 
        StockMax = 4
    }, 
    Thief = {
        Title = "Thief Mask", 
        Thumbnail = "7259725040", 
        Colour = Color3.fromRGB(255, 0, 0), 
        Description = "Steal 10 tokens from players as you pass them", 
        Cost = 10, 
        Stock = 1, 
        StockMax = 4
    }, 
    BronzeDie = {
        Title = "Bronze Die", 
        Thumbnail = "12333164480", 
        Colour = Color3.fromRGB(170, 118, 67), 
        Description = "Converts your regular die into a Bronze die", 
        Statistics = "Roll: 3 - 12", 
        Cost = 5, 
        Stock = 1, 
        StockMax = 8
    }, 
    SilverDie = {
        Title = "Silver Die", 
        Thumbnail = "12333164107", 
        Colour = Color3.fromRGB(204, 204, 204), 
        Description = "Converts your regular die into a Silver die", 
        Statistics = "Roll: 6 - 15", 
        Cost = 10, 
        Stock = 1, 
        StockMax = 6
    }, 
    Teleporter = {
        Title = "Spatial Teleporter", 
        Thumbnail = "7576672240", 
        Colour = Color3.fromRGB(125, 0, 255), 
        Description = "Teleport yourself to any space on the map", 
        Cost = 40, 
        Stock = 1, 
        StockMax = 0
    }, 
    TrapBomb = {
        Title = "Dynamite Trap", 
        Thumbnail = "12333164342", 
        Colour = Color3.fromRGB(0, 125, 255), 
        Description = "Drop a stick of dynamite behind you", 
        Cost = 5, 
        Stock = 1, 
        StockMax = 6
    }, 
    TrapBear = {
        Title = "Bear Trap", 
        Thumbnail = "12333164647", 
        Colour = Color3.fromRGB(0, 255, 255), 
        Description = "Drop a bear trap behind you", 
        Cost = 5, 
        Stock = 1, 
        StockMax = 4
    }, 
    TrapShield = {
        Title = "Trap Shield", 
        Thumbnail = "339243918", 
        Colour = Color3.fromRGB(0, 255, 0), 
        Description = "Protects you from negative effects for 1 round", 
        Cost = 10, 
        Stock = 1, 
        StockMax = 6
    }, 
    NinjaSwap = {
        Title = "Swap Potion", 
        Thumbnail = "7576672274", 
        Colour = Color3.fromRGB(75, 102, 153), 
        Description = "Swap places with a player of your choosing"
    }, 
    ShopTicket = {
        Title = "Shop Ticket", 
        Thumbnail = "12397842645", 
        Colour = Color3.fromRGB(255, 255, 255), 
        Description = "Teleports you to the shop before you roll"
    }, 
    TokenBag = {
        Title = "Token Bag", 
        Thumbnail = "16659163", 
        Colour = Color3.fromRGB(0, 170, 127), 
        Description = "How'd you get this?!"
    }
};
module.SteelEvents = {
    Good = {
        {
            ID = "GiveTokens1", 
            Description = "Receive 10 Tokens", 
            Dialogue = "A gift just for you", 
            Singular = true, 
            ServerFunction = function(v4) --[[ Line: 321 ]] --[[ Name: ServerFunction ]]
                pcall(function() --[[ Line: 322 ]]
                    -- upvalues: v4 (copy)
                    local l_tokens_0 = v4.plr.partystuff.tokens;
                    l_tokens_0.Value = l_tokens_0.Value + 10;
                    v4.plr.partystuff.stats.coinsAmassed.Value = math.max(v4.plr.partystuff.stats.coinsAmassed.Value, v4.plr.partystuff.tokens.Value);
                end);
                return 10, 3;
            end, 
            ClientFunction = function(v6) --[[ Line: 328 ]] --[[ Name: ClientFunction ]]
                v6.AddTokens(v6.result, v6.dolls[v6.plr].PrimaryPart.Position);
            end, 
            Weight = 10
        }, 
        {
            ID = "GiveTokens2", 
            Description = "Receive 20 Tokens", 
            Dialogue = "A gift just for you", 
            Singular = true, 
            ServerFunction = function(v7) --[[ Line: 338 ]] --[[ Name: ServerFunction ]]
                pcall(function() --[[ Line: 339 ]]
                    -- upvalues: v7 (copy)
                    local l_tokens_1 = v7.plr.partystuff.tokens;
                    l_tokens_1.Value = l_tokens_1.Value + 20;
                    v7.plr.partystuff.stats.coinsAmassed.Value = math.max(v7.plr.partystuff.stats.coinsAmassed.Value, v7.plr.partystuff.tokens.Value);
                end);
                return 20, 3;
            end, 
            ClientFunction = function(v9) --[[ Line: 345 ]] --[[ Name: ClientFunction ]]
                v9.AddTokens(v9.result, v9.dolls[v9.plr].PrimaryPart.Position);
            end, 
            Weight = 7
        }, 
        {
            ID = "TokenBags", 
            Description = "Place Token Bags on the board", 
            Dialogue = "Tokens up for grabs, if you can get there first", 
            ServerFunction = function(v10) --[[ Line: 354 ]] --[[ Name: ServerFunction ]]
                local l_Children_0 = workspace.PartyMap.Spaces:GetChildren();
                local v12 = {};
                for _, v14 in next, l_Children_0 do
                    for _, v16 in next, v14:GetChildren() do
                        if v16:IsA("MeshPart") and not v10.IsGemSpace(v16) and not v10.playerOnSpace(v16) and not v16:FindFirstChild("trap") then
                            v12[#v12 + 1] = {
                                v16, 
                                v14
                            };
                        end;
                    end;
                end;
                local v17 = {};
                for _ = 1, #l_Children_0 - 2 do
                    if #v12 ~= 0 then
                        local v19 = v12[math.random(1, #v12)];
                        local l_StringValue_0 = Instance.new("StringValue");
                        l_StringValue_0.Name = "trap";
                        l_StringValue_0.Value = "TokenBag";
                        l_StringValue_0.Parent = v19[1];
                        v17[#v17 + 1] = v19[1];
                        for _ = 1, #v19[2]:GetChildren() do
                            for v22, v23 in next, v12 do
                                if v23[2] == v19[2] then
                                    table.remove(v12, v22);
                                    break;
                                end;
                            end;
                        end;
                    else
                        break;
                    end;
                end;
                return v17, #v17 * 0.6;
            end, 
            ClientFunction = function(v24) --[[ Line: 387 ]] --[[ Name: ClientFunction ]]
                local l_CurrentCamera_0 = workspace.CurrentCamera;
                local _ = l_CurrentCamera_0.CFrame;
                local l_Value_0 = workspace.PartyMap.campart.OriginalCFrame.Value;
                for _, v29 in next, v24.result do
                    local v30 = v29:FindFirstChild("AngleOffset") and v29.AngleOffset.Value or 0;
                    local v31 = v29:FindFirstChild("AngleYOffset") and v29.AngleYOffset.Value or 0;
                    local v32 = cfa(0, rad(v31), 0) * l_Value_0 * cfa(rad(v30), 0, 0);
                    l_CurrentCamera_0.CFrame = CFrame.new(v29.Position + Vector3.new(0, 3, 0, 0) + v32.lookVector * 32.5, v29.Position + Vector3.new(0, 3, 0, 0));
                    local v33 = repstorage.partystuff.traps.TokenBag.Model:Clone();
                    v33.Name = "TokenBag" .. v29.Name .. v29.Parent.Name;
                    local l_ObjectValue_0 = Instance.new("ObjectValue");
                    l_ObjectValue_0.Name = "TrapRef";
                    l_ObjectValue_0.Value = v33;
                    l_ObjectValue_0.Parent = v29;
                    local l_PrimaryPart_0 = v33.PrimaryPart;
                    local l_place_0 = l_PrimaryPart_0.place;
                    l_place_0.PlaybackSpeed = l_place_0.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    l_PrimaryPart_0.place.Playing = true;
                    l_place_0 = {};
                    for _, v38 in next, v33:GetChildren() do
                        if v38 ~= l_PrimaryPart_0 then
                            l_place_0[v38] = {
                                l_PrimaryPart_0.CFrame:ToObjectSpace(v38.CFrame), 
                                v38.Size, 
                                v38:FindFirstChild("Mesh") and v38.Mesh.Scale
                            };
                            v38.Size = v38.Size / 20;
                            if v38:FindFirstChild("Mesh") then
                                v38.Mesh.Scale = Vector3.new();
                            end;
                        end;
                    end;
                    l_PrimaryPart_0.CFrame = v29.CFrame;
                    for v39, v40 in next, l_place_0 do
                        local l_Components_0, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52 = v40[1]:GetComponents();
                        v39.CFrame = l_PrimaryPart_0.CFrame * CFrame.new(l_Components_0 / 20, v42 / 20, v43 / 20, v44, v45, v46, v47, v48, v49, v50, v51, v52);
                    end;
                    v33.Parent = workspace.PartyMap.ActiveTraps;
                    l_PrimaryPart_0.Attachment.Position = Vector3.new(0, 0.01 - v29.Size.Y / 2, 0);
                    l_PrimaryPart_0.Attachment.Boom:Emit(1);
                    l_PrimaryPart_0.Attachment.Flare:Emit(20);
                    for v53, v54 in next, l_place_0 do
                        ts:Create(v53, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                            CFrame = l_PrimaryPart_0.CFrame * v54[1], 
                            Size = v54[2]
                        }):Play();
                        if v54[3] then
                            ts:Create(v53.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                Scale = v54[3]
                            }):Play();
                        end;
                    end;
                    task.wait(0.6);
                end;
                task.wait(0.6);
            end, 
            Weight = 10, 
            BlockOnFinalTurn = true
        }, 
        {
            ID = "Crystals", 
            Description = "Place an extra Crystal on the board", 
            Dialogue = "Fight over this then", 
            ServerFunction = function(v55) --[[ Line: 449 ]] --[[ Name: ServerFunction ]]
                v55.SpawnGem(true);
                return nil, 3;
            end, 
            ClientFunction = function(_) --[[ Line: 453 ]] --[[ Name: ClientFunction ]]

            end, 
            Weight = 7, 
            BlockOnFinalTurn = true
        }, 
        {
            ID = "GiveItem", 
            Description = "Give all players an item", 
            Dialogue = "A gift for everyone", 
            ServerFunction = function(v57) --[[ Line: 463 ]] --[[ Name: ServerFunction ]]
                local v58 = {
                    "ShopTicket", 
                    "BronzeDie", 
                    "SilverDie", 
                    "DoubleRoll", 
                    "Thief", 
                    "Coins", 
                    "TrapBear", 
                    "TrapBomb", 
                    "TrapShield"
                };
                local v59 = 0;
                local v60 = v58[math.random(1, #v58)];
                for _, v62 in next, v57.playing do
                    pcall(function() --[[ Line: 478 ]]
                        -- upvalues: v62 (copy), v60 (copy), v59 (ref)
                        if v62:FindFirstChild("partystuff") and v62.partystuff:FindFirstChild("pots") and v62.partystuff.pots:FindFirstChild(v60) then
                            local v63 = v62.partystuff.pots[v60];
                            v63.Value = v63.Value + 1;
                            v59 = v59 + 1;
                        end;
                    end);
                end;
                return v60, v59 * 0.75;
            end, 
            ClientFunction = function(v64) --[[ Line: 487 ]] --[[ Name: ClientFunction ]]
                local l_RenderStepped_0 = rs.RenderStepped;
                local v66 = module.Items[v64.result];
                local l_CurrentCamera_1 = workspace.CurrentCamera;
                local _ = l_CurrentCamera_1.CFrame;
                local l_Value_1 = workspace.PartyMap.campart.OriginalCFrame.Value;
                for _, v71 in next, v64.playing do
                    pcall(function() --[[ Line: 497 ]]
                        -- upvalues: v64 (copy), v71 (copy), l_Value_1 (copy), l_CurrentCamera_1 (copy), v66 (copy), l_RenderStepped_0 (copy)
                        local v72 = v64.dolls[v71];
                        local l_Value_2 = v71.partystuff.currentspace.Value;
                        local v74 = l_Value_2:FindFirstChild("AngleOffset") and l_Value_2.AngleOffset.Value or 0;
                        local v75 = l_Value_2:FindFirstChild("AngleYOffset") and l_Value_2.AngleYOffset.Value or 0;
                        local v76 = cfa(0, rad(v75), 0) * l_Value_1 * cfa(rad(v74), 0, 0);
                        print("cAYO", v75);
                        l_CurrentCamera_1.CFrame = CFrame.new(l_Value_2.Position + Vector3.new(0, 3, 0, 0) + v76.lookVector * 32.5, l_Value_2.Position + Vector3.new(0, 3, 0, 0));
                        coroutine.wrap(function() --[[ Line: 504 ]]
                            -- upvalues: v72 (copy), v66 (ref), l_RenderStepped_0 (ref), v64 (ref), v71 (ref)
                            local l_Sound_0 = Instance.new("Sound");
                            l_Sound_0.RollOffMinDistance = 75;
                            l_Sound_0.Volume = 1;
                            l_Sound_0.Name = "sw";
                            l_Sound_0.SoundId = "rbxassetid://7240473178";
                            l_Sound_0.Parent = v72.HumanoidRootPart;
                            l_Sound_0.Pitch = 1 + (math.random() - 0.5) * 0.05;
                            l_Sound_0:Play();
                            debris:AddItem(l_Sound_0, 2);
                            local v78 = game.ReplicatedStorage.partystuff.PotFX:Clone();
                            local l_label_0 = v78.bGui.label;
                            local l_Locked_0 = v78.Attachment.Locked;
                            local l_Trail_0 = v78.Attachment.Trail;
                            local l_VFX_0 = v78.Attachment.VFX;
                            l_label_0.Image = "rbxassetid://" .. v66.Thumbnail;
                            ts:Create(l_label_0, TweenInfo.new(0.2), {
                                Size = UDim2.new(1, 0, 1, 0)
                            }):Play();
                            l_Locked_0.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, v66.Colour), 
                                ColorSequenceKeypoint.new(1, v66.Colour)
                            });
                            l_Trail_0.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, v66.Colour), 
                                ColorSequenceKeypoint.new(1, v66.Colour)
                            });
                            l_VFX_0.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, v66.Colour), 
                                ColorSequenceKeypoint.new(1, v66.Colour)
                            });
                            v78.CFrame = v72.HumanoidRootPart.CFrame + Vector3.new(0, 10, 0, 0);
                            v78.Parent = workspace;
                            local _ = CFrame.Angles(-0.7853981633974483, 0, 0);
                            local v84 = v72.HumanoidRootPart.CFrame + Vector3.new(0, 10, 0, 0);
                            local v85 = v72.HumanoidRootPart.CFrame + Vector3.new(0, 8, 0, 0);
                            local v86 = v72.HumanoidRootPart.CFrame + Vector3.new(0, 4, 0, 0);
                            local v87 = v72.HumanoidRootPart.CFrame + Vector3.new(0, 0, 0, 0);
                            local v88 = true;
                            local v89 = 0;
                            local v90 = 0;
                            while v89 < 1 and not stap do
                                v89 = min(1, v89 + v90 / 0.5);
                                local v91 = v84:lerp(v85, v89);
                                local v92 = v85:lerp(v86, v89);
                                local v93 = v86:lerp(v87, v89);
                                v78.CFrame = v91:lerp(v92, v89):lerp(v92:lerp(v93, v89), v89);
                                if v88 and v89 > 0.9 then
                                    v88 = false;
                                    ts:Create(l_label_0, TweenInfo.new(0.2), {
                                        Size = UDim2.new(0, 0, 0, 0)
                                    }):Play();
                                end;
                                v90 = l_RenderStepped_0:Wait();
                            end;
                            l_VFX_0:Emit(1);
                            l_Locked_0.Enabled = false;
                            l_Trail_0.Enabled = false;
                            debris:AddItem(v78, 1);
                            if stap then
                                return;
                            else
                                local l_Sound_1 = Instance.new("Sound");
                                l_Sound_1.RollOffMinDistance = 75;
                                l_Sound_1.Volume = 1;
                                l_Sound_1.Name = "pt";
                                l_Sound_1.SoundId = math.random() < 0.5 and "rbxassetid://7240473313" or "rbxassetid://7240473379";
                                l_Sound_1.Parent = v72.Head;
                                l_Sound_1.Pitch = 1 + (math.random() - 0.5) * 0.1;
                                l_Sound_1:Play();
                                if v64.dollAnims and v64.dollAnims[v71] then
                                    local l_Celebrate_0 = v64.dollAnims[v71].Celebrate;
                                    l_Celebrate_0:Play(0.3, nil, 1);
                                    l_Celebrate_0.TimePosition = 0.3;
                                    task.wait(0.7);
                                    l_Celebrate_0:Stop(0.3);
                                end;
                                return;
                            end;
                        end)();
                    end);
                    task.wait(0.75);
                end;
                task.wait(0.5);
            end, 
            Weight = 10, 
            BlockOnFinalTurn = true
        }
    }, 
    Bad = {
        {
            ID = "StealTokens", 
            Description = "Give 15 Tokens to Steel", 
            Dialogue = "Your Tokens are mine", 
            Singular = true, 
            ServerFunction = function(v96) --[[ Line: 597 ]] --[[ Name: ServerFunction ]]
                local v97 = 0;
                pcall(function() --[[ Line: 599 ]]
                    -- upvalues: v97 (ref), v96 (copy)
                    v97 = -math.min(15, v96.plr.partystuff.tokens.Value);
                    local l_tokens_2 = v96.plr.partystuff.tokens;
                    l_tokens_2.Value = l_tokens_2.Value + v97;
                end);
                return v97, 3;
            end, 
            ClientFunction = function(v99) --[[ Line: 605 ]] --[[ Name: ClientFunction ]]
                if v99.result < 0 then
                    pcall(function() --[[ Line: 607 ]]
                        -- upvalues: v99 (copy)
                        local v100 = v99.dolls[v99.plr];
                        coroutine.wrap(v99.DisplayCoinAdd)(v99.result);
                        for v101 = 1, math.abs(v99.result) do
                            local v102 = game.ReplicatedStorage.partystuff.tok:Clone();
                            local l_PrimaryPart_1 = v102.PrimaryPart;
                            local l_BodyVelocity_0 = l_PrimaryPart_1.BodyVelocity;
                            local _ = l_PrimaryPart_1.BodyAngularVelocity;
                            l_PrimaryPart_1.AFX.neg.Enabled = true;
                            l_PrimaryPart_1.CFrame = v100.HumanoidRootPart.CFrame;
                            v102.Parent = workspace.PartyMap;
                            l_PrimaryPart_1.Anchored = false;
                            l_PrimaryPart_1.Velocity = cfa(0, rad(v101 / v99.result * 360 + random(-15, 15)), 0).lookVector * random(9, 12) + v3n(0, random(12, 18), 0);
                            l_PrimaryPart_1.RotVelocity = v3n(random(-35, 35), random(-35, 35), random(-35, 35));
                            task.delay(random(7, 14) / 32, function() --[[ Line: 623 ]]
                                -- upvalues: l_PrimaryPart_1 (copy), v99 (ref), v100 (copy), v102 (copy), l_BodyVelocity_0 (copy)
                                l_PrimaryPart_1.CanCollide = false;
                                local v106 = nil;
                                l_PrimaryPart_1.Touched:Connect(function(v107) --[[ Line: 626 ]]
                                    -- upvalues: v106 (ref), v99 (ref), v100 (ref), l_PrimaryPart_1 (ref), v102 (ref)
                                    if v106 then
                                        return;
                                    else
                                        if v107:IsDescendantOf(v99.gigaSteel) and v107.Name == "HumanoidRootPart" then
                                            v106 = true;
                                            local v108 = v99.tGui.coin1:Clone();
                                            v108.Name = "cc";
                                            v108.Pitch = 4.85 + math.random() * 0.3;
                                            v108.Volume = 0.1;
                                            v108.Parent = v100;
                                            v108:Play();
                                            debris:AddItem(v108, 1);
                                            l_PrimaryPart_1.AFX.neg.Enabled = false;
                                            ts:Create(l_PrimaryPart_1, TweenInfo.new(0.2), {
                                                Size = l_PrimaryPart_1.Size / 20
                                            }):Play();
                                            debris:AddItem(v102, 1.2);
                                            task.wait(0.2);
                                            l_PrimaryPart_1.Anchored = true;
                                        end;
                                        return;
                                    end;
                                end);
                                l_BodyVelocity_0.Velocity = l_PrimaryPart_1.Velocity + v3n(0, random(9, 27), 0);
                                l_BodyVelocity_0.MaxForce = v3n(100000, 100000, 100000);
                                local v109 = v3n(random(-100, 100), random(-100, 100), random(-100, 100));
                                for v110 = 1, 60 do
                                    if not l_PrimaryPart_1.Anchored and v102.Parent and v99.gigaSteel and v99.gigaSteel.PrimaryPart then
                                        local l_Unit_0 = (v99.gigaSteel.PrimaryPart.Position - l_PrimaryPart_1.Position).Unit;
                                        l_BodyVelocity_0.Velocity = l_BodyVelocity_0.Velocity:Lerp(l_Unit_0 * (32 + v110 ^ 1.5), v110 / 30);
                                        l_PrimaryPart_1.RotVelocity = l_PrimaryPart_1.RotVelocity:Lerp(v109, min(1, v110 / 30));
                                        task.wait(0.03333333333333333);
                                    else
                                        break;
                                    end;
                                end;
                                if not l_PrimaryPart_1.Anchored then
                                    v102:Destroy();
                                end;
                            end);
                        end;
                        task.wait(2);
                    end);
                end;
            end, 
            Weight = 12
        }, 
        {
            ID = "StealTokens2", 
            Description = "Give half your Tokens to Steel", 
            Dialogue = "Your Tokens are mine", 
            Singular = true, 
            ServerFunction = function(v112) --[[ Line: 671 ]] --[[ Name: ServerFunction ]]
                pcall(function() --[[ Line: 673 ]]
                    -- upvalues: v112 (copy)
                    local l_Value_3 = v112.plr.partystuff.tokens.Value;
                    local v114 = math.floor(l_Value_3 / 2);
                    local _ = v114 - l_Value_3;
                    v112.plr.partystuff.tokens.Value = v114;
                end);
                return 0, 3;
            end, 
            ClientFunction = function(v116) --[[ Line: 681 ]] --[[ Name: ClientFunction ]]
                if v116.result < 0 then
                    pcall(function() --[[ Line: 683 ]]
                        -- upvalues: v116 (copy)
                        local v117 = v116.dolls[v116.plr];
                        coroutine.wrap(v116.DisplayCoinAdd)(v116.result);
                        for v118 = 1, math.abs(v116.result) do
                            local v119 = game.ReplicatedStorage.partystuff.tok:Clone();
                            local l_PrimaryPart_2 = v119.PrimaryPart;
                            local l_BodyVelocity_1 = l_PrimaryPart_2.BodyVelocity;
                            local _ = l_PrimaryPart_2.BodyAngularVelocity;
                            l_PrimaryPart_2.AFX.neg.Enabled = true;
                            l_PrimaryPart_2.CFrame = v117.HumanoidRootPart.CFrame;
                            v119.Parent = workspace.PartyMap;
                            l_PrimaryPart_2.Anchored = false;
                            l_PrimaryPart_2.Velocity = cfa(0, rad(v118 / v116.result * 360 + random(-15, 15)), 0).lookVector * random(9, 12) + v3n(0, random(12, 18), 0);
                            l_PrimaryPart_2.RotVelocity = v3n(random(-35, 35), random(-35, 35), random(-35, 35));
                            task.delay(random(7, 14) / 32, function() --[[ Line: 699 ]]
                                -- upvalues: l_PrimaryPart_2 (copy), v116 (ref), v117 (copy), v119 (copy), l_BodyVelocity_1 (copy)
                                l_PrimaryPart_2.CanCollide = false;
                                local v123 = nil;
                                l_PrimaryPart_2.Touched:Connect(function(v124) --[[ Line: 702 ]]
                                    -- upvalues: v123 (ref), v116 (ref), v117 (ref), l_PrimaryPart_2 (ref), v119 (ref)
                                    if v123 then
                                        return;
                                    else
                                        if v124:IsDescendantOf(v116.gigaSteel) and v124.Name == "HumanoidRootPart" then
                                            v123 = true;
                                            local v125 = v116.tGui.coin1:Clone();
                                            v125.Name = "cc";
                                            v125.Pitch = 4.85 + math.random() * 0.3;
                                            v125.Volume = 0.1;
                                            v125.Parent = v117;
                                            v125:Play();
                                            debris:AddItem(v125, 1);
                                            l_PrimaryPart_2.AFX.neg.Enabled = false;
                                            ts:Create(l_PrimaryPart_2, TweenInfo.new(0.2), {
                                                Size = l_PrimaryPart_2.Size / 20
                                            }):Play();
                                            debris:AddItem(v119, 1.2);
                                            task.wait(0.2);
                                            l_PrimaryPart_2.Anchored = true;
                                        end;
                                        return;
                                    end;
                                end);
                                l_BodyVelocity_1.Velocity = l_PrimaryPart_2.Velocity + v3n(0, random(9, 27), 0);
                                l_BodyVelocity_1.MaxForce = v3n(100000, 100000, 100000);
                                local v126 = v3n(random(-100, 100), random(-100, 100), random(-100, 100));
                                for v127 = 1, 60 do
                                    if not l_PrimaryPart_2.Anchored and v119.Parent and v116.gigaSteel and v116.gigaSteel.PrimaryPart then
                                        local l_Unit_1 = (v116.gigaSteel.PrimaryPart.Position - l_PrimaryPart_2.Position).Unit;
                                        l_BodyVelocity_1.Velocity = l_BodyVelocity_1.Velocity:Lerp(l_Unit_1 * (32 + v127 ^ 1.5), v127 / 30);
                                        l_PrimaryPart_2.RotVelocity = l_PrimaryPart_2.RotVelocity:Lerp(v126, min(1, v127 / 30));
                                        task.wait(0.03333333333333333);
                                    else
                                        break;
                                    end;
                                end;
                                if not l_PrimaryPart_2.Anchored then
                                    v119:Destroy();
                                end;
                            end);
                        end;
                        task.wait(2);
                    end);
                end;
            end, 
            Weight = 9
        }, 
        {
            ID = "BearTraps", 
            Description = "Place Bear Traps on the board", 
            Dialogue = "Some hazards for the board", 
            ServerFunction = function(v129) --[[ Line: 746 ]] --[[ Name: ServerFunction ]]
                local l_Children_1 = workspace.PartyMap.Spaces:GetChildren();
                local v131 = {};
                for _, v133 in next, l_Children_1 do
                    for _, v135 in next, v133:GetChildren() do
                        if v135:IsA("MeshPart") and not v129.IsGemSpace(v135) and not v129.playerOnSpace(v135) and not v135:FindFirstChild("trap") then
                            v131[#v131 + 1] = {
                                v135, 
                                v133
                            };
                        end;
                    end;
                end;
                local v136 = {};
                for _ = 1, #l_Children_1 - 3 do
                    if #v131 ~= 0 then
                        local v138 = v131[math.random(1, #v131)];
                        local l_StringValue_1 = Instance.new("StringValue");
                        l_StringValue_1.Name = "trap";
                        l_StringValue_1.Value = "TrapBear";
                        l_StringValue_1.Parent = v138[1];
                        v136[#v136 + 1] = v138[1];
                        for _ = 1, #v138[2]:GetChildren() do
                            for v141, v142 in next, v131 do
                                if v142[2] == v138[2] then
                                    table.remove(v131, v141);
                                    break;
                                end;
                            end;
                        end;
                    else
                        break;
                    end;
                end;
                return v136, #v136 * 0.6;
            end, 
            ClientFunction = function(v143) --[[ Line: 779 ]] --[[ Name: ClientFunction ]]
                local l_CurrentCamera_2 = workspace.CurrentCamera;
                local _ = l_CurrentCamera_2.CFrame;
                local l_Value_4 = workspace.PartyMap.campart.OriginalCFrame.Value;
                for _, v148 in next, v143.result do
                    local v149 = v148:FindFirstChild("AngleOffset") and v148.AngleOffset.Value or 0;
                    local v150 = v148:FindFirstChild("AngleYOffset") and v148.AngleYOffset.Value or 0;
                    local v151 = cfa(0, rad(v150), 0) * l_Value_4 * cfa(rad(v149), 0, 0);
                    print("cAYO", v150);
                    l_CurrentCamera_2.CFrame = CFrame.new(v148.Position + Vector3.new(0, 3, 0, 0) + v151.lookVector * 32.5, v148.Position + Vector3.new(0, 3, 0, 0));
                    local v152 = repstorage.partystuff.traps.TrapBear.Model:Clone();
                    v152.Name = "TrapBear" .. v148.Name .. v148.Parent.Name;
                    local l_ObjectValue_1 = Instance.new("ObjectValue");
                    l_ObjectValue_1.Name = "TrapRef";
                    l_ObjectValue_1.Value = v152;
                    l_ObjectValue_1.Parent = v148;
                    local l_PrimaryPart_3 = v152.PrimaryPart;
                    local l_place_1 = l_PrimaryPart_3.place;
                    l_place_1.PlaybackSpeed = l_place_1.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    l_PrimaryPart_3.place.Playing = true;
                    l_place_1 = v152:FindFirstChild("Beartrap");
                    local v156 = {};
                    local v157 = {};
                    for _, v159 in next, l_place_1:GetChildren() do
                        if v159:IsA("BasePart") then
                            v156[v159] = v159.Size;
                            v159.Size = v159.Size / 20;
                            local l_Motor6D_0 = v159:FindFirstChildOfClass("Motor6D");
                            if l_Motor6D_0 then
                                v157[v159] = {
                                    l_Motor6D_0, 
                                    l_Motor6D_0.C0, 
                                    l_Motor6D_0.C1
                                };
                                l_Motor6D_0.C0 = l_Motor6D_0.C0 - l_Motor6D_0.C0.Position;
                                l_Motor6D_0.C1 = l_Motor6D_0.C1 - l_Motor6D_0.C1.Position;
                            end;
                        end;
                    end;
                    local v161 = l_PrimaryPart_3.CFrame:ToObjectSpace(l_place_1.PrimaryPart.CFrame);
                    local l_Animator_0 = l_place_1.AnimationController.Animator;
                    local l_set_0 = l_Animator_0.set;
                    l_PrimaryPart_3.CFrame = v148.CFrame;
                    l_place_1.PrimaryPart.CFrame = l_PrimaryPart_3.CFrame * v161;
                    v152.Parent = workspace.PartyMap.ActiveTraps;
                    l_PrimaryPart_3.Attachment.Position = Vector3.new(0, 0.01 - v148.Size.Y / 2, 0);
                    l_PrimaryPart_3.Attachment.Boom:Emit(1);
                    l_PrimaryPart_3.Attachment.Flare:Emit(20);
                    local v164 = l_Animator_0:LoadAnimation(l_set_0);
                    v164:Play(0);
                    v164:AdjustSpeed(0.001);
                    for v165, v166 in next, v156 do
                        ts:Create(v165, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                            Size = v166
                        }):Play();
                        if v157[v165] then
                            ts:Create(v157[v165][1], TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                C0 = v157[v165][2], 
                                C1 = v157[v165][3]
                            }):Play();
                        end;
                    end;
                    task.wait(0.15);
                    v164:AdjustSpeed(1);
                    task.wait(0.45);
                end;
                task.wait(0.6);
            end, 
            Weight = 12, 
            BlockOnFinalTurn = true
        }, 
        {
            ID = "Dynamite", 
            Description = "Place Dynamite Traps on the board", 
            Dialogue = "Some hazards for the board", 
            ServerFunction = function(v167) --[[ Line: 851 ]] --[[ Name: ServerFunction ]]
                local l_Children_2 = workspace.PartyMap.Spaces:GetChildren();
                local v169 = {};
                for _, v171 in next, l_Children_2 do
                    for _, v173 in next, v171:GetChildren() do
                        if v173:IsA("MeshPart") and not v167.IsGemSpace(v173) and not v167.playerOnSpace(v173) and not v173:FindFirstChild("trap") then
                            v169[#v169 + 1] = {
                                v173, 
                                v171
                            };
                        end;
                    end;
                end;
                local v174 = {};
                for _ = 1, #l_Children_2 - 2 do
                    if #v169 ~= 0 then
                        local v176 = v169[math.random(1, #v169)];
                        local l_StringValue_2 = Instance.new("StringValue");
                        l_StringValue_2.Name = "trap";
                        l_StringValue_2.Value = "TrapBomb";
                        l_StringValue_2.Parent = v176[1];
                        v174[#v174 + 1] = v176[1];
                        for _ = 1, #v176[2]:GetChildren() do
                            for v179, v180 in next, v169 do
                                if v180[2] == v176[2] then
                                    table.remove(v169, v179);
                                    break;
                                end;
                            end;
                        end;
                    else
                        break;
                    end;
                end;
                return v174, #v174 * 0.6;
            end, 
            ClientFunction = function(v181) --[[ Line: 884 ]] --[[ Name: ClientFunction ]]
                local l_CurrentCamera_3 = workspace.CurrentCamera;
                local _ = l_CurrentCamera_3.CFrame;
                local l_Value_5 = workspace.PartyMap.campart.OriginalCFrame.Value;
                for _, v186 in next, v181.result do
                    local v187 = v186:FindFirstChild("AngleOffset") and v186.AngleOffset.Value or 0;
                    local v188 = v186:FindFirstChild("AngleYOffset") and v186.AngleYOffset.Value or 0;
                    local v189 = cfa(0, rad(v188), 0) * l_Value_5 * cfa(rad(v187), 0, 0);
                    print("cAYO", v188);
                    l_CurrentCamera_3.CFrame = CFrame.new(v186.Position + Vector3.new(0, 3, 0, 0) + v189.lookVector * 32.5, v186.Position + Vector3.new(0, 3, 0, 0));
                    local v190 = repstorage.partystuff.traps.TrapBomb.Model:Clone();
                    v190.Name = "TrapBomb" .. v186.Name .. v186.Parent.Name;
                    local l_ObjectValue_2 = Instance.new("ObjectValue");
                    l_ObjectValue_2.Name = "TrapRef";
                    l_ObjectValue_2.Value = v190;
                    l_ObjectValue_2.Parent = v186;
                    local l_PrimaryPart_4 = v190.PrimaryPart;
                    local l_place_2 = l_PrimaryPart_4.place;
                    l_place_2.PlaybackSpeed = l_place_2.PlaybackSpeed + (math.random() - 0.5) * 0.1;
                    l_PrimaryPart_4.place.Playing = true;
                    l_place_2 = v190:FindFirstChild("Dynamite");
                    local l_Size_0 = l_place_2.Size;
                    l_place_2.Size = l_place_2.Size / 20;
                    local v195 = l_PrimaryPart_4.CFrame:ToObjectSpace(l_place_2.CFrame);
                    l_PrimaryPart_4.CFrame = v186.CFrame;
                    l_place_2.CFrame = l_PrimaryPart_4.CFrame * v195;
                    v190.Parent = workspace.PartyMap.ActiveTraps;
                    l_PrimaryPart_4.Attachment.Position = Vector3.new(0, 0.01 - v186.Size.Y / 2, 0);
                    l_PrimaryPart_4.Attachment.Boom:Emit(1);
                    l_PrimaryPart_4.Attachment.Flare:Emit(20);
                    ts:Create(l_place_2, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                        Size = l_Size_0
                    }):Play();
                    task.wait(0.6);
                end;
                task.wait(0.6);
            end, 
            Weight = 12, 
            BlockOnFinalTurn = true
        }, 
        {
            ID = "EvenTokens", 
            Description = "Even out Tokens of all players", 
            Dialogue = "Perfectly balanced, as all things should be", 
            ServerFunction = function(v196) --[[ Line: 932 ]] --[[ Name: ServerFunction ]]
                local v197 = {};
                local v198 = 0;
                for _, v200 in next, v196.playing do
                    pcall(function() --[[ Line: 936 ]]
                        -- upvalues: v200 (copy), v197 (copy), v198 (ref)
                        if v200:FindFirstChild("partystuff") and v200.partystuff:FindFirstChild("tokens") then
                            v197[#v197 + 1] = {
                                v200, 
                                v200.partystuff.tokens
                            };
                            v198 = v198 + v200.partystuff.tokens.Value;
                        end;
                    end);
                end;
                local v201 = {};
                local v202 = math.floor(v198 / #v197);
                for _, v204 in next, v197 do
                    local v205 = v204[1];
                    local v206 = v204[2];
                    local v207 = v202 - v206.Value;
                    v206.Value = v202;
                    v201[v205.Name] = v207;
                end;
                return v201, 3;
            end, 
            ClientFunction = function(v208) --[[ Line: 955 ]] --[[ Name: ClientFunction ]]
                pcall(function() --[[ Line: 956 ]]
                    -- upvalues: v208 (copy)
                    local l_PlayerDisplayGui_0 = players.LocalPlayer.PlayerGui.PlayerDisplayGui;
                    local l_Sound_2 = Instance.new("Sound");
                    l_Sound_2.SoundId = "rbxassetid://1079408535";
                    l_Sound_2.RollOffMinDistance = 250;
                    l_Sound_2.RollOffMaxDistance = 500;
                    l_Sound_2.PlaybackSpeed = 3 + (math.random() - 0.5) * 0.5;
                    l_Sound_2.Volume = 0.4;
                    l_Sound_2.Playing = true;
                    l_Sound_2.Parent = v208.tGui;
                    local l_ColorCorrectionEffect_0 = Instance.new("ColorCorrectionEffect");
                    l_ColorCorrectionEffect_0.Parent = game.Lighting;
                    ts:Create(l_ColorCorrectionEffect_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                        Brightness = 1
                    }):Play();
                    task.wait(0.3);
                    local l_amount_0 = l_PlayerDisplayGui_0.Miniboard.M.Frame.start.coins.ImageLabel.amount;
                    for _, v214 in next, v208.playing do
                        if v214 == v208.plr then
                            l_amount_0.Text = v214.partystuff.tokens.Value;
                        end;
                    end;
                    v208.UpdateLeaderboard();
                end);
            end, 
            Weight = 7
        }
    }
};
module.getEvent = function(v215) --[[ Line: 1035 ]] --[[ Name: getEvent ]]
    local v216 = nil;
    local v217 = nil;
    local v218 = {};
    local v219 = 0;
    for v220, v221 in next, module.SteelEvents do
        for _, v223 in next, v221 do
            local l_v219_0 = v219;
            v219 = v219 + v223.Weight;
            v218[#v218 + 1] = {
                v223, 
                l_v219_0, 
                v219, 
                v220
            };
        end;
    end;
    local v225 = v215 * v219;
    for _, v227 in next, v218 do
        if v227[2] < v225 and v225 <= v227[3] then
            return v227[1], v227[4] == "Good";
        end;
    end;
    return v216, v217;
end;
module.getSort = function(v228) --[[ Line: 1058 ]] --[[ Name: getSort ]]
    local v229 = {
        v228.ID
    };
    local v230 = {};
    for _ = 1, 5 do
        local v232 = {};
        local v233 = 0;
        for _, v235 in next, module.SteelEvents do
            for _, v237 in next, v235 do
                if not table.find(v229, v237.ID) then
                    local l_v233_0 = v233;
                    v233 = v233 + v237.Weight;
                    v232[#v232 + 1] = {
                        v237, 
                        l_v233_0, 
                        v233
                    };
                end;
            end;
        end;
        local v239 = math.random() * v233;
        for _, v241 in next, v232 do
            if v241[2] < v239 and v239 <= v241[3] then
                v230[#v230 + 1] = v241[1];
                v229[#v229 + 1] = v241[1].ID;
                break;
            end;
        end;
    end;
    return v230;
end;
return module;