local l_pow_0 = math.pow;
local l_sin_0 = math.sin;
local l_cos_0 = math.cos;
local l_sqrt_0 = math.sqrt;
local l_abs_0 = math.abs;
local l_asin_0 = math.asin;
local function v10(v6, v7, v8, v9) --[[ Line: 15 ]] --[[ Name: linear ]]
    return v8 * v6 / v9 + v7;
end;
local function v15(v11, v12, v13, v14) --[[ Line: 19 ]] --[[ Name: inQuad ]]
    -- upvalues: l_pow_0 (copy)
    return v13 * l_pow_0(v11 / v14, 2) + v12;
end;
local function v20(v16, v17, v18, v19) --[[ Line: 24 ]] --[[ Name: outQuad ]]
    v16 = v16 / v19;
    return -v18 * v16 * (v16 - 2) + v17;
end;
local function v25(v21, v22, v23, v24) --[[ Line: 29 ]] --[[ Name: inOutQuad ]]
    -- upvalues: l_pow_0 (copy)
    v21 = v21 / v24 * 2;
    if v21 < 1 then
        return v23 / 2 * l_pow_0(v21, 2) + v22;
    else
        return -v23 / 2 * ((v21 - 1) * (v21 - 3) - 1) + v22;
    end;
end;
local function v34(v26, v27, v28, v29) --[[ Line: 38 ]] --[[ Name: outInQuad ]]
    -- upvalues: l_pow_0 (copy)
    if v26 < v29 / 2 then
        local v30 = v26 * 2;
        local v31 = v28 / 2;
        v30 = v30 / v29;
        return -v31 * v30 * (v30 - 2) + v27;
    else
        local v32 = v26 * 2 - v29;
        local v33 = v27 + v28 / 2;
        return v28 / 2 * l_pow_0(v32 / v29, 2) + v33;
    end;
end;
local function v39(v35, v36, v37, v38) --[[ Line: 46 ]] --[[ Name: inCubic ]]
    -- upvalues: l_pow_0 (copy)
    return v37 * l_pow_0(v35 / v38, 3) + v36;
end;
local function v44(v40, v41, v42, v43) --[[ Line: 51 ]] --[[ Name: outCubic ]]
    -- upvalues: l_pow_0 (copy)
    return v42 * (l_pow_0(v40 / v43 - 1, 3) + 1) + v41;
end;
local function v49(v45, v46, v47, v48) --[[ Line: 56 ]] --[[ Name: inOutCubic ]]
    v45 = v45 / v48 * 2;
    if v45 < 1 then
        return v47 / 2 * v45 * v45 * v45 + v46;
    else
        v45 = v45 - 2;
        return v47 / 2 * (v45 * v45 * v45 + 2) + v46;
    end;
end;
local function v57(v50, v51, v52, v53) --[[ Line: 66 ]] --[[ Name: outInCubic ]]
    -- upvalues: l_pow_0 (copy)
    if v50 < v53 / 2 then
        local v54 = v50 * 2;
        return v52 / 2 * (l_pow_0(v54 / v53 - 1, 3) + 1) + v51;
    else
        local v55 = v50 * 2 - v53;
        local v56 = v51 + v52 / 2;
        return v52 / 2 * l_pow_0(v55 / v53, 3) + v56;
    end;
end;
local function v62(v58, v59, v60, v61) --[[ Line: 74 ]] --[[ Name: inQuart ]]
    -- upvalues: l_pow_0 (copy)
    return v60 * l_pow_0(v58 / v61, 4) + v59;
end;
local function v67(v63, v64, v65, v66) --[[ Line: 79 ]] --[[ Name: outQuart ]]
    -- upvalues: l_pow_0 (copy)
    v63 = v63 / v66 - 1;
    return -v65 * (l_pow_0(v63, 4) - 1) + v64;
end;
local function v72(v68, v69, v70, v71) --[[ Line: 84 ]] --[[ Name: inOutQuart ]]
    -- upvalues: l_pow_0 (copy)
    v68 = v68 / v71 * 2;
    if v68 < 1 then
        return v70 / 2 * l_pow_0(v68, 4) + v69;
    else
        v68 = v68 - 2;
        return -v70 / 2 * (l_pow_0(v68, 4) - 2) + v69;
    end;
