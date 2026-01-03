local v0 = {};
local l_string_0 = string;
local l_math_0 = math;
local l_table_0 = table;
local l_error_0 = error;
local l_tonumber_0 = tonumber;
local l_tostring_0 = tostring;
local l_type_0 = type;
local l_setmetatable_0 = setmetatable;
local l_pairs_0 = pairs;
local l_ipairs_0 = ipairs;
local l_assert_0 = assert;
local v17 = {
    buffer = {}, 
    New = function(v12) --[[ Line: 52 ]] --[[ Name: New ]]
        -- upvalues: l_setmetatable_0 (copy)
        local v13 = {};
        l_setmetatable_0(v13, v12);
        v12.__index = v12;
        v13.buffer = {};
        return v13;
    end, 
    Append = function(v14, v15) --[[ Line: 60 ]] --[[ Name: Append ]]
        v14.buffer[#v14.buffer + 1] = v15;
    end, 
    ToString = function(v16) --[[ Line: 64 ]] --[[ Name: ToString ]]
        -- upvalues: l_table_0 (copy)
        return l_table_0.concat(v16.buffer);
    end
};
local v54 = {
    backslashes = {
        ["\b"] = "\\b", 
        ["\t"] = "\\t", 
        ["\n"] = "\\n", 
        ["\f"] = "\\f", 
        ["\r"] = "\\r", 
        ["\""] = "\\\"", 
        ["\\"] = "\\\\", 
        ["/"] = "\\/"
    }, 
    New = function(v18) --[[ Line: 81 ]] --[[ Name: New ]]
        -- upvalues: v17 (copy), l_setmetatable_0 (copy)
        local v19 = {
            writer = v17:New()
        };
        l_setmetatable_0(v19, v18);
        v18.__index = v18;
        return v19;
    end, 
    Append = function(v20, v21) --[[ Line: 89 ]] --[[ Name: Append ]]
        v20.writer:Append(v21);
    end, 
    ToString = function(v22) --[[ Line: 93 ]] --[[ Name: ToString ]]
        return v22.writer:ToString();
    end, 
    Write = function(v23, v24) --[[ Line: 97 ]] --[[ Name: Write ]]
        -- upvalues: l_type_0 (copy)
        local v25 = l_type_0(v24);
        if v25 == "nil" then
            v23:WriteNil();
            return;
        elseif v25 == "boolean" then
            v23:WriteString(v24);
            return;
        elseif v25 == "number" then
            v23:WriteString(v24);
            return;
        elseif v25 == "string" then
            v23:ParseString(v24);
            return;
        elseif v25 == "table" then
            v23:WriteTable(v24);
            return;
        elseif v25 == "function" then
            v23:WriteFunction(v24);
            return;
        elseif v25 == "thread" then
            v23:WriteError(v24);
            return;
        else
            if v25 == "userdata" then
                v23:WriteError(v24);
            end;
            return;
        end;
    end, 
    WriteNil = function(v26) --[[ Line: 118 ]] --[[ Name: WriteNil ]]
        v26:Append("null");
    end, 
    WriteString = function(v27, v28) --[[ Line: 122 ]] --[[ Name: WriteString ]]
        -- upvalues: l_tostring_0 (copy)
        v27:Append((l_tostring_0(v28)));
    end, 
    ParseString = function(v29, v30) --[[ Line: 126 ]] --[[ Name: ParseString ]]
        -- upvalues: l_string_0 (copy)
        v29:Append("\"");
        v29:Append(l_string_0.gsub(v30, "[%z%c\\\"/]", function(v31) --[[ Line: 128 ]]
            -- upvalues: v29 (copy), l_string_0 (ref)
            local v32 = v29.backslashes[v31];
            if v32 then
                return v32;
            else
                return l_string_0.format("\\u%.4X", l_string_0.byte(v31));
            end;
        end));
        v29:Append("\"");
    end, 
    IsArray = function(_, v34) --[[ Line: 136 ]] --[[ Name: IsArray ]]
        -- upvalues: l_type_0 (copy), l_math_0 (copy), l_pairs_0 (copy)
        local v35 = 0;
        local function _(v36) --[[ Line: 138 ]]
            -- upvalues: l_type_0 (ref), l_math_0 (ref)
            if l_type_0(v36) == "number" and v36 > 0 and l_math_0.floor(v36) == v36 then
                return true;
            else
                return false;
            end;
        end;
        for v38, _ in l_pairs_0(v34) do
            if not (l_type_0(v38) == "number" and v38 > 0 and l_math_0.floor(v38) == v38) then
                return false, "{", "}";
            else
                v35 = l_math_0.max(v35, v38);
            end;
        end;
        return true, "[", "]", v35;
    end, 
    WriteTable = function(v40, v41) --[[ Line: 156 ]] --[[ Name: WriteTable ]]
        -- upvalues: l_pairs_0 (copy)
        local v42, v43, v44, v45 = v40:IsArray(v41);
        v40:Append(v43);
        if v42 then
            for v46 = 1, v45 do
                v40:Write(v41[v46]);
                if v46 < v45 then
                    v40:Append(",");
                end;
            end;
        else
            local v47 = true;
            for v48, v49 in l_pairs_0(v41) do
                if not v47 then
                    v40:Append(",");
                end;
                v47 = false;
                v40:ParseString(v48);
                v40:Append(":");
                v40:Write(v49);
            end;
        end;
        v40:Append(v44);
    end, 
    WriteError = function(_, v51) --[[ Line: 181 ]] --[[ Name: WriteError ]]
        -- upvalues: l_error_0 (copy), l_string_0 (copy), l_tostring_0 (copy)
        l_error_0(l_string_0.format("Encoding of %s unsupported", (l_tostring_0(v51))));
    end, 
    WriteFunction = function(v52, v53) --[[ Line: 187 ]] --[[ Name: WriteFunction ]]
        if v53 == Null then
            v52:WriteNil();
            return;
        else
            v52:WriteError(v53);
            return;
        end;
    end
};
local v62 = {
    s = "", 
    i = 0, 
    New = function(v55, v56) --[[ Line: 200 ]] --[[ Name: New ]]
        -- upvalues: l_setmetatable_0 (copy)
        local v57 = {};
        l_setmetatable_0(v57, v55);
        v55.__index = v55;
        v57.s = v56 or v57.s;
        return v57;
    end, 
    Peek = function(v58) --[[ Line: 208 ]] --[[ Name: Peek ]]
        -- upvalues: l_string_0 (copy)
        local v59 = v58.i + 1;
        if v59 <= #v58.s then
            return l_string_0.sub(v58.s, v59, v59);
        else
            return nil;
        end;
    end, 
    Next = function(v60) --[[ Line: 216 ]] --[[ Name: Next ]]
        -- upvalues: l_string_0 (copy)
        v60.i = v60.i + 1;
        if v60.i <= #v60.s then
            return l_string_0.sub(v60.s, v60.i, v60.i);
        else
            return nil;
        end;
    end, 
    All = function(v61) --[[ Line: 224 ]] --[[ Name: All ]]
        return v61.s;
    end
};
local v105 = {
    escapes = {
        t = "\t", 
        n = "\n", 
        f = "\f", 
        r = "\r", 
        b = "\b"
    }, 
    New = function(v63, v64) --[[ Line: 238 ]] --[[ Name: New ]]
        -- upvalues: v62 (copy), l_setmetatable_0 (copy)
        local v65 = {
            reader = v62:New(v64)
        };
        l_setmetatable_0(v65, v63);
        v63.__index = v63;
        return v65;
    end, 
    Read = function(v66) --[[ Line: 246 ]] --[[ Name: Read ]]
        -- upvalues: l_error_0 (copy), l_string_0 (copy)
        v66:SkipWhiteSpace();
        local v67 = v66:Peek();
        if v67 == nil then
            l_error_0(l_string_0.format("Nil string: '%s'", v66:All()));
            return;
        elseif v67 == "{" then
            return v66:ReadObject();
        elseif v67 == "[" then
            return v66:ReadArray();
        elseif v67 == "\"" then
            return v66:ReadString();
        elseif l_string_0.find(v67, "[%+%-%d]") then
            return v66:ReadNumber();
        elseif v67 == "t" then
            return v66:ReadTrue();
        elseif v67 == "f" then
            return v66:ReadFalse();
        elseif v67 == "n" then
            return v66:ReadNull();
        elseif v67 == "/" then
            v66:ReadComment();
            return v66:Read();
        else
            return nil;
        end;
    end, 
    ReadTrue = function(v68) --[[ Line: 275 ]] --[[ Name: ReadTrue ]]
        v68:TestReservedWord({
            "t", 
            "r", 
            "u", 
            "e"
        });
        return true;
    end, 
    ReadFalse = function(v69) --[[ Line: 280 ]] --[[ Name: ReadFalse ]]
        v69:TestReservedWord({
            "f", 
            "a", 
            "l", 
            "s", 
            "e"
        });
        return false;
    end, 
    ReadNull = function(v70) --[[ Line: 285 ]] --[[ Name: ReadNull ]]
        v70:TestReservedWord({
            "n", 
            "u", 
            "l", 
            "l"
        });
        return nil;
    end, 
    TestReservedWord = function(v71, v72) --[[ Line: 290 ]] --[[ Name: TestReservedWord ]]
        -- upvalues: l_ipairs_0 (copy), l_error_0 (copy), l_string_0 (copy), l_table_0 (copy)
        for _, v74 in l_ipairs_0(v72) do
            if v71:Next() ~= v74 then
                l_error_0(l_string_0.format("Error reading '%s': %s", l_table_0.concat(v72), v71:All()));
            end;
        end;
    end, 
    ReadNumber = function(v75) --[[ Line: 301 ]] --[[ Name: ReadNumber ]]
        -- upvalues: l_string_0 (copy), l_tonumber_0 (copy), l_error_0 (copy)
        local v76 = v75:Next();
        local v77 = v75:Peek();
        while v77 ~= nil and l_string_0.find(v77, "[%+%-%d%.eE]") do
            v76 = v76 .. v75:Next();
            v77 = v75:Peek();
        end;
        v76 = l_tonumber_0(v76);
        if v76 == nil then
            l_error_0(l_string_0.format("Invalid number: '%s'", v76));
            return;
        else
            return v76;
        end;
    end, 
    ReadString = function(v78) --[[ Line: 320 ]] --[[ Name: ReadString ]]
        -- upvalues: l_assert_0 (copy), l_string_0 (copy), l_tonumber_0 (copy)
        local v79 = "";
        l_assert_0(v78:Next() == "\"");
        while v78:Peek() ~= "\"" do
            local v80 = v78:Next();
            if v80 == "\\" then
                v80 = v78:Next();
                if v78.escapes[v80] then
                    v80 = v78.escapes[v80];
                end;
            end;
            v79 = v79 .. v80;
        end;
        l_assert_0(v78:Next() == "\"");
        local function v82(v81) --[[ Line: 334 ]]
            -- upvalues: l_string_0 (ref), l_tonumber_0 (ref)
            return l_string_0.char((l_tonumber_0(v81, 16)));
        end;
        return l_string_0.gsub(v79, "u%x%x(%x%x)", v82);
    end, 
    ReadComment = function(v83) --[[ Line: 343 ]] --[[ Name: ReadComment ]]
        -- upvalues: l_assert_0 (copy), l_error_0 (copy), l_string_0 (copy)
        l_assert_0(v83:Next() == "/");
        local v84 = v83:Next();
        if v84 == "/" then
            v83:ReadSingleLineComment();
            return;
        elseif v84 == "*" then
            v83:ReadBlockComment();
            return;
        else
            l_error_0(l_string_0.format("Invalid comment: %s", v83:All()));
            return;
        end;
    end, 
    ReadBlockComment = function(v85) --[[ Line: 357 ]] --[[ Name: ReadBlockComment ]]
        -- upvalues: l_error_0 (copy), l_string_0 (copy)
        local v86 = false;
        while not v86 do
            local v87 = v85:Next();
            if v87 == "*" and v85:Peek() == "/" then
                v86 = true;
            end;
            if not v86 and v87 == "/" and v85:Peek() == "*" then
                l_error_0(l_string_0.format("Invalid comment: %s, '/*' illegal.", v85:All()));
            end;
        end;
        v85:Next();
    end, 
    ReadSingleLineComment = function(v88) --[[ Line: 375 ]] --[[ Name: ReadSingleLineComment ]]
        local v89 = v88:Next();
        while v89 ~= "\r" and v89 ~= "\n" do
            v89 = v88:Next();
        end;
    end, 
    ReadArray = function(v90) --[[ Line: 382 ]] --[[ Name: ReadArray ]]
        -- upvalues: l_assert_0 (copy), l_error_0 (copy), l_string_0 (copy)
        local v91 = {};
        l_assert_0(v90:Next() == "[");
        local v92 = false;
        if v90:Peek() == "]" then
            v92 = true;
        end;
        while not v92 do
            local v93 = v90:Read();
            v91[#v91 + 1] = v93;
            v90:SkipWhiteSpace();
            if v90:Peek() == "]" then
                v92 = true;
            end;
            if not v92 then
                local v94 = v90:Next();
                if v94 ~= "," then
                    l_error_0(l_string_0.format("Invalid array: '%s' due to: '%s'", v90:All(), v94));
                end;
            end;
        end;
        l_assert_0(v90:Next() == "]");
        return v91;
    end, 
    ReadObject = function(v95) --[[ Line: 409 ]] --[[ Name: ReadObject ]]
        -- upvalues: l_assert_0 (copy), l_type_0 (copy), l_error_0 (copy), l_string_0 (copy)
        local v96 = {};
        l_assert_0(v95:Next() == "{");
        local v97 = false;
        if v95:Peek() == "}" then
            v97 = true;
        end;
        while not v97 do
            local v98 = v95:Read();
            if l_type_0(v98) ~= "string" then
                l_error_0(l_string_0.format("Invalid non-string object key: %s", v98));
            end;
            v95:SkipWhiteSpace();
            local v99 = v95:Next();
            if v99 ~= ":" then
                l_error_0(l_string_0.format("Invalid object: '%s' due to: '%s'", v95:All(), v99));
            end;
            v95:SkipWhiteSpace();
            v96[v98] = v95:Read();
            v95:SkipWhiteSpace();
            if v95:Peek() == "}" then
                v97 = true;
            end;
            if not v97 then
                v99 = v95:Next();
                if v99 ~= "," then
                    l_error_0(l_string_0.format("Invalid array: '%s' near: '%s'", v95:All(), v99));
                end;
            end;
        end;
        l_assert_0(v95:Next() == "}");
        return v96;
    end, 
    SkipWhiteSpace = function(v100) --[[ Line: 452 ]] --[[ Name: SkipWhiteSpace ]]
        -- upvalues: l_string_0 (copy)
        local v101 = v100:Peek();
        while v101 ~= nil and l_string_0.find(v101, "[%s/]") do
            if v101 == "/" then
                v100:ReadComment();
            else
                v100:Next();
            end;
            v101 = v100:Peek();
        end;
    end, 
    Peek = function(v102) --[[ Line: 464 ]] --[[ Name: Peek ]]
        return v102.reader:Peek();
    end, 
    Next = function(v103) --[[ Line: 468 ]] --[[ Name: Next ]]
        return v103.reader:Next();
    end, 
    All = function(v104) --[[ Line: 472 ]] --[[ Name: All ]]
        return v104.reader:All();
    end
};
Encode = function(v106) --[[ Line: 476 ]] --[[ Name: Encode ]]
    -- upvalues: v54 (copy)
    local v107 = v54:New();
    v107:Write(v106);
    return v107:ToString();
end;
Decode = function(v108) --[[ Line: 482 ]] --[[ Name: Decode ]]
    -- upvalues: v105 (copy)
    return v105:New(v108):Read();
end;
Null = function() --[[ Line: 487 ]] --[[ Name: Null ]]
    return Null;
end;
v0.DecodeJSON = function(v109) --[[ Line: 492 ]]
    -- upvalues: l_type_0 (copy)
    pcall(function() --[[ Line: 493 ]]
        warn("RbxUtility.DecodeJSON is deprecated, please use Game:GetService('HttpService'):JSONDecode() instead.");
    end);
    if l_type_0(v109) == "string" then
        return Decode(v109);
    else
        print("RbxUtil.DecodeJSON expects string argument!");
        return nil;
    end;
end;
v0.EncodeJSON = function(v110) --[[ Line: 502 ]]
    pcall(function() --[[ Line: 503 ]]
        warn("RbxUtility.EncodeJSON is deprecated, please use Game:GetService('HttpService'):JSONEncode() instead.");
    end);
    return Encode(v110);
end;
v0.MakeWedge = function(v111, v112, v113, _) --[[ Line: 524 ]]
    return game:GetService("Terrain"):AutoWedgeCell(v111, v112, v113);
end;
v0.SelectTerrainRegion = function(v115, v116, v117, v118) --[[ Line: 528 ]]
    -- upvalues: l_assert_0 (copy), l_type_0 (copy), l_error_0 (copy), l_table_0 (copy), l_pairs_0 (copy)
    local l_Terrain_0 = game:GetService("Workspace"):FindFirstChild("Terrain");
    if not l_Terrain_0 then
        return;
    else
        l_assert_0(v115);
        l_assert_0(v116);
        if not l_type_0(v115) == "Region3" then
            l_error_0("regionToSelect (first arg), should be of type Region3, but is type", (l_type_0(v115)));
        end;
        if not l_type_0(v116) == "BrickColor" then
            l_error_0("color (second arg), should be of type BrickColor, but is type", (l_type_0(v116)));
        end;
        local l_GetCell_0 = l_Terrain_0.GetCell;
        local l_WorldToCellPreferSolid_0 = l_Terrain_0.WorldToCellPreferSolid;
        local l_CellCenterToWorld_0 = l_Terrain_0.CellCenterToWorld;
        local l_Empty_0 = Enum.CellMaterial.Empty;
        local l_Model_0 = Instance.new("Model");
        l_Model_0.Name = "SelectionContainer";
        l_Model_0.Archivable = false;
        if v118 then
            l_Model_0.Parent = v118;
        else
            l_Model_0.Parent = workspace:WaitForChild("Stuff");
        end;
        local v125 = nil;
        local v126 = nil;
        local v127 = 0;
        local v128 = nil;
        local v129 = {};
        local v130 = {};
        local l_Part_0 = Instance.new("Part");
        l_Part_0.Name = "SelectionPart";
        l_Part_0.Transparency = 1;
        l_Part_0.Anchored = true;
        l_Part_0.Locked = true;
        l_Part_0.CanCollide = false;
        l_Part_0.Size = Vector3.new(4.199999809265137, 4.199999809265137, 4.199999809265137, 0);
        local l_SelectionBox_0 = Instance.new("SelectionBox");
        local function _(v133) --[[ Line: 576 ]] --[[ Name: Region3ToRegion3int16 ]]
            -- upvalues: l_WorldToCellPreferSolid_0 (copy), l_Terrain_0 (copy)
            local v134 = v133.CFrame.p - v133.Size / 2 + Vector3.new(2, 2, 2, 0);
            local v135 = l_WorldToCellPreferSolid_0(l_Terrain_0, v134);
            local v136 = v133.CFrame.p + v133.Size / 2 - Vector3.new(2, 2, 2, 0);
            local v137 = l_WorldToCellPreferSolid_0(l_Terrain_0, v136);
            local v138 = Vector3int16.new(v137.x, v137.y, v137.z);
            local v139 = Vector3int16.new(v135.x, v135.y, v135.z);
            return Region3int16.new(v139, v138);
        end;
        createAdornment = function(v141) --[[ Line: 590 ]] --[[ Name: createAdornment ]]
            -- upvalues: v130 (copy), l_table_0 (ref), l_Part_0 (copy), l_SelectionBox_0 (copy), l_Model_0 (copy)
            local v142 = nil;
            local v143 = nil;
            if #v130 > 0 then
                v142 = v130[1].part;
                v143 = v130[1].box;
                l_table_0.remove(v130, 1);
                v143.Visible = true;
            else
                v142 = l_Part_0:Clone();
                v142.Archivable = false;
                v143 = l_SelectionBox_0:Clone();
                v143.Archivable = false;
                v143.Adornee = v142;
                v143.Parent = l_Model_0;
                v143.Adornee = v142;
                v143.Parent = l_Model_0;
            end;
            if v141 then
                v143.Color = v141;
            end;
            return v142, v143;
        end;
        cleanUpAdornments = function() --[[ Line: 623 ]] --[[ Name: cleanUpAdornments ]]
            -- upvalues: l_pairs_0 (ref), v129 (ref), v126 (ref), l_table_0 (ref), v130 (copy)
            for v144, v145 in l_pairs_0(v129) do
                if v145.KeepAlive ~= v126 then
                    v145.SelectionBox.Visible = false;
                    l_table_0.insert(v130, {
                        part = v145.SelectionPart, 
                        box = v145.SelectionBox
                    });
                    v129[v144] = nil;
                end;
            end;
        end;
        incrementAliveCounter = function() --[[ Line: 635 ]] --[[ Name: incrementAliveCounter ]]
            -- upvalues: v127 (ref)
            v127 = v127 + 1;
            if v127 > 1000000 then
                v127 = 0;
            end;
            return v127;
        end;
        adornFullCellsInRegion = function(v146, v147) --[[ Line: 644 ]] --[[ Name: adornFullCellsInRegion ]]
            -- upvalues: l_WorldToCellPreferSolid_0 (copy), l_Terrain_0 (copy), v126 (ref), l_GetCell_0 (copy), l_Empty_0 (copy), l_CellCenterToWorld_0 (copy), l_pairs_0 (ref), v129 (ref)
            local v148 = v146.CFrame.p - v146.Size / 2 + Vector3.new(2, 2, 2, 0);
            local v149 = v146.CFrame.p + v146.Size / 2 - Vector3.new(2, 2, 2, 0);
            local v150 = l_WorldToCellPreferSolid_0(l_Terrain_0, v148);
            local v151 = l_WorldToCellPreferSolid_0(l_Terrain_0, v149);
            v126 = incrementAliveCounter();
            for v152 = v150.y, v151.y do
                for v153 = v150.z, v151.z do
                    for v154 = v150.x, v151.x do
                        if l_GetCell_0(l_Terrain_0, v154, v152, v153) ~= l_Empty_0 then
                            local v155 = l_CellCenterToWorld_0(l_Terrain_0, v154, v152, v153);
                            local v156 = Vector3int16.new(v154, v152, v153);
                            local v157 = false;
                            for v158, v159 in l_pairs_0(v129) do
                                if v158 == v156 then
                                    v159.KeepAlive = v126;
                                    if v147 then
                                        v159.SelectionBox.Color = v147;
                                    end;
                                    v157 = true;
                                    break;
                                end;
                            end;
                            if not v157 then
                                local v160, v161 = createAdornment(v147);
                                v160.Size = Vector3.new(4, 4, 4, 0);
                                v160.CFrame = CFrame.new(v155);
                                v129[v156] = {
                                    SelectionPart = v160, 
                                    SelectionBox = v161, 
                                    KeepAlive = v126
                                };
                            end;
                        end;
                    end;
                end;
            end;
            cleanUpAdornments();
        end;
        v128 = v115;
        if v117 then
            local v162, v163 = createAdornment(v116);
            v162.Size = v115.Size;
            v162.CFrame = v115.CFrame;
            v129.SelectionPart = v162;
            v129.SelectionBox = v163;
            v125 = function(v164, v165) --[[ Line: 701 ]]
                -- upvalues: v128 (ref), v162 (copy), v163 (copy)
                if v164 and v164 ~= v128 then
                    v128 = v164;
                    v162.Size = v164.Size;
                    v162.CFrame = v164.CFrame;
                end;
                if v165 then
                    v163.Color = v165;
                end;
            end;
        else
            adornFullCellsInRegion(v115, v116);
            v125 = function(v166, v167) --[[ Line: 714 ]]
                -- upvalues: v128 (ref)
                if v166 and v166 ~= v128 then
                    v128 = v166;
                    adornFullCellsInRegion(v166, v167);
                end;
            end;
        end;
        return v125, function() --[[ Line: 723 ]]
            -- upvalues: v125 (ref), l_Model_0 (copy), v129 (ref)
            v125 = nil;
            if l_Model_0 then
                l_Model_0:Destroy();
            end;
            v129 = nil;
        end;
    end;
end;
v0.CreateSignal = function() --[[ Line: 775 ]] --[[ Name: CreateSignal ]]
    -- upvalues: l_error_0 (copy), l_type_0 (copy), l_pairs_0 (copy)
    local v168 = {};
    local l_BindableEvent_0 = Instance.new("BindableEvent");
    local v170 = {};
    v168.connect = function(v171, v172) --[[ Line: 782 ]] --[[ Name: connect ]]
        -- upvalues: v168 (copy), l_error_0 (ref), l_type_0 (ref), l_BindableEvent_0 (copy), v170 (copy)
        if v171 ~= v168 then
            l_error_0("connect must be called with `:`, not `.`", 2);
        end;
        if l_type_0(v172) ~= "function" then
            l_error_0("Argument #1 of connect must be a function, got a " .. l_type_0(v172), 2);
        end;
        local v173 = l_BindableEvent_0.Event:Connect(v172);
        v170[v173] = true;
        local v175 = {
            disconnect = function(_) --[[ Line: 790 ]] --[[ Name: disconnect ]]
                -- upvalues: v173 (copy), v170 (ref)
                v173:Disconnect();
                v170[v173] = nil;
            end
        };
        v175.Disconnect = v175.disconnect;
        return v175;
    end;
    v168.disconnect = function(v176) --[[ Line: 799 ]] --[[ Name: disconnect ]]
        -- upvalues: v168 (copy), l_error_0 (ref), l_pairs_0 (ref), v170 (copy)
        if v176 ~= v168 then
            l_error_0("disconnect must be called with `:`, not `.`", 2);
        end;
        for v177, _ in l_pairs_0(v170) do
            v177:Disconnect();
            v170[v177] = nil;
        end;
    end;
    v168.wait = function(v179) --[[ Line: 807 ]] --[[ Name: wait ]]
        -- upvalues: v168 (copy), l_error_0 (ref), l_BindableEvent_0 (copy)
        if v179 ~= v168 then
            l_error_0("wait must be called with `:`, not `.`", 2);
        end;
        return l_BindableEvent_0.Event:Wait();
    end;
    v168.fire = function(v180, ...) --[[ Line: 812 ]] --[[ Name: fire ]]
        -- upvalues: v168 (copy), l_error_0 (ref), l_BindableEvent_0 (copy)
        if v180 ~= v168 then
            l_error_0("fire must be called with `:`, not `.`", 2);
        end;
        l_BindableEvent_0:Fire(...);
    end;
    v168.Connect = v168.connect;
    v168.Disconnect = v168.disconnect;
    v168.Wait = v168.wait;
    v168.Fire = v168.fire;
    return v168;
end;
local function _(v181) --[[ Line: 923 ]] --[[ Name: Create_PrivImpl ]]
    -- upvalues: l_type_0 (copy), l_error_0 (copy), l_pairs_0 (copy), l_tostring_0 (copy), v0 (copy)
    if l_type_0(v181) ~= "string" then
        l_error_0("Argument of Create must be a string", 2);
    end;
    return function(v182) --[[ Line: 931 ]]
        -- upvalues: v181 (copy), l_pairs_0 (ref), l_type_0 (ref), l_error_0 (ref), l_tostring_0 (ref), v0 (ref)
        v182 = v182 or {};
        local v183 = Instance.new(v181);
        local v184 = nil;
        local v185 = nil;
        for v186, v187 in l_pairs_0(v182) do
            if l_type_0(v186) == "string" then
                if v186 == "Parent" then
                    v184 = v187;
                else
                    v183[v186] = v187;
                end;
            elseif l_type_0(v186) == "number" then
                if l_type_0(v187) ~= "userdata" then
                    l_error_0("Bad entry in Create body: Numeric keys must be paired with children, got a: " .. l_type_0(v187), 2);
                end;
                v187.Parent = v183;
            elseif l_type_0(v186) == "table" and v186.__eventname then
                if l_type_0(v187) ~= "function" then
                    l_error_0("Bad entry in Create body: Key `[Create.E'" .. v186.__eventname .. "']` must have a function value\n\t\t\t\t\t       got: " .. l_tostring_0(v187), 2);
                end;
                v183[v186.__eventname]:connect(v187);
            elseif v186 == v0.Create then
                if l_type_0(v187) ~= "function" then
                    l_error_0("Bad entry in Create body: Key `[Create]` should be paired with a constructor function, \n\t\t\t\t\t       got: " .. l_tostring_0(v187), 2);
                elseif v185 then
                    l_error_0("Bad entry in Create body: Only one constructor function is allowed", 2);
                end;
                v185 = v187;
            else
                l_error_0("Bad entry (" .. l_tostring_0(v186) .. " => " .. l_tostring_0(v187) .. ") in Create body", 2);
            end;
        end;
        if v185 then
            v185(v183);
        end;
        if v184 then
            v183.Parent = v184;
        end;
        return v183;
    end;
end;
v0.Create = l_setmetatable_0({}, {
    __call = function(_, ...) --[[ Line: 1003 ]] --[[ Name: __call ]]
        -- upvalues: l_type_0 (copy), l_error_0 (copy), l_pairs_0 (copy), l_tostring_0 (copy), v0 (copy)
        local v190 = ...;
        if l_type_0(v190) ~= "string" then
            l_error_0("Argument of Create must be a string", 2);
        end;
        return function(v191) --[[ Line: 931 ]]
            -- upvalues: v190 (copy), l_pairs_0 (ref), l_type_0 (ref), l_error_0 (ref), l_tostring_0 (ref), v0 (ref)
            v191 = v191 or {};
            local v192 = Instance.new(v190);
            local v193 = nil;
            local v194 = nil;
            for v195, v196 in l_pairs_0(v191) do
                if l_type_0(v195) == "string" then
                    if v195 == "Parent" then
                        v193 = v196;
                    else
                        v192[v195] = v196;
                    end;
                elseif l_type_0(v195) == "number" then
                    if l_type_0(v196) ~= "userdata" then
                        l_error_0("Bad entry in Create body: Numeric keys must be paired with children, got a: " .. l_type_0(v196), 2);
                    end;
                    v196.Parent = v192;
                elseif l_type_0(v195) == "table" and v195.__eventname then
                    if l_type_0(v196) ~= "function" then
                        l_error_0("Bad entry in Create body: Key `[Create.E'" .. v195.__eventname .. "']` must have a function value\n\t\t\t\t\t       got: " .. l_tostring_0(v196), 2);
                    end;
                    v192[v195.__eventname]:connect(v196);
                elseif v195 == v0.Create then
                    if l_type_0(v196) ~= "function" then
                        l_error_0("Bad entry in Create body: Key `[Create]` should be paired with a constructor function, \n\t\t\t\t\t       got: " .. l_tostring_0(v196), 2);
                    elseif v194 then
                        l_error_0("Bad entry in Create body: Only one constructor function is allowed", 2);
                    end;
                    v194 = v196;
                else
                    l_error_0("Bad entry (" .. l_tostring_0(v195) .. " => " .. l_tostring_0(v196) .. ") in Create body", 2);
                end;
            end;
            if v194 then
                v194(v192);
            end;
            if v193 then
                v192.Parent = v193;
            end;
            return v192;
        end;
    end
});
v0.Create.E = function(v197) --[[ Line: 1007 ]]
    return {
        __eventname = v197
    };
end;
v0.Help = function(v198) --[[ Line: 1025 ]]
    -- upvalues: v0 (copy)
    if v198 == "DecodeJSON" or v198 == v0.DecodeJSON then
        return "Function DecodeJSON.  Arguments: (string).  Side effect: returns a table with all parsed JSON values";
    elseif v198 == "EncodeJSON" or v198 == v0.EncodeJSON then
        return "Function EncodeJSON.  Arguments: (table).  Side effect: returns a string composed of argument table in JSON data format";
    elseif v198 == "MakeWedge" or v198 == v0.MakeWedge then
        return "Function MakeWedge. Arguments: (x, y, z, [default material]). Description: Makes a wedge at location x, y, z. Sets cell x, y, z to default material if parameter is provided, if not sets cell x, y, z to be whatever material it previously was. Returns true if made a wedge, false if the cell remains a block ";
    elseif v198 == "SelectTerrainRegion" or v198 == v0.SelectTerrainRegion then
        return "Function SelectTerrainRegion. Arguments: (regionToSelect, color, selectEmptyCells, selectionParent). Description: Selects all terrain via a series of selection boxes within the regionToSelect (this should be a region3 value). The selection box color is detemined by the color argument (should be a brickcolor value). SelectionParent is the parent that the selection model gets placed to (optional).SelectEmptyCells is bool, when true will select all cells in the region, otherwise we only select non-empty cells. Returns a function that can update the selection,arguments to said function are a new region3 to select, and the adornment color (color arg is optional). Also returns a second function that takes no arguments and destroys the selection";
    elseif v198 == "CreateSignal" or v198 == v0.CreateSignal then
        return "Function CreateSignal. Arguments: None. Returns: The newly created Signal object. This object is identical to the RBXScriptSignal class used for events in Objects, but is a Lua-side object so it can be used to create custom events inLua code. Methods of the Signal object: :connect, :wait, :fire, :disconnect. For more info you can pass the method name to the Help function, or view the wiki page for this library. EG: Help('Signal:connect').";
    elseif v198 == "Signal:connect" then
        return "Method Signal:connect. Arguments: (function handler). Return: A connection object which can be used to disconnect the connection to this handler. Description: Connectes a handler function to this Signal, so that when |fire| is called the handler function will be called with the arguments passed to |fire|.";
    elseif v198 == "Signal:wait" then
        return "Method Signal:wait. Arguments: None. Returns: The arguments passed to the next call to |fire|. Description: This call does not return until the next call to |fire| is made, at which point it will return the values which were passed as arguments to that |fire| call.";
    elseif v198 == "Signal:fire" then
        return "Method Signal:fire. Arguments: Any number of arguments of any type. Returns: None. Description: This call will invoke any connected handler functions, and notify any waiting code attached to this Signal to continue, with the arguments passed to this function. Note: The calls to handlers are made asynchronously, so this call will return immediately regardless of how long it takes the connected handler functions to complete.";
    elseif v198 == "Signal:disconnect" then
        return "Method Signal:disconnect. Arguments: None. Returns: None. Description: This call disconnects all handlers attacched to this function, note however, it does NOT make waiting code continue, as is the behavior of normal Roblox events. This method can also be called on the connection object which is returned from Signal:connect to only disconnect a single handler, as opposed to this method, which will disconnect all handlers.";
    elseif v198 == "Create" then
        return "Function Create. Arguments: A table containing information about how to construct a collection of objects. Returns: The constructed objects. Descrition: Create is a very powerfull function, whose description is too long to fit here, and is best described via example, please see the wiki page for a description of how to use it.";
    else
        return;
    end;
end;
return v0;