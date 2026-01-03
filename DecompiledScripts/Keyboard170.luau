local l_UserInputService_0 = game:GetService("UserInputService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local _ = script.Parent.Parent:WaitForChild("CommonUtils");
local v3 = Vector3.new();
local l_BaseCharacterController_0 = require(script.Parent:WaitForChild("BaseCharacterController"));
local v5 = setmetatable({}, l_BaseCharacterController_0);
v5.__index = v5;
local v6 = nil;
local v7 = nil;
v5.new = function(v8) --[[ Line: 25 ]] --[[ Name: new ]]
    -- upvalues: l_BaseCharacterController_0 (copy), v5 (copy)
    local v9 = setmetatable(l_BaseCharacterController_0.new(), v5);
    v9.CONTROL_ACTION_PRIORITY = v8;
    v9.forwardValue = 0;
    v9.backwardValue = 0;
    v9.leftValue = 0;
    v9.rightValue = 0;
    v9.jumpEnabled = true;
    return v9;
end;
v5.Enable = function(v10, v11) --[[ Line: 40 ]] --[[ Name: Enable ]]
    -- upvalues: v3 (copy)
    if v11 == v10.enabled then
        return true;
    else
        v10.forwardValue = 0;
        v10.backwardValue = 0;
        v10.leftValue = 0;
        v10.rightValue = 0;
        v10.moveVector = v3;
        v10.jumpRequested = false;
        v10:UpdateJump();
        if v11 then
            v10:BindContextActions();
            v10:ConnectFocusEventListeners();
        else
            v10._connectionUtil:disconnectAll();
        end;
        v10.enabled = v11;
        return true;
    end;
end;
v5.UpdateMovement = function(v12, v13) --[[ Line: 67 ]] --[[ Name: UpdateMovement ]]
    -- upvalues: v3 (copy)
    if v13 == Enum.UserInputState.Cancel then
        v12.moveVector = v3;
        return;
    else
        v12.moveVector = Vector3.new(v12.leftValue + v12.rightValue, 0, v12.forwardValue + v12.backwardValue);
        return;
    end;
end;
v5.UpdateJump = function(v14) --[[ Line: 75 ]] --[[ Name: UpdateJump ]]
    v14.isJumping = v14.jumpRequested;
end;
v5.BindContextActions = function(v15) --[[ Line: 79 ]] --[[ Name: BindContextActions ]]
    -- upvalues: l_ContextActionService_0 (copy), v6 (ref), l_UserInputService_0 (copy), v7 (ref)
    local function v19(_, v17, _) --[[ Line: 85 ]]
        -- upvalues: v15 (copy)
        v15.forwardValue = v17 == Enum.UserInputState.Begin and -1 or 0;
        v15:UpdateMovement(v17);
        return Enum.ContextActionResult.Pass;
    end;
    local function v23(_, v21, _) --[[ Line: 91 ]]
        -- upvalues: v15 (copy)
        v15.backwardValue = v21 == Enum.UserInputState.Begin and 1 or 0;
        v15:UpdateMovement(v21);
        return Enum.ContextActionResult.Pass;
    end;
    local function v27(_, v25, _) --[[ Line: 97 ]]
        -- upvalues: v15 (copy)
        v15.leftValue = v25 == Enum.UserInputState.Begin and -1 or 0;
        v15:UpdateMovement(v25);
        return Enum.ContextActionResult.Pass;
    end;
    local function v31(_, v29, _) --[[ Line: 103 ]]
        -- upvalues: v15 (copy)
        v15.rightValue = v29 == Enum.UserInputState.Begin and 1 or 0;
        v15:UpdateMovement(v29);
        return Enum.ContextActionResult.Pass;
    end;
    local function v35(_, v33, _) --[[ Line: 109 ]]
        -- upvalues: v15 (copy)
        v15.jumpRequested = v15.jumpEnabled and v33 == Enum.UserInputState.Begin;
        v15:UpdateJump();
        return Enum.ContextActionResult.Pass;
    end;
    l_ContextActionService_0:BindActionAtPriority("moveForwardAction", v19, false, v15.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterForward);
    l_ContextActionService_0:BindActionAtPriority("moveBackwardAction", v23, false, v15.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterBackward);
    l_ContextActionService_0:BindActionAtPriority("moveLeftAction", v27, false, v15.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterLeft);
    l_ContextActionService_0:BindActionAtPriority("moveRightAction", v31, false, v15.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterRight);
    l_ContextActionService_0:BindActionAtPriority("jumpAction", v35, false, v15.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterJump);
    local v36 = false;
    local v37 = false;
    v6 = l_UserInputService_0.InputBegan:connect(function(v38) --[[ Line: 131 ]]
        -- upvalues: v36 (ref), v15 (copy), v37 (ref)
        if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            if v38.KeyCode == Enum.KeyCode.Left then
                v36 = true;
                if v15.leftValue ~= -1 then
                    local l_Begin_0 = Enum.UserInputState.Begin;
                    v15.leftValue = l_Begin_0 == Enum.UserInputState.Begin and -1 or 0;
                    v15:UpdateMovement(l_Begin_0);
                    local _ = Enum.ContextActionResult.Pass;
                    return;
                end;
            elseif v38.KeyCode == Enum.KeyCode.Right then
                v37 = true;
                if v15.rightValue ~= 1 then
                    local l_Begin_1 = Enum.UserInputState.Begin;
                    v15.rightValue = l_Begin_1 == Enum.UserInputState.Begin and 1 or 0;
                    v15:UpdateMovement(l_Begin_1);
                    local _ = Enum.ContextActionResult.Pass;
                end;
            end;
        end;
    end);
    v7 = l_UserInputService_0.InputEnded:connect(function(v43) --[[ Line: 147 ]]
        -- upvalues: v36 (ref), v15 (copy), v37 (ref)
        if v36 and v43.KeyCode == Enum.KeyCode.Left then
            v36 = false;
            if v15.leftValue ~= 0 then
                local l_End_0 = Enum.UserInputState.End;
                v15.leftValue = l_End_0 == Enum.UserInputState.Begin and -1 or 0;
                v15:UpdateMovement(l_End_0);
                local _ = Enum.ContextActionResult.Pass;
                return;
            end;
        elseif v37 and v43.KeyCode == Enum.KeyCode.Right then
            v37 = false;
            if v15.rightValue ~= 0 then
                local l_End_1 = Enum.UserInputState.End;
                v15.rightValue = l_End_1 == Enum.UserInputState.Begin and 1 or 0;
                v15:UpdateMovement(l_End_1);
                local _ = Enum.ContextActionResult.Pass;
            end;
        end;
    end);
    v15._connectionUtil:trackBoundFunction("moveForwardAction", function() --[[ Line: 161 ]]
        -- upvalues: l_ContextActionService_0 (ref)
        l_ContextActionService_0:UnbindAction("moveForwardAction");
    end);
    v15._connectionUtil:trackBoundFunction("moveBackwardAction", function() --[[ Line: 162 ]]
        -- upvalues: l_ContextActionService_0 (ref)
        l_ContextActionService_0:UnbindAction("moveBackwardAction");
    end);
    v15._connectionUtil:trackBoundFunction("moveLeftAction", function() --[[ Line: 163 ]]
        -- upvalues: l_ContextActionService_0 (ref), v6 (ref), v7 (ref)
        l_ContextActionService_0:UnbindAction("moveLeftAction");
        if v6 then
            v6:Disconnect();
            v6 = nil;
        end;
        if v7 then
            v7:Disconnect();
            v7 = nil;
        end;
    end);
    v15._connectionUtil:trackBoundFunction("moveRightAction", function() --[[ Line: 174 ]]
        -- upvalues: l_ContextActionService_0 (ref), v6 (ref), v7 (ref)
        l_ContextActionService_0:UnbindAction("moveRightAction");
        if v6 then
            v6:Disconnect();
            v6 = nil;
        end;
        if v7 then
            v7:Disconnect();
            v7 = nil;
        end;
    end);
    v15._connectionUtil:trackBoundFunction("jumpAction", function() --[[ Line: 185 ]]
        -- upvalues: l_ContextActionService_0 (ref)
        l_ContextActionService_0:UnbindAction("jumpAction");
    end);
end;
v5.ConnectFocusEventListeners = function(v48) --[[ Line: 188 ]] --[[ Name: ConnectFocusEventListeners ]]
    -- upvalues: v3 (copy), l_UserInputService_0 (copy)
    local function v49() --[[ Line: 189 ]] --[[ Name: onFocusReleased ]]
        -- upvalues: v48 (copy), v3 (ref)
        v48.moveVector = v3;
        v48.forwardValue = 0;
        v48.backwardValue = 0;
        v48.leftValue = 0;
        v48.rightValue = 0;
        v48.jumpRequested = false;
        v48:UpdateJump();
    end;
    local function v51(_) --[[ Line: 199 ]] --[[ Name: onTextFocusGained ]]
        -- upvalues: v48 (copy)
        v48.jumpRequested = false;
        v48:UpdateJump();
    end;
    v48._connectionUtil:trackConnection("textBoxFocusReleased", l_UserInputService_0.TextBoxFocusReleased:Connect(v49));
    v48._connectionUtil:trackConnection("textBoxFocused", l_UserInputService_0.TextBoxFocused:Connect(v51));
    v48._connectionUtil:trackConnection("windowFocusReleased", l_UserInputService_0.WindowFocused:Connect(v49));
end;
return v5;