end;
local function v81(v73, v74, v75, v76) --[[ Line: 94 ]] --[[ Name: outInQuart ]]
    -- upvalues: l_pow_0 (copy)
    if v73 < v76 / 2 then
        local v77 = v73 * 2;
        local v78 = v75 / 2;
        v77 = v77 / v76 - 1;
        return -v78 * (l_pow_0(v77, 4) - 1) + v74;
    else
        local v79 = v73 * 2 - v76;
        local v80 = v74 + v75 / 2;
        return v75 / 2 * l_pow_0(v79 / v76, 4) + v80;
    end;
end;
local function v86(v82, v83, v84, v85) --[[ Line: 102 ]] --[[ Name: inQuint ]]
    -- upvalues: l_pow_0 (copy)
    return v84 * l_pow_0(v82 / v85, 5) + v83;
end;
local function v91(v87, v88, v89, v90) --[[ Line: 107 ]] --[[ Name: outQuint ]]
    -- upvalues: l_pow_0 (copy)
    return v89 * (l_pow_0(v87 / v90 - 1, 5) + 1) + v88;
end;
local function v96(v92, v93, v94, v95) --[[ Line: 112 ]] --[[ Name: inOutQuint ]]
    -- upvalues: l_pow_0 (copy)
    v92 = v92 / v95 * 2;
    if v92 < 1 then
        return v94 / 2 * l_pow_0(v92, 5) + v93;
    else
        v92 = v92 - 2;
        return v94 / 2 * (l_pow_0(v92, 5) + 2) + v93;
    end;
end;
local function v104(v97, v98, v99, v100) --[[ Line: 122 ]] --[[ Name: outInQuint ]]
    -- upvalues: l_pow_0 (copy)
    if v97 < v100 / 2 then
        local v101 = v97 * 2;
        return v99 / 2 * (l_pow_0(v101 / v100 - 1, 5) + 1) + v98;
    else
        local v102 = v97 * 2 - v100;
        local v103 = v98 + v99 / 2;
        return v99 / 2 * l_pow_0(v102 / v100, 5) + v103;
    end;
end;
local function v109(v105, v106, v107, v108) --[[ Line: 130 ]] --[[ Name: inSine ]]
    -- upvalues: l_cos_0 (copy)
    return -v107 * l_cos_0(v105 / v108 * 1.5707963267948966) + v107 + v106;
end;
local function v114(v110, v111, v112, v113) --[[ Line: 134 ]] --[[ Name: outSine ]]
    -- upvalues: l_sin_0 (copy)
    return v112 * l_sin_0(v110 / v113 * 1.5707963267948966) + v111;
end;
local function v119(v115, v116, v117, v118) --[[ Line: 138 ]] --[[ Name: inOutSine ]]
    -- upvalues: l_cos_0 (copy)
    return -v117 / 2 * (l_cos_0(3.141592653589793 * v115 / v118) - 1) + v116;
end;
local function v128(v120, v121, v122, v123) --[[ Line: 142 ]] --[[ Name: outInSine ]]
    -- upvalues: l_sin_0 (copy), l_cos_0 (copy)
    if v120 < v123 / 2 then
        local v124 = v120 * 2;
        return v122 / 2 * l_sin_0(v124 / v123 * 1.5707963267948966) + v121;
    else
        local v125 = v120 * 2 - v123;
        local v126 = v121 + v122 / 2;
        local v127 = v122 / 2;
        return -v127 * l_cos_0(v125 / v123 * 1.5707963267948966) + v127 + v126;
    end;
end;
local function v133(v129, v130, v131, v132) --[[ Line: 150 ]] --[[ Name: inExpo ]]
    -- upvalues: l_pow_0 (copy)
    if v129 == 0 then
        return v130;
    else
        return v131 * l_pow_0(2, 10 * (v129 / v132 - 1)) + v130 - v131 * 0.001;
    end;
