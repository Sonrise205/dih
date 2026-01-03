CF = CFrame.new;
An = CFrame.Angles;
Configuration = {
    AnimType = "Default", 
    AnimState = 0, 
    AnimHead = false, 
    RotAmplitudeHead = 20, 
    RotAmplitudeChest = 15, 
    Animations = {
        Default = {
            {
                {}, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }, 
        Equip = {
            {
                {}, 
                0, 
                CFrame.new(0, 0, 0) * CFrame.Angles(-1.571, 0, 0), 
                CFrame.new(0, 0, 0) * CFrame.Angles(-1.571, 0, 0), 
                CFrame.new(0, -1.3, -0.5) * CFrame.Angles(-2.618, 0, 0)
            }, 
            {
                {
                    0.8, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.024, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(0, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.2, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }, 
        Idle1 = {
            {
                {}, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.3, 
                    2
                }, 
                0, 
                CFrame.new(0.8, -0.301, 0.2) * CFrame.Angles(-0.05, 0, 0.872), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(0.523, 1.221, -0.699), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 1.221, 0)
            }, 
            {
                {
                    0.55, 
                    2
                }, 
                0, 
                CFrame.new(0.2, -0.5, 0.2) * CFrame.Angles(-0.04, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(0, 1.221, -0.175), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.746, 1.221, 0.174)
            }, 
            {
                {
                    0.15, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }, 
        Idle2 = {
            {
                {}, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.3, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.024, 0, 0.872), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, -0.175, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0.523, 0)
            }, 
            {
                {
                    0.3, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(0.049, 0, 0.523), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(0.174, 0.698, -0.524), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, -1.222, 0)
            }, 
            {
                {
                    0.2, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(0.01, 0, 0.349), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(0.139, 0.663, -0.489), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, -1.222, 0)
            }, 
            {
                {
                    0.2, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }, 
        Attack1 = {
            {
                {}, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.25, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-1.048, 0, 0.349), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(0.872, 0.349, 0.087), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.15, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.101, 0.1) * CFrame.Angles(-1.571, 0, -0.35), 
                CFrame.new(-0.301, -0.301, 0.1) * CFrame.Angles(-1.048, -0.175, -0.524), 
                CFrame.new(0, -1.201, -0.801) * CFrame.Angles(-2.095, 0, 0)
            }, 
            {
                {
                    0.6, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }, 
        Attack2 = {
            {
                {}, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.25, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.099, 0, 0.872), 
                CFrame.new(-0.401, 0.3, 0.1) * CFrame.Angles(1.919, 2.443, -1.222), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.15, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-1.048, 0, -0.524), 
                CFrame.new(-0.5, -0.201, -0.101) * CFrame.Angles(0.523, 1.396, -0.873), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.6, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }, 
        Attack3 = {
            {
                {}, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }, 
            {
                {
                    0.25, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-1.397, 0, 0.174), 
                CFrame.new(-0.401, -0.201, 0) * CFrame.Angles(1.396, 0.698, -1.571), 
                CFrame.new(0, -1.3, -0.401) * CFrame.Angles(-2.444, 0, 0)
            }, 
            {
                {
                    0.15, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-1.397, 0, 0.174), 
                CFrame.new(-0.401, 0.1, 0) * CFrame.Angles(0.349, 2.094, -0.524), 
                CFrame.new(0, -1.3, 0.1) * CFrame.Angles(-3.84, 0, 0)
            }, 
            {
                {
                    0.6, 
                    2
                }, 
                0, 
                CFrame.new(0.4, -0.201, 0.2) * CFrame.Angles(-0.073, 0, 0.698), 
                CFrame.new(-0.201, 0, 0) * CFrame.Angles(-0.175, 0.349, -0.262), 
                CFrame.new(0, -0.95, -0.801) * CFrame.Angles(-1.571, 0, 0)
            }
        }
    }
};
Configuration.EaseIn = function(v0) --[[ Line: 59 ]] --[[ Name: EaseIn ]]
    return (math.sin((math.rad(v0 * 90))));
end;
Configuration.CFrameTrans = function(v1, v2, v3) --[[ Line: 63 ]] --[[ Name: CFrameTrans ]]
    local v4 = v2.p - v1.p;
    local v5 = v1 - v1.p;
    local v6 = v2 - v2.p;
    local v7, v8, v9 = (v5:inverse() * v6):toEulerAnglesXYZ();
    return (v1 + v4 * v3) * An(v7 * v3, v8 * v3, v9 * v3);
end;
Configuration.TransEff = function(v10, v11) --[[ Line: 72 ]] --[[ Name: TransEff ]]
    return ({
        [1] = v10, 
        [2] = v10 * v10 * (3 - 2 * v10), 
        [3] = math.sin((math.rad(v10 * 90))), 
        [4] = 1 - math.sin((math.rad((1 - v10) * 90)))
    })[v11] or nil;
end;
Configuration.NumTrans = function(v12, v13, v14) --[[ Line: 82 ]] --[[ Name: NumTrans ]]
    return v12 + (v13 - v12) * v14;
end;
Configuration.PlayAnimation = function(v15, v16) --[[ Line: 86 ]] --[[ Name: PlayAnimation ]]
    local v17 = math.min(1, (math.max(0, v16)));
    local v18 = Configuration.Animations[v15];
    if #v18 == 1 then
        return {
            v18[1][3], 
            v18[1][4], 
            v18[1][5], 
            v18[1][2]
        };
    else
        local v19 = 1;
        local v20 = 1;
        local l_v17_0 = v17;
        for v22 = 2, #v18 do
            l_v17_0 = l_v17_0 - v18[v22][1][1];
            if l_v17_0 <= 0 then
                v19 = v22 - 1;
                v20 = v22;
                break;
            end;
        end;
        local v23 = Configuration.TransEff((v18[v20][1][1] + l_v17_0) / v18[v20][1][1], v18[v20][1][2]);
        return {
            Configuration.CFrameTrans(v18[v19][3], v18[v20][3], v23), 
            Configuration.CFrameTrans(v18[v19][4], v18[v20][4], v23), 
            Configuration.CFrameTrans(v18[v19][5], v18[v20][5], v23), 
            Configuration.NumTrans(v18[v19][2], v18[v20][2], v23)
        };
    end;
end;
return Configuration;