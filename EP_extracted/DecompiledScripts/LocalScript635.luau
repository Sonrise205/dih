local l_HumanoidRootPart_0 = script.Parent.Parent.Parent:WaitForChild("HumanoidRootPart");
local l_BodyPosition_0 = script.Parent:WaitForChild("BodyPosition");
local l_BodyGyro_0 = script.Parent:WaitForChild("BodyGyro");
local v3 = script.Parent:WaitForChild("pety").Value + 35;
local l_Value_0 = script.Parent:WaitForChild("petr").Value;
if script.Parent.Parent.Parent.Humanoid.RigType == Enum.HumanoidRigType.R15 then
    v3 = v3 - (script.Parent.Parent.Parent.Humanoid.HipHeight - 2) * 100;
end;
local v5 = 3;
if script.Parent.Parent.Name == "pet2" then
    v5 = -3;
end;
game:GetService("RunService").Heartbeat:connect(function() --[[ Line: 13 ]]
    -- upvalues: l_BodyPosition_0 (copy), l_HumanoidRootPart_0 (copy), v5 (ref), v3 (ref), l_BodyGyro_0 (copy), l_Value_0 (copy)
    l_BodyPosition_0.position = (l_HumanoidRootPart_0.CFrame * CFrame.new(v5, v3 / 100, 3)).p;
    l_BodyGyro_0.CFrame = l_HumanoidRootPart_0.CFrame * CFrame.Angles(l_Value_0.X, l_Value_0.Y, l_Value_0.Z);
end);