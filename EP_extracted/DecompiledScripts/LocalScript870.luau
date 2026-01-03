local v0 = false;
camera = workspace.CurrentCamera;
step = game:GetService("RunService").RenderStepped;
random = math.random;
min = math.min;
cos = math.cos;
pi = 3.141592653589793;
rad = math.rad;
clamp = math.clamp;
cfn = CFrame.new;
cfa = CFrame.Angles;
v3n = Vector3.new;
inOutSine = function(v1, v2, v3, v4) --[[ Line: 14 ]] --[[ Name: inOutSine ]]
    return -v3 / 2 * (cos(pi * v1 / v4) - 1) + v2;
end;
Reset = function() --[[ Line: 18 ]] --[[ Name: Reset ]]
    local l_camera_Children_0 = camera:GetChildren();
    for v6 = 1, #l_camera_Children_0 do
        if l_camera_Children_0[v6].Name == "PointDir" then
            l_camera_Children_0[v6]:Destroy();
        end;
    end;
end;
Reset();
angleOffset = cfa(rad(-90), 0, rad(90));
tilt = 0.075;
local _ = script.Parent["3D"];
local l_3D2_0 = script.Parent["3D2"];
local _ = game.ReplicatedStorage.dice.Part:Clone();
local v10 = game.ReplicatedStorage.dice.Die10:Clone();
v10.Parent = camera;
local _ = require(script.Parent.Module3D:Clone());
local v12 = require(script.Parent.Module3D:Clone()):Attach3D(l_3D2_0, v10);
game.ReplicatedStorage.dice.FX.Attachment:Clone().Parent = v12.Object3D.MODEL_CENTER;
v12:SetActive(true);
v12:SetCFrame((cfn(0, 0, 0)));
st = tick();
game:GetService("RunService"):BindToRenderStep("Update", Enum.RenderPriority.Camera.Value, function() --[[ Line: 52 ]]
    local _ = tick();
end);
tray = {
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
};
while true do
    local v14 = 0;
    local v15 = 0;
    local _ = cfa(0, 0, 0);
    repeat
        if v14 < 1 then
            v14 = min(1, v14 + v15 / 5);
            v12:SetCFrame((cfa(v14 * 100, v14 * 250, v14 * -10)));
            v15 = step:Wait();
        else
            local v17 = random(1, #tray);
            local v18 = tray[v17];
            v12:SetCFrame(CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0, math.rad(v18[2] * 180), (math.rad(v18[2] * 180))) * CFrame.Angles(-0.4852015320544236, math.rad(-v18[1] / 10 * 360), 0));
            v12.Object3D.MODEL_CENTER.Attachment.Roll:Emit(25);
            local v19 = 0;
            local v20 = 0;
            repeat
                if v19 < 1 then
                    v19 = min(1, v19 + v20 / 0.16666666666666666);
                    l_3D2_0.Size = UDim2.new(0.24 - v19 * 0.06, 0, 0.24 - v19 * 0.06, 0);
                    v20 = step:Wait();
                else
                    wait(2);
                    local v21 = 0;
                    local v22 = 0;
                    repeat
                        if v21 < 1 then
                            v21 = min(1, v21 + v22 / 0.16666666666666666);
                            l_3D2_0.Size = UDim2.new(0.18 - v21 * 0.175, 0, 0.18 - v21 * 0.175, 0);
                            v22 = step:Wait();
                        else
                            wait(1);
                            l_3D2_0.Size = UDim2.new(0.18, 0, 0.18, 0);
                            for _, v24 in next, tray do
                                v12:SetCFrame(CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0, math.rad(v24[2] * 180), (math.rad(v24[2] * 180))) * CFrame.Angles(-0.4852015320544236, math.rad(-v24[1] / 10 * 360), 0));
                                wait(1);
                            end;
                            v0 = true;
                        end;
                    until v0;
                end;
            until v0;
        end;
    until v0;
    v0 = false;
end;