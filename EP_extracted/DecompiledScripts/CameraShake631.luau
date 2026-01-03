Rate = 0.016666666666666666;
while true do
    local l_CurrentCamera_0 = game:GetService("Workspace").CurrentCamera;
    local v1 = l_CurrentCamera_0.CoordinateFrame - l_CurrentCamera_0.CoordinateFrame.p;
    local l_magnitude_0 = (l_CurrentCamera_0.CoordinateFrame.p - l_CurrentCamera_0.Focus.p).magnitude;
    l_CurrentCamera_0.CoordinateFrame = CFrame.new(l_CurrentCamera_0.Focus.p) * v1 * CFrame.Angles(math.random(-10, 10) / 40, math.random(-10, 10) / 40, 0) * CFrame.new(0, 0, l_magnitude_0);
    wait(Rate);
end;