end;
local function v138(v134, v135, v136, v137) --[[ Line: 158 ]] --[[ Name: outExpo ]]
    -- upvalues: l_pow_0 (copy)
    if v134 == v137 then
        return v135 + v136;
    else
        return v136 * 1.001 * (-l_pow_0(2, -10 * v134 / v137) + 1) + v135;
    end;
end;
local function v143(v139, v140, v141, v142) --[[ Line: 166 ]] --[[ Name: inOutExpo ]]
    -- upvalues: l_pow_0 (copy)
    if v139 == 0 then
        return v140;
    elseif v139 == v142 then
        return v140 + v141;
    else
        v139 = v139 / v142 * 2;
        if v139 < 1 then
            return v141 / 2 * l_pow_0(2, 10 * (v139 - 1)) + v140 - v141 * 5.0E-4;
        else
            v139 = v139 - 1;
            return v141 / 2 * 1.0005 * (-l_pow_0(2, -10 * v139) + 2) + v140;
        end;
    end;
end;
local function v153(v144, v145, v146, v147) --[[ Line: 178 ]] --[[ Name: outInExpo ]]
    -- upvalues: l_pow_0 (copy)
    if v144 < v147 / 2 then
        local v148 = v144 * 2;
        local v149 = v146 / 2;
        if v148 == v147 then
            return v145 + v149;
        else
            return v149 * 1.001 * (-l_pow_0(2, -10 * v148 / v147) + 1) + v145;
        end;
    else
        local v150 = v144 * 2 - v147;
        local v151 = v145 + v146 / 2;
        local v152 = v146 / 2;
        if v150 == 0 then
            return v151;
        else
            return v152 * l_pow_0(2, 10 * (v150 / v147 - 1)) + v151 - v152 * 0.001;
        end;
    end;
end;
local function v158(v154, v155, v156, v157) --[[ Line: 186 ]] --[[ Name: inCirc ]]
    -- upvalues: l_pow_0 (copy), l_sqrt_0 (copy)
    v154 = v154 / v157;
    return -v156 * (l_sqrt_0(1 - l_pow_0(v154, 2)) - 1) + v155;
end;
local function v163(v159, v160, v161, v162) --[[ Line: 191 ]] --[[ Name: outCirc ]]
    -- upvalues: l_pow_0 (copy), l_sqrt_0 (copy)
    return v161 * l_sqrt_0(1 - l_pow_0(v159 / v162 - 1, 2)) + v160;
end;
local function v168(v164, v165, v166, v167) --[[ Line: 196 ]] --[[ Name: inOutCirc ]]
    -- upvalues: l_sqrt_0 (copy)
    v164 = v164 / v167 * 2;
    if v164 < 1 then
        return -v166 / 2 * (l_sqrt_0(1 - v164 * v164) - 1) + v165;
    else
        v164 = v164 - 2;
        return v166 / 2 * (l_sqrt_0(1 - v164 * v164) + 1) + v165;
    end;
end;
local function v177(v169, v170, v171, v172) --[[ Line: 206 ]] --[[ Name: outInCirc ]]
    -- upvalues: l_pow_0 (copy), l_sqrt_0 (copy)
    if v169 < v172 / 2 then
        local v173 = v169 * 2;
        return v171 / 2 * l_sqrt_0(1 - l_pow_0(v173 / v172 - 1, 2)) + v170;
    else
        local v174 = v169 * 2 - v172;
        local v175 = v170 + v171 / 2;
        local v176 = v171 / 2;
        v174 = v174 / v172;
        return -v176 * (l_sqrt_0(1 - l_pow_0(v174, 2)) - 1) + v175;
    end;
