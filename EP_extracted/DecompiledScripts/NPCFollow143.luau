pfs = game:GetService("PathfindingService");
return function(v0, _, _, v3, _) --[[ Line: 3 ]]
    local l_pfs_Path_0 = pfs:CreatePath({
        AgentRadius = 5, 
        AgentHeight = 6, 
        AgentCanJump = true, 
        AgentCanClimb = true, 
        WaypointSpacing = 8, 
        Costs = {
            avoid = 1e999, 
            Water = 1e999
        }
    });
    local v6 = false;
    local l_NPC_0 = v0.NPC;
    while v0.Parent and not v0:GetAttribute("Found") do
        if not v6 then
            local l_Position_0 = v3.RootPart.Position;
            local l_Position_1 = l_NPC_0.RootPart.Position;
            local v10 = l_Position_0 + (l_Position_1 - l_Position_0).Unit * 6;
            local _, _ = pcall(function() --[[ Line: 24 ]]
                -- upvalues: l_pfs_Path_0 (copy), l_Position_1 (copy), v10 (copy)
                l_pfs_Path_0:ComputeAsync(l_Position_1, v10);
            end);
            local v13 = nil;
            local v14 = nil;
            local v15 = nil;
            do
                local l_v13_0, l_v14_0, l_v15_0 = v13, v14, v15;
                if l_pfs_Path_0.Status == Enum.PathStatus.Success then
                    v6 = true;
                    local l_l_pfs_Path_0_Waypoints_0 = l_pfs_Path_0:GetWaypoints();
                    l_v15_0 = l_pfs_Path_0.Blocked:Connect(function(v20) --[[ Line: 33 ]]
                        -- upvalues: l_v13_0 (ref), l_v14_0 (ref), l_v15_0 (ref), v6 (ref)
                        if l_v13_0 <= v20 then
                            print("path blocked");
                            l_v14_0:Disconnect();
                            l_v15_0:Disconnect();
                            v6 = false;
                        end;
                    end);
                    l_v14_0 = l_NPC_0.MoveToFinished:Connect(function(v21) --[[ Line: 41 ]]
                        -- upvalues: l_v13_0 (ref), l_l_pfs_Path_0_Waypoints_0 (copy), l_NPC_0 (copy), l_v14_0 (ref), l_v15_0 (ref), v6 (ref)
                        if v21 and l_v13_0 < #l_l_pfs_Path_0_Waypoints_0 then
                            l_v13_0 = l_v13_0 + 1;
                            l_NPC_0:MoveTo(l_l_pfs_Path_0_Waypoints_0[l_v13_0].Position);
                            if l_l_pfs_Path_0_Waypoints_0[l_v13_0].Action == Enum.PathWaypointAction.Jump then
                                l_NPC_0.Jump = true;
                                return;
                            end;
                        else
                            print("path ended");
                            l_v14_0:Disconnect();
                            l_v15_0:Disconnect();
                            v6 = false;
                        end;
                    end);
                    l_v13_0 = 2;
                    l_NPC_0:MoveTo(l_l_pfs_Path_0_Waypoints_0[l_v13_0].Position);
                end;
            end;
        end;
        task.wait(0.1);
    end;
end;