end;
local function v185(v178, v179, v180, v181, v182, v183) --[[ Line: 214 ]] --[[ Name: inElastic ]]
    -- upvalues: l_abs_0 (copy), l_asin_0 (copy), l_pow_0 (copy), l_sin_0 (copy)
    if v178 == 0 then
        return v179;
    else
        v178 = v178 / v181;
        if v178 == 1 then
            return v179 + v180;
        else
            if not v183 then
                v183 = v181 * 0.3;
            end;
            local v184 = nil;
            if not v182 or v182 < l_abs_0(v180) then
                v182 = v180;
                v184 = v183 / 4;
            else
                v184 = v183 / 6.283185307179586 * l_asin_0(v180 / v182);
            end;
            v178 = v178 - 1;
            return -(v182 * l_pow_0(2, 10 * v178) * l_sin_0((v178 * v181 - v184) * 6.283185307179586 / v183)) + v179;
        end;
    end;
end;
local function v193(v186, v187, v188, v189, v190, v191) --[[ Line: 239 ]] --[[ Name: outElastic ]]
    -- upvalues: l_abs_0 (copy), l_asin_0 (copy), l_pow_0 (copy), l_sin_0 (copy)
    if v186 == 0 then
        return v187;
    else
        v186 = v186 / v189;
        if v186 == 1 then
            return v187 + v188;
        else
            if not v191 then
                v191 = v189 * 0.3;
            end;
            local v192 = nil;
            if not v190 or v190 < l_abs_0(v188) then
                v190 = v188;
                v192 = v191 / 4;
            else
                v192 = v191 / 6.283185307179586 * l_asin_0(v188 / v190);
            end;
            return v190 * l_pow_0(2, -10 * v186) * l_sin_0((v186 * v189 - v192) * 6.283185307179586 / v191) + v188 + v187;
        end;
    end;
end;
local function _(v194, v195, v196, v197, v198, v199) --[[ Line: 262 ]] --[[ Name: inOutElastic ]]
    -- upvalues: l_abs_0 (copy), l_asin_0 (copy), l_pow_0 (copy), l_sin_0 (copy)
    if v194 == 0 then
        return v195;
    else
        v194 = v194 / v197 * 2;
        if v194 == 2 then
            return v195 + v196;
        else
            if not v199 then
                v199 = v197 * 0.44999999999999996;
            end;
            if not v198 then
                v198 = 0;
            end;
            local v200 = nil;
            if not v198 or v198 < l_abs_0(v196) then
                v198 = v196;
                v200 = v199 / 4;
            else
                v200 = v199 / 6.283185307179586 * l_asin_0(v196 / v198);
            end;
            if v194 < 1 then
                v194 = v194 - 1;
                return -0.5 * (v198 * l_pow_0(2, 10 * v194) * l_sin_0((v194 * v197 - v200) * 6.283185307179586 / v199)) + v195;
            else
                v194 = v194 - 1;
                return v198 * l_pow_0(2, -10 * v194) * l_sin_0((v194 * v197 - v200) * 6.283185307179586 / v199) * 0.5 + v196 + v195;
            end;
        end;
    end;
end;
local function _(v202, v203, v204, v205, v206, v207) --[[ Line: 292 ]] --[[ Name: outInElastic ]]
    -- upvalues: v193 (copy), v185 (copy)
    if v202 < v205 / 2 then
        return (v193(v202 * 2, v203, v204 / 2, v205, v206, v207));
    else
        return (v185(v202 * 2 - v205, v203 + v204 / 2, v204 / 2, v205, v206, v207));
    end;
end;
local function v214(v209, v210, v211, v212, v213) --[[ Line: 300 ]] --[[ Name: inBack ]]
    if not v213 then
        v213 = 1.70158;
    end;
    v209 = v209 / v212;
    return v211 * v209 * v209 * ((v213 + 1) * v209 - v213) + v210;
end;
local function v220(v215, v216, v217, v218, v219) --[[ Line: 306 ]] --[[ Name: outBack ]]
    if not v219 then
        v219 = 1.70158;
    end;
    v215 = v215 / v218 - 1;
    return v217 * (v215 * v215 * ((v219 + 1) * v215 + v219) + 1) + v216;
end;
local function v226(v221, v222, v223, v224, v225) --[[ Line: 312 ]] --[[ Name: inOutBack ]]
    if not v225 then
        v225 = 1.70158;
    end;
    v225 = v225 * 1.525;
    v221 = v221 / v224 * 2;
    if v221 < 1 then
        return v223 / 2 * (v221 * v221 * ((v225 + 1) * v221 - v225)) + v222;
    else
        v221 = v221 - 2;
        return v223 / 2 * (v221 * v221 * ((v225 + 1) * v221 + v225) + 2) + v222;
    end;
end;
local function v239(v227, v228, v229, v230, v231) --[[ Line: 324 ]] --[[ Name: outInBack ]]
    if v227 < v230 / 2 then
        local v232 = v227 * 2;
        local v233 = v229 / 2;
        local v234 = v231 or 1.70158;
        v232 = v232 / v230 - 1;
        return v233 * (v232 * v232 * ((v234 + 1) * v232 + v234) + 1) + v228;
    else
        local v235 = v227 * 2 - v230;
        local v236 = v228 + v229 / 2;
        local v237 = v229 / 2;
        local v238 = v231 or 1.70158;
        v235 = v235 / v230;
        return v237 * v235 * v235 * ((v238 + 1) * v235 - v238) + v236;
    end;
end;
local function v244(v240, v241, v242, v243) --[[ Line: 332 ]] --[[ Name: outBounce ]]
    v240 = v240 / v243;
    if v240 < 0.36363636363636365 then
        return v242 * (7.5625 * v240 * v240) + v241;
    elseif v240 < 0.7272727272727273 then
        v240 = v240 - 0.5454545454545454;
        return v242 * (7.5625 * v240 * v240 + 0.75) + v241;
    elseif v240 < 0.9090909090909091 then
        v240 = v240 - 0.8181818181818182;
        return v242 * (7.5625 * v240 * v240 + 0.9375) + v241;
    else
        v240 = v240 - 0.9545454545454546;
        return v242 * (7.5625 * v240 * v240 + 0.984375) + v241;
    end;
end;
local function _(v245, v246, v247, v248) --[[ Line: 348 ]] --[[ Name: inBounce ]]
    -- upvalues: v244 (copy)
    return v247 - v244(v248 - v245, 0, v247, v248) + v246;
end;
local function _(v250, v251, v252, v253) --[[ Line: 352 ]] --[[ Name: inOutBounce ]]
    -- upvalues: v244 (copy)
    if v250 < v253 / 2 then
        local v254 = v250 * 2;
        return (v252 - v244(v253 - v254, 0, v252, v253) + 0) * 0.5 + v251;
    else
        return v244(v250 * 2 - v253, 0, v252, v253) * 0.5 + v252 * 0.5 + v251;
    end;
end;
local function _(v256, v257, v258, v259) --[[ Line: 360 ]] --[[ Name: outInBounce ]]
    -- upvalues: v244 (copy)
    if v256 < v259 / 2 then
        return (v244(v256 * 2, v257, v258 / 2, v259));
    else
        local v260 = v256 * 2 - v259;
        local v261 = v257 + v258 / 2;
        local v262 = v258 / 2;
        return v262 - v244(v259 - v260, 0, v262, v259) + v261;
    end;
end;
return {
    linear = v10, 
    inQuad = v15, 
    outQuad = v20, 
    inOutQuad = v25, 
    outInQuad = v34, 
    inCubic = v39, 
    outCubic = v44, 
    inOutCubic = v49, 
    outInCubic = v57, 
    inQuart = v62, 
    outQuart = v67, 
    inOutQuart = v72, 
    outInQuart = v81, 
    inQuint = v86, 
    outQuint = v91, 
    inOutQuint = v96, 
    outInQuint = v104, 
    inSine = v109, 
    outSine = v114, 
    inOutSine = v119, 
    outInSine = v128, 
    inExpo = v133, 
    outExpo = v138, 
    inOutExpo = v143, 
    outInExpo = v153, 
    inCirc = v158, 
    outCirc = v163, 
    inOutCirc = v168, 
    outInCirc = v177, 
    inElastic = v185, 
    outElastic = v193, 
    inBack = v214, 
    outBack = v220, 
    inOutBack = v226, 
    outInBack = v239
};