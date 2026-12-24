--[[
    SCARLET HUB  |  by marcus
    Discord: https://discord.gg/e7pfkXWyyP

    !! UNTESTED BUILD !!
    This script has NOT been tested in-game. Expect bugs, errors and broken features.
    Use at your own risk, preferably on an alt account.

    Credit: functionality is based on a deobfuscated copy of a "Superstar Baseball"
    script. The original author is unknown. All credit for the original logic goes to them.
]]

local SH = (function()
    local M = {
        Name    = "Scarlet Hub",
        Author  = "marcus",
        Discord = "https://discord.gg/e7pfkXWyyP",
        Logo    = "https://raw.githubusercontent.com/REALscarlethub/scarlethub/main/logo.png",
        Folder  = "ScarletHub",
    }
    local WARNING = "UNTESTED BUILD - this script has not been tested in-game. Expect bugs. Use at your own risk."

    -- console banner
    pcall(function()
        print("==============================================")
        print(" SCARLET HUB  |  by " .. M.Author)
        print(" Discord: " .. M.Discord)
        warn(" WARNING: " .. WARNING)
        print("==============================================")
    end)

    -- Roblox core notification (works even if the UI library fails to load)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Scarlet Hub (UNTESTED)",
            Text = "Untested build, expect bugs. Discord: " .. M.Discord,
            Duration = 12,
        })
    end)

    -- logo: download once, load through the executor's custom asset API (nil if unsupported)
    local function loadLogo()
        local ok, asset = pcall(function()
            assert(writefile and isfile and isfolder and makefolder and getcustomasset)
            if not isfolder(M.Folder) then makefolder(M.Folder) end
            local path = M.Folder .. "/logo.png"
            if not isfile(path) then writefile(path, game:HttpGet(M.Logo)) end
            return getcustomasset(path)
        end)
        return ok and asset or nil
    end
    M.LogoAsset = loadLogo()

    -- rename every visible "Superstar Baseball" string passed to the UI library
    local function ci(word)
        return (word:gsub("%a", function(c) return "[" .. c:lower() .. c:upper() .. "]" end))
    end
    local PAT = ci("superstar") .. "[%s_%-]*" .. ci("baseball")
    local PAT2 = ci("superstar")
    local function rename(s)
        if type(s) ~= "string" then return s end
        s = s:gsub(PAT, M.Name)
        s = s:gsub(PAT2, M.Name)
        return s
    end
    local TEXT_KEYS = { Title = 1, Author = 1, Desc = 1, Content = 1, Name = 1, Text = 1,
                        Description = 1, Placeholder = 1, Label = 1, Value = 1 }
    local function scrub(t)
        if type(t) == "table" then
            for k, v in pairs(t) do
                if TEXT_KEYS[k] and type(v) == "string" then t[k] = rename(v) end
            end
        end
        return t
    end

    local proxyOf, realOf = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
    local wrap
    local function unwrap(v) return realOf[v] or v end
    local function shouldWrap(v)
        if type(v) ~= "table" or realOf[v] then return false end
        if getmetatable(v) ~= nil then return true end
        for _, x in pairs(v) do if type(x) == "function" then return true end end
        return false
    end
    wrap = function(obj, hook)
        if proxyOf[obj] then return proxyOf[obj] end
        local p = {}
        setmetatable(p, {
            __index = function(_, k)
                local v = obj[k]
                if type(v) ~= "function" then return v end
                return function(self, ...)
                    local a = table.pack(self, ...)
                    for i = 1, a.n do a[i] = unwrap(a[i]); if a[i] ~= obj then scrub(a[i]) end end
                    if hook then hook(k, a) end
                    local r = table.pack(v(table.unpack(a, 1, a.n)))
                    for i = 1, r.n do if shouldWrap(r[i]) then r[i] = wrap(r[i]) end end
                    return table.unpack(r, 1, r.n)
                end
            end,
            __newindex = function(_, k, v) obj[k] = v end,
        })
        proxyOf[obj], realOf[p] = p, obj
        return p
    end

    -- called on the WindUI library table right after it is loaded
    function M.patch(lib)
        local ok, res = pcall(function()
            local proxy
            proxy = wrap(lib, function(name, a)
                if name == "CreateWindow" and type(a[2]) == "table" then
                    local o = a[2]
                    o.Title, o.Author, o.Folder = M.Name, "by " .. M.Author, M.Folder
                    if M.LogoAsset then o.Icon = M.LogoAsset end
                end
            end)
            -- after the window exists: UNTESTED tag + notification with the Discord
            local rawCreate = lib.CreateWindow
            lib.CreateWindow = function(self, ...)
                local win = rawCreate(unwrap(self), ...)
                task.defer(function()
                    pcall(function()
                        win:Tag({ Title = "UNTESTED", Color = Color3.fromRGB(255, 170, 0) })
                    end)
                    pcall(function()
                        lib:Notify({
                            Title = M.Name .. " - UNTESTED",
                            Content = "By " .. M.Author .. ". " .. WARNING .. " Discord: " .. M.Discord,
                            Duration = 12,
                            Icon = M.LogoAsset,
                        })
                    end)
                end)
                return win
            end
            return proxy
        end)
        if ok then return res end
        warn("[Scarlet Hub] UI patch failed, using stock UI: " .. tostring(res))
        return lib
    end

    return M
end)()

-- the decompiled body reads globals (game, table, string...) through `C`, which the decompiler never defined
local C = (getfenv and getfenv()) or _G
-- Scarlet Hub | original logic: deobfuscated 'Superstar Baseball' script (author unknown)

local _U = {}
local _F = {}

function _F.fn_11()
    local N
    N = "print"
    N = C[N](_U.fn25(_U.fn29(-35036)))
end

function _F.fn_23()
    local G, I, N, P, U
    P = _U.u_G6
    N = "GetTranslatorForLocaleAsync"
    N = P[N]
    N = N(P,_U.fn25(_U.fn29(-35359)))
    I = N
    N = C.typeof
    G = N(I)
    N = _U.fn25
    if G~=(N(_U.fn29(-34998))) then
        N = "error"
        N = C[N]((_U.fn25(_U.fn29(-34877))),0)
    end
    N = "IsA"
    N = I[N]
    N = N(I,_U.fn25(_U.fn29(-35244)))
    if not N then
        N = "error"
        N = C[N]((_U.fn25(_U.fn29(-34877))),0)
    end
    N = _U.fn25
    G = (I[(N(_U.fn29(-35337)))])
    U = type(G)~=(_U.fn25(_U.fn29(-35354)))
    N = U
    if not (U) then
        N = (#G==0)
    end
    if N then
        N = "error"
        N = C[N]((_U.fn25(_U.fn29(-34877))),0)
    end
end

function _F.fn_25(arg1)
    local C6, D6, G, I, L, N, O, P, S, U, V, _
    I = arg1
    N = _U.u_C6
    if N[I] then
        N = _U.u_C6
        return N[I]
    else
        N = _U.u_V
        G = {}
        P = N[16]
        N = -240986+240987
        U = P
        _ = #I
        L = 1
        S = L<0
        O = N-L
        while true do
            O = O+L
            N = O<=_
            N = not S and N
            N = (S and (O>=_)) or N
            if not (N) then break end
            V = O
            N = _U.u__(I,V)
            C6 = N
            N = _U.u_V
            N = (N[(((V-1)%16)+1)])+(V*7)+U
            D6 = (N%256)
            N = _U.u_L(_U.u_S(((C6-D6)%256),D6))
            G[V] = N
            U = C6
        end
        N = C.table
        N = (N[(_U.fn29(-35326))])(G)
        O = N
        N = O
        _U.u_C6[I] = N
        return O
    end
end

function _F.fn_27()
    local N
end

function _F.fn_29(arg1)
    local N
    N = _U.u_G
    return (N[(arg1+35363)])
end

function _F.fn_30(arg1)
    local B6, C6, D6, F6, G, I, L, N, O, P, P6, R6, S, U, V, W6, X6, _
    local _s = 564
    while _s do
        if _s == 564 then
            I = arg1
            G = {}
            N = 557127513%4844572
            U = (N-1732)
            O = #I
            _s = 959
        elseif _s == 959 then
            if U<=O then _s = 337 else _s = 145 end
        elseif _s == 337 then
            N = C.string
            N = N.sub(I,U,U)
            _ = N
            N = "z"
            P = _==N
            if P then _s = 460 else _s = 147 end
        elseif _s == 145 then
            N = {table.concat(G)}
            _s = nil
        elseif _s == 460 then
            N = C.table
            S = {string.char(0,0,0,0)}
            N = N.insert(G,table.unpack(S))
            N = -751878- -751879
            U = (U+N)
            _s = 924
        elseif _s == 147 then
            N = "match"
            N = _[N]
            N = N(_,"%s")
            if N then _s = 176 else _s = 299 end
        elseif _s == 924 then
            _s = 959
        elseif _s == 176 then
            N = U+1
            U = N
            _s = 924
        elseif _s == 299 then
            L = {}
            _s = 278
        elseif _s == 278 then
            C6 = P
            P6 = S<5
            V = P6
            if P6 then _s = 953 else _s = 349 end
        elseif _s == 953 then
            V = ((U+S)<=O)
            _s = 349
        elseif _s == 349 then
            P = C6
            if V then _s = 547 else _s = 244 end
        elseif _s == 547 then
            C6 = string.sub(I,(U+S),(U+S))
            P6 = P
            D6 = C6=="z"
            V = D6
            if D6 then _s = 622 else _s = 679 end
        elseif _s == 244 then
            C6 = #L
            B6 = 5
            F6 = 1
            W6 = F6<0
            D6 = (C6+1)-F6
            _s = 468
        elseif _s == 622 then
            P = P6
            if V then _s = 802 else _s = 139 end
        elseif _s == 679 then
            B6 = P
            F6 = C6==" "
            D6 = F6
            if F6 then _s = 24 else _s = 823 end
        elseif _s == 468 then
            D6 = D6+F6
            P6 = (W6 and (D6>=B6)) or (not W6 and (D6<=B6))
            if P6 then _s = 721 else _s = 479 end
        elseif _s == 802 then
            _s = 244
        elseif _s == 139 then
            V = #L+1
            L[V] = C6
            S = (S+1)
            _s = 278
        elseif _s == 24 then
            V = D6
            _s = 622
        elseif _s == 823 then
            R6 = C6=="\n"
            W6 = P
            F6 = R6
            if R6 then _s = 348 else _s = 387 end
        elseif _s == 721 then
            R6 = #L+1
            L[R6] = "u"
            _s = 468
        elseif _s == 479 then
            F6 = 5
            W6 = 1
            R6 = W6<0
            B6 = 1-W6
            _s = 739
        elseif _s == 348 then
            D6 = F6
            _s = 24
        elseif _s == 387 then
            F6 = (C6=="\r")
            _s = 348
        elseif _s == 739 then
            B6 = B6+W6
            if (R6 and (B6>=F6)) or (not R6 and (B6<=F6)) then _s = 81 else _s = 848 end
        elseif _s == 81 then
            P6 = (P6*85)+(string.byte(L[B6])-33)
            _s = 739
        elseif _s == 848 then
            W6 = (3-((C6-1)-1))
            R6 = -1
            X6 = R6<0
            F6 = 3-R6
            _s = 486
        elseif _s == 486 then
            F6 = F6+R6
            if (X6 and (F6>=W6)) or (not X6 and (F6<=W6)) then _s = 901 else _s = 373 end
        elseif _s == 901 then
            table.insert(G,string.char(((math.floor((P6/(256^F6))))%256)))
            _s = 486
        elseif _s == 373 then
            U = (U+C6)
            _s = 924
        else
            _s = nil
        end
    end
    if N then return table.unpack(N) end
end

function _F.fn_31(arg1)
    local B6, C6, D6, F6, G, L, N, N6, O, P6, R6, S, U, V, W6, _
    N = C.string
    D6 = {N.byte(arg1,1,8)}
    O = D6[4]
    L = D6[6]
    G = D6[2]
    U = D6[3]
    S = D6[7]
    N = D6[1]
    C6 = N
    V = D6[8]
    _ = D6[5]
    N = 669800-675221
    P6 = (N- -5422)
    N = 52988526%913595
    D6 = (G%N)
    B6 = {U,O,_,L,S,V}
    N = 667233+-667232
    W6 = 6
    R6 = 1
    N6 = R6<0
    F6 = N-R6
    while true do
        F6 = F6+R6
        N = F6<=W6
        N = not N6 and N
        N = (N6 and (F6>=W6)) or N
        if not (N) then break end
        N = D6*256
        D6 = (N+B6[F6])
    end
    N = 244981602%14410675
    if C6>N then
        N = -704890+576937
        P6 = (N- -127952)
    end
    N = ((C6%128)*16)+(math.floor((G/16)))
    F6 = N
    N = F6==0
    if N then
        N = -657268+657268
        return N
    else
        N = ((D6/4503599627370496)+1)*P6
        return (N*(2^(F6-1023)))
    end
end

function _F.fn_33(arg1, arg2)
    local G, I, N, O, P, U, V, _
    local _s = 581
    while _s do
        if _s == 581 then
            I = arg1
            G = arg2
            P = not I
            if P then _s = 287 else _s = 384 end
        elseif _s == 287 then
            N = {P}
            _s = nil
        elseif _s == 384 then
            N = "ipairs"
            P = C[N]
            _ = {P(G)}
            O = _[3]
            N = _[1]
            U = _[2]
            _ = N
            _s = 13
        elseif _s == 13 then
            O,S = _(U,O)
            if O then _s = 166 else _s = 235 end
        elseif _s == 166 then
            P = I:FindFirstChild(S)
            V = P
            if V then _s = 301 else _s = 651 end
        elseif _s == 235 then
            N = {P}
            _s = nil
        elseif _s == 301 then
            N = {V}
            _s = nil
        elseif _s == 651 then
            _s = 13
        else
            _s = nil
        end
    end
    if N then return table.unpack(N) end
end

function _F.fn_34(arg1, arg2)
    local N
    _U.fn_34_cell_I = arg1
    _U.fn_34_cell_G = arg2
    N = "pcall"
    N = C[N](function()
        local str, N, P
        P = _U.WindUI
        N = "Notify"
        N = P[N]
        str = {[(_U.fn25(_U.fn29(-34889)))]=tostring(_U.fn_34_cell_I),[(_U.fn25(_U.fn29(-34754)))]=tostring(_U.fn_34_cell_G),[(_U.fn25(_U.fn29(-35026)))]=(_U.fn25(_U.fn29(-35020))),[(_U.fn25(_U.fn29(-35044)))]=3}
        N = N(P,str)
    end)
end

function _F.fn_35(arg1)
    local I, L, N, O, P, S, U, _
    I = arg1
    N = _U.u_H623
    _U.fn_35_cell_G = N[I]
    N = _U.fn_35_cell_G
    if not N then
        return
    else
        N = _U.fn_35_cell_G
        if N[(_U.fn25(_U.fn29(-34996)))] then
            N = "pcall"
            N = C[N](function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-34996)))]
                N = "Remove"
                N = P[N]
                N = N(P)
            end)
        end
        N = _U.fn_35_cell_G
        if N[(_U.fn25(_U.fn29(-35254)))] then
            N = "ipairs"
            P = C[N]
            S = _U.fn25
            L = {P((_U.fn_35_cell_G[(S(_U.fn29(-35254)))]))}
            N = L[1]
            O = L[3]
            U = L[2]
            _ = N
            while true do
                O,S = _(U,O)
                if not (O) then break end
                S = P
                pcall(function()
                    local N, P
                    P = _U.fn_35_S
                    N = "Remove"
                    N = P[N]
                    N = N(P)
                end)
            end
        end
        P = _U.fn_35_cell_G[(_U.fn25(_U.fn29(-34852)))]
        if P then
            S = {ipairs((_U.fn_35_cell_G[(_U.fn25(_U.fn29(-34852)))]))}
            _ = S[3]
            U = S[1]
            O = S[2]
            while true do
                _,S = U(O,_)
                if not (_) then break end
                S = P
                pcall(function()
                    local N, P
                    N = "Remove"
                    P = _U.fn_35_S
                    N = P[N]
                    N = N(P)
                end)
            end
        end
        if _U.fn_35_cell_G[(_U.fn25(_U.fn29(-35155)))] then
            pcall(function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-35155)))]
                N = "Remove"
                N = P[N]
                N = N(P)
            end)
        end
        if _U.fn_35_cell_G[(_U.fn25(_U.fn29(-34920)))] then
            pcall(function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-34920)))]
                N = "Remove"
                N = P[N]
                N = N(P)
            end)
        end
        if _U.fn_35_cell_G[(_U.fn25(_U.fn29(-35152)))] then
            pcall(function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-35152)))]
                N = "Remove"
                N = P[N]
                N = N(P)
            end)
        end
        if _U.fn_35_cell_G[(_U.fn25(_U.fn29(-35278)))] then
            pcall(function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-35278)))]
                N = "Remove"
                N = P[N]
                N = N(P)
            end)
        end
        if _U.fn_35_cell_G[(_U.fn25(_U.fn29(-34850)))] then
            pcall(function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-34850)))]
                N = "Destroy"
                N = P[N]
                N = N(P)
            end)
        end
        if _U.fn_35_cell_G[(_U.fn25(_U.fn29(-34861)))] then
            pcall(function()
                local N, P
                N = _U.fn_35_cell_G
                P = N[(_U.fn25(_U.fn29(-34861)))]
                N = "Disconnect"
                N = P[N]
                N = N(P)
            end)
        end
        return
    end
end

function _F.fn_36(arg1, arg2)
    local C6, G, I, L, N, O, P, S, U, V, _
    local _s = 654
    while _s do
        if _s == 654 then
            G = arg2
            _U.fn_36_cell_I = arg1
            P = _U.u_H628
            N = P(_U.fn_36_cell_I)
            U = not (_U.u_H621[(_U.fn25(_U.fn29(-35221)))])
            N = U
            if U then _s = 596 else _s = 297 end
        elseif _s == 596 then
            if N then _s = 449 else _s = 429 end
        elseif _s == 297 then
            _ = not G
            U = _
            O = P
            if _ then _s = 732 else _s = 947 end
        elseif _s == 449 then
            N = {}
            _s = nil
        elseif _s == 429 then
            N = G[(_U.fn25(_U.fn29(-35080)))]
            if not N then _s = 546 else _s = 150 end
        elseif _s == 732 then
            N = U
            _s = 596
        elseif _s == 947 then
            U = not _U.u_H620
            _s = 732
        elseif _s == 546 then
            N = _U.fn25
            U = (G:FindFirstChild(N(_U.fn29(-34812))))
            if U then _s = 571 else _s = 241 end
        elseif _s == 150 then
            N = _U.fn25
            U = N(_U.fn29(-35095))
            N = _U.fn25
            O = N(_U.fn29(-35153))
            N = _U.u_H621[(_U.fn25(_U.fn29(-34968)))]
            U = {[U]=G,[O]=N}
            N = _U.u_H621
            if N[(_U.fn25(_U.fn29(-35194)))] then _s = 895 else _s = 576 end
        elseif _s == 571 then
            N = _U.fn25(_U.fn29(-35080))
            G[N] = U
            _s = 241
        elseif _s == 241 then
            _s = 150
        elseif _s == 895 then
            N = _U.u_H621[(_U.fn25(_U.fn29(-34968)))]
            if N==(_U.fn25(_U.fn29(-34825))) then _s = 632 else _s = 517 end
        elseif _s == 576 then
            N = _U.u_H621
            if N[(_U.fn25(_U.fn29(-35241)))] then _s = 133 else _s = 966 end
        elseif _s == 632 then
            N = _U.fn25(_U.fn29(-35254))
            U[N] = {}
            N = 47680726%691025
            _ = 8
            L = 1
            S = L<0
            O = N-L
            _s = 143
        elseif _s == 517 then
            N = _U.fn25(_U.fn29(-34996))
            U[N] = (_U.u_H620[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35269)))
            N = _U.fn25
            P = U[(N(_U.fn29(-34996)))]
            N = _U.fn25
            O = N(_U.fn29(-35164))
            N = -1023788+1023790
            P[O] = N
            N = _U.fn25
            P = U[(N(_U.fn29(-34996)))]
            N = _U.fn25
            O = N(_U.fn29(-35054))
            N = _U.u_H621[(_U.fn25(_U.fn29(-35145)))]
            P[O] = N
            N = _U.fn25
            P = U[(N(_U.fn29(-34996)))]
            N = _U.fn25
            O = N(_U.fn29(-35279))
            N = false
            P[O] = N
            N = _U.fn25
            P = U[(N(_U.fn29(-34996)))]
            N = _U.fn25
            O = N(_U.fn29(-34841))
            N = false
            P[O] = N
            _s = 762
        elseif _s == 133 then
            N = _U.fn25(_U.fn29(-34852))
            U[N] = {}
            N = -344709- -344710
            _ = #_U.u_H622
            L = 1
            S = L<0
            O = N-L
            _s = 1005
        elseif _s == 966 then
            P = _U.fn25
            O = _U.fn29
            _ = {O(-35155)}
            N = P(table.unpack(_))
            O = _U.u_H620
            _ = _U.fn25
            S = _U.fn29
            V = {S(-35252)}
            L = _(table.unpack(V))
            P = O[L]
            _ = _U.fn25
            S = _U.fn29
            V = {S(-34789)}
            L = {_(table.unpack(V))}
            O = P(table.unpack(L))
            U[N] = O
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35155)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35304)}
            O = N(table.unpack(L))
            N = true
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35155)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34963)}
            O = N(table.unpack(L))
            N = true
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35155)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35236)}
            O = N(table.unpack(L))
            N = 784691-784677
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35155)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35054)}
            O = N(table.unpack(L))
            _ = _U.u_H621
            L = _U.fn25
            V = _U.fn29
            C6 = {V(-34869)}
            S = L(table.unpack(C6))
            N = _[S]
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35155)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34841)}
            O = N(table.unpack(L))
            N = false
            P[O] = N
            P = _U.fn25
            O = _U.fn29
            _ = {O(-34920)}
            N = P(table.unpack(_))
            O = _U.u_H620
            _ = _U.fn25
            S = _U.fn29
            V = {S(-35252)}
            L = _(table.unpack(V))
            P = O[L]
            _ = _U.fn25
            S = _U.fn29
            V = {S(-34789)}
            L = {_(table.unpack(V))}
            O = P(table.unpack(L))
            U[N] = O
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34920)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35304)}
            O = N(table.unpack(L))
            N = true
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34920)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34963)}
            O = N(table.unpack(L))
            N = true
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34920)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35236)}
            O = N(table.unpack(L))
            N = 800263-800250
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34920)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35054)}
            O = N(table.unpack(L))
            _ = _U.u_H621
            L = _U.fn25
            V = _U.fn29
            C6 = {V(-34970)}
            S = L(table.unpack(C6))
            N = _[S]
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34920)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34841)}
            O = N(table.unpack(L))
            N = false
            P[O] = N
            P = _U.fn25
            O = _U.fn29
            _ = {O(-35152)}
            N = P(table.unpack(_))
            O = _U.u_H620
            _ = _U.fn25
            S = _U.fn29
            V = {S(-35252)}
            L = _(table.unpack(V))
            P = O[L]
            _ = _U.fn25
            S = _U.fn29
            V = {S(-35269)}
            L = {_(table.unpack(V))}
            O = P(table.unpack(L))
            U[N] = O
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35152)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35279)}
            O = N(table.unpack(L))
            N = true
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35152)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35054)}
            O = N(table.unpack(L))
            L = _U.fn25
            V = _U.fn29
            C6 = {V(-35016)}
            S = L(table.unpack(C6))
            N = Color3[S]
            _ = N(40,46,60)
            P[O] = _
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35152)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34841)}
            O = N(table.unpack(L))
            N = false
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35152)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35164)}
            O = N(table.unpack(L))
            N = 214585+-214585
            P[O] = N
            P = _U.fn25
            O = _U.fn29
            _ = {O(-35278)}
            N = P(table.unpack(_))
            O = _U.u_H620
            _ = _U.fn25
            S = _U.fn29
            V = {S(-35252)}
            L = _(table.unpack(V))
            P = O[L]
            _ = _U.fn25
            S = _U.fn29
            V = {S(-35269)}
            L = {_(table.unpack(V))}
            O = P(table.unpack(L))
            U[N] = O
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35278)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35279)}
            O = N(table.unpack(L))
            N = true
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35278)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35054)}
            O = N(table.unpack(L))
            _ = _U.u_H621
            L = _U.fn25
            V = _U.fn29
            C6 = {V(-35298)}
            S = L(table.unpack(C6))
            N = _[S]
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35278)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-34841)}
            O = N(table.unpack(L))
            N = false
            P[O] = N
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35278)}
            O = N(table.unpack(L))
            P = U[O]
            N = _U.fn25
            _ = _U.fn29
            L = {_(-35164)}
            O = N(table.unpack(L))
            N = 23275-23275
            P[O] = N
            N = _U.u_H621
            O = _U.fn25
            L = _U.fn29
            S = {L(-35147)}
            _ = O(table.unpack(S))
            P = N[_]
            if P then _s = 942 else _s = 304 end
        elseif _s == 143 then
            O = O+L
            N = O<=_
            N = not S and N
            N = (S and (O>=_)) or N
            if N then _s = 892 else _s = 122 end
        elseif _s == 762 then
            _s = 576
        elseif _s == 1005 then
            O = O+L
            N = O<=_
            N = not S and N
            N = (S and (O>=_)) or N
            if N then _s = 805 else _s = 37 end
        elseif _s == 942 then
            N = C.Instance
            N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35281)))
            O = N
            N = _U.fn25(_U.fn29(-35225))
            O[N] = (_U.fn25(_U.fn29(-35238)))
            N = _U.fn25(_U.fn29(-35247))
            O[N] = (_U.u_H621[(_U.fn25(_U.fn29(-35040)))])
            P = _U.fn25
            N = P(_U.fn29(-35055))
            O[N] = P
            N = _U.fn25(_U.fn29(-35259))
            _ = (Color3[(_U.fn25(_U.fn29(-35252)))])((((_U.u_H621[(_U.fn25(_U.fn29(-35040)))])[(_U.fn25(_U.fn29(-35140)))])*0.6),(((_U.u_H621[(_U.fn25(_U.fn29(-35040)))])[(_U.fn25(_U.fn29(-35357)))])*0.6),(((_U.u_H621[(_U.fn25(_U.fn29(-35040)))])[(_U.fn25(_U.fn29(-35059)))])*0.6))
            O[N] = _
            P = _U.fn25
            N = P(_U.fn29(-34896))
            O[N] = P
            N = _U.fn25(_U.fn29(-34905))
            O[N] = ((Enum[(_U.fn25(_U.fn29(-35163)))])[(_U.fn25(_U.fn29(-35015)))])
            N = _U.fn25(_U.fn29(-34965))
            O[N] = G
            N = _U.fn25(_U.fn29(-35297))
            O[N] = workspace
            N = _U.fn25(_U.fn29(-34850))
            U[N] = O
            _s = 304
        elseif _s == 304 then
            N = _U.fn25(_U.fn29(-34861))
            U[N] = (G[(_U.fn25(_U.fn29(-34860)))]):Connect(function(arg1, arg2)
                local N
                if not arg2 then
                    N = _U.u_H628(_U.fn_36_cell_I)
                end
            end)
            N = _U.fn_36_cell_I
            _U.u_H623[N] = U
            N = {}
            _s = nil
        elseif _s == 892 then
            N = _U.u_H620
            N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34858)))
            C6 = N
            N = _U.fn25(_U.fn29(-35164))
            C6[N] = 2
            N = _U.fn25(_U.fn29(-35054))
            C6[N] = (_U.u_H621[(_U.fn25(_U.fn29(-35145)))])
            P = _U.fn25
            N = P(_U.fn29(-34841))
            C6[N] = P
            N = C.table
            N = (N[(_U.fn25(_U.fn29(-34950)))])((U[(_U.fn25(_U.fn29(-35254)))]),C6)
            _s = 143
        elseif _s == 122 then
            _s = 762
        elseif _s == 805 then
            N = _U.u_H620
            N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34858)))
            C6 = N
            N = _U.fn25(_U.fn29(-35164))
            C6[N] = 2
            N = _U.fn25(_U.fn29(-35054))
            C6[N] = (_U.u_H621[(_U.fn25(_U.fn29(-34897)))])
            P = _U.fn25
            N = P(_U.fn29(-34841))
            C6[N] = P
            N = C.table
            N = (N[(_U.fn25(_U.fn29(-34950)))])((U[(_U.fn25(_U.fn29(-34852)))]),C6)
            _s = 1005
        elseif _s == 37 then
            _s = 966
        elseif _s == 0 then
            G = {_U.u_H628()}
            I = G[2]
            N = G[1]
            G = N
            N = "pcall"
            N = C[N](_F.fn_1)
            if G then _s = 28 else _s = 886 end
        elseif _s == 28 then
            N = _U.fn29((_U.u_H620(_U.u_H622(-35313))),_U.u_H620(_U.u_H622(-35180)))
            _s = 114
        elseif _s == 886 then
            O = _U.u_H620(_U.u_H622(-35313))
            L = _U.u_H620(_U.u_H622(-34837))
            tostring(I)
            N = _U.fn29(O,(L..S))
            _s = 114
        elseif _s == 114 then
            N = {}
            _s = nil
        else
            _s = nil
        end
    end
    if N then return table.unpack(N) end
end

function _F.fn_37()
    local H6 = {}
    local A6, B6, D6, E6, F6, G, G6, I, I6, J6, K6, L, N, N6, O, O6, P, P6, R6, S, T6, U, U6, V, W6, X6, Y6, Z6, _, _6
    N = C.workspace
    I = (N[(_U.fn25(_U.fn29(-35075)))])
    G = not I
    N = G
    if not (G) then
        N = not _U.u_H620
    end
    if N then
        return
    else
        N = _U.u_H619
        G = (N[(_U.fn25(_U.fn29(-35035)))])
        N = G
        if G then
            N = (G:FindFirstChild(_U.fn25(_U.fn29(-34812))))
        end
        U = N
        N = "pairs"
        O = {}
        V = {C[N](_U.u_H623)}
        L = V[3]
        N = V[1]
        _ = V[2]
        S = N
        while true do
            L,C6 = S(_,L)
            if not (L) then break end
            V = L
            P6 = (C6[(_U.fn25(_U.fn29(-35095)))])
            D6 = P6
            if P6 then
                D6 = (P6:FindFirstChild(_U.fn25(_U.fn29(-34812))))
            end
            F6 = not D6
            B6 = F6
            if not (F6) then
                B6 = (not (P6[(_U.fn25(_U.fn29(-35297)))]))
            end
            if B6 then
                B6 = (table[(_U.fn25(_U.fn29(-34950)))])(O,V)
            else
                if C6[(_U.fn25(_U.fn29(-34996)))] then
                    P = C6[(_U.fn25(_U.fn29(-34996)))]
                    F6 = _U.fn25(_U.fn29(-34841))
                    P[F6] = false
                end
                if C6[(_U.fn25(_U.fn29(-35254)))] then
                    N6 = {ipairs((C6[(_U.fn25(_U.fn29(-35254)))]))}
                    W6 = N6[3]
                    F6 = N6[2]
                    B6 = N6[1]
                    while true do
                        W6,N6 = B6(F6,W6)
                        if not (W6) then break end
                        P = _U.fn25
                        X6 = P(_U.fn29(-34841))
                        N6[X6] = P
                    end
                end
                if C6[(_U.fn25(_U.fn29(-35155)))] then
                    P = C6[(_U.fn25(_U.fn29(-35155)))]
                    F6 = _U.fn25(_U.fn29(-34841))
                    P[F6] = false
                end
                if C6[(_U.fn25(_U.fn29(-34920)))] then
                    P = C6[(_U.fn25(_U.fn29(-34920)))]
                    F6 = _U.fn25(_U.fn29(-34841))
                    P[F6] = false
                end
                if C6[(_U.fn25(_U.fn29(-35152)))] then
                    P = C6[(_U.fn25(_U.fn29(-35152)))]
                    F6 = _U.fn25(_U.fn29(-34841))
                    P[F6] = false
                end
                if C6[(_U.fn25(_U.fn29(-35278)))] then
                    P = C6[(_U.fn25(_U.fn29(-35278)))]
                    F6 = _U.fn25(_U.fn29(-34841))
                    P[F6] = false
                end
                if C6[(_U.fn25(_U.fn29(-34852)))] then
                    N6 = {ipairs((C6[(_U.fn25(_U.fn29(-34852)))]))}
                    F6 = N6[2]
                    B6 = N6[1]
                    W6 = N6[3]
                    while true do
                        W6,N6 = B6(F6,W6)
                        if not (W6) then break end
                        P = _U.fn25
                        X6 = P(_U.fn29(-34841))
                        N6[X6] = P
                    end
                end
                W6 = {I:WorldToViewportPoint((D6[(_U.fn25(_U.fn29(-35160)))]))}
                B6 = W6[2]
                F6 = W6[1]
                P = I[(_U.fn25(_U.fn29(-35149)))]
                W6 = P
                R6 = B6
                if B6 then
                    X6 = P
                    I6 = (F6[(_U.fn25(_U.fn29(-35240)))])>0
                    N6 = I6
                    if I6 then
                        J6 = P
                        G6 = (F6[(_U.fn25(_U.fn29(-34930)))])>=0
                        I6 = G6
                        if G6 then
                            U6 = P
                            O6 = (F6[(_U.fn25(_U.fn29(-34930)))])<=(W6[(_U.fn25(_U.fn29(-34930)))])
                            G6 = O6
                            if O6 then
                                Y6 = P
                                _6 = (F6[(_U.fn25(_U.fn29(-35263)))])>=0
                                O6 = _6
                                if _6 then
                                    O6 = (F6[(_U.fn25(_U.fn29(-35263)))])<=(W6[(_U.fn25(_U.fn29(-35263)))])
                                end
                                G6 = O6
                            end
                            I6 = G6
                        end
                        N6 = I6
                    end
                    R6 = N6
                end
                if R6 then
                    N6 = P6:GetExtentsSize()
                    X6 = (I:WorldToViewportPoint((D6[(_U.fn25(_U.fn29(-35160)))])+(Vector3[(_U.fn25(_U.fn29(-35252)))])(0,((N6[(_U.fn25(_U.fn29(-35263)))])/2),0)))
                    I6 = (I:WorldToViewportPoint((D6[(_U.fn25(_U.fn29(-35160)))])-(Vector3[(_U.fn25(_U.fn29(-35252)))])(0,((N6[(_U.fn25(_U.fn29(-35263)))])/2),0)))
                    G6 = (X6[(_U.fn25(_U.fn29(-35240)))])>0
                    J6 = G6
                    if G6 then
                        J6 = ((I6[(_U.fn25(_U.fn29(-35240)))])>0)
                    end
                    if J6 then
                        J6 = (math[(_U.fn25(_U.fn29(-34746)))])((X6[(_U.fn25(_U.fn29(-35263)))])-(I6[(_U.fn25(_U.fn29(-35263)))]))
                        G6 = (J6*0.6)
                        U6 = (F6[(_U.fn25(_U.fn29(-34930)))])-(G6/2)
                        O6 = (F6[(_U.fn25(_U.fn29(-34930)))])+(G6/2)
                        Y6 = (X6[(_U.fn25(_U.fn29(-35263)))])
                        _6 = (I6[(_U.fn25(_U.fn29(-35263)))])
                        P = _U.u_H621[(_U.fn25(_U.fn29(-35194)))]
                        if P then
                            P = _U.u_H621[(_U.fn25(_U.fn29(-35145)))]
                            T6 = P
                            A6 = P
                            H6[1] = C6[(_U.fn25(_U.fn29(-35153)))]
                            K6 = H6[1]
                            if not (H6[1]) then
                                K6 = (_U.fn25(_U.fn29(-35094)))
                            end
                            E6 = K6==(_U.fn25(_U.fn29(-34825)))
                            Z6 = E6
                            if E6 then
                                Z6 = (C6[(_U.fn25(_U.fn29(-35254)))])
                            end
                            if Z6 then
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = -396264+360940
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                Z6 = math[A6]
                                E6 = Z6(G6,J6)
                                Z6 = -223671+223671.25
                                P = E6*Z6
                                Z6 = P
                                E6 = _U.fn25
                                A6 = _U.fn29
                                H6[3] = -697422+543097
                                H6[7] = 599559- -140251
                                H6[6] = H6[7]+-1075490
                                H6[4] = 216609+H6[6]
                                H6[2] = H6[3]-H6[4]
                                H6[1] = {A6(H6[2])}
                                K6 = E6(table.unpack(H6[1]))
                                P = C6[K6]
                                E6 = P
                                H6[1] = 1320394-480365
                                K6 = 840030-H6[1]
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = 712482+-747817
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = 831313-866565
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(U6,Y6)
                                P[A6] = H6[1]
                                K6 = 1483017071%7805353
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[4] = -1004877+1463189
                                H6[3] = H6[4]+-493276
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[7] = 1792621-808495
                                H6[6] = H6[7]-1019378
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = U6+Z6
                                H6[1] = K6(H6[2],Y6)
                                P[A6] = H6[1]
                                A6 = 520290-304023
                                H6[3] = 14836748-293158
                                H6[1] = 3054370165%H6[3]
                                K6 = A6-H6[1]
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[5] = 538623- -220645
                                H6[3] = -794603+H6[5]
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[8] = 571347-443096
                                H6[6] = 92999-H6[8]
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(U6,Y6)
                                P[A6] = H6[1]
                                H6[1] = -573122- -231583
                                K6 = 341541+H6[1]
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[5] = 220979297-972886
                                H6[9] = 2486336-204135
                                H6[7] = 779769+H6[9]
                                H6[6] = H6[7]-208108
                                H6[4] = H6[5]%H6[6]
                                H6[5] = 1310136284%6857813
                                H6[3] = H6[4]-H6[5]
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = 48814+-84066
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = Y6+Z6
                                H6[1] = K6(U6,H6[2])
                                P[A6] = H6[1]
                                A6 = -237732+65733
                                K6 = A6- -172002
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = 324119-359454
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[8] = 1309829-523147
                                H6[6] = -821934+H6[8]
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = O6-Z6
                                H6[1] = K6(H6[2],Y6)
                                P[A6] = H6[1]
                                K6 = -172547+172550
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = 19547+-54511
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = 573077+-608329
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(O6,Y6)
                                P[A6] = H6[1]
                                K6 = 1090043784%7786027
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = -324388+289053
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = 584234+-619486
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(O6,Y6)
                                P[A6] = H6[1]
                                A6 = 87517+-633563
                                H6[1] = 249540+-795590
                                K6 = A6-H6[1]
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = 316716-351680
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = -758030- -722778
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = Y6+Z6
                                H6[1] = K6(O6,H6[2])
                                P[A6] = H6[1]
                                K6 = 234348+-234343
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = 641058+-676393
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = -992484- -957232
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(U6,_6)
                                P[A6] = H6[1]
                                H6[1] = 8246367- -695002
                                K6 = 2253224993%H6[1]
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[10] = 27871970645471- -9394
                                H6[11] = 163952201356- -583446
                                H6[9] = H6[10]%H6[11]
                                H6[8] = H6[9]%777093140
                                H6[7] = H6[8]%16869340
                                H6[6] = H6[7]- -47893
                                H6[7] = 86359+850714
                                H6[5] = H6[6]-H6[7]
                                H6[3] = -489411+H6[5]
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = 854109+-889361
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = U6+Z6
                                H6[1] = K6(H6[2],_6)
                                P[A6] = H6[1]
                                K6 = 66263451%1472521
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = -362665+327330
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = -400776+365524
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = _6-Z6
                                H6[1] = K6(U6,H6[2])
                                P[A6] = H6[1]
                                K6 = 973342+-973336
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = -871154- -836190
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[9] = -1131281- -655130
                                H6[8] = H6[9]+-427035
                                H6[6] = -938438-H6[8]
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(U6,_6)
                                P[A6] = H6[1]
                                K6 = 54397-54390
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[4] = 115928+-1048172
                                H6[3] = H6[4]+896909
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[6] = -428751- -393499
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = O6-Z6
                                H6[1] = K6(H6[2],_6)
                                P[A6] = H6[1]
                                K6 = 42757+-42750
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = 559071+-594035
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[7] = 219412-247307
                                H6[6] = H6[7]+-7357
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(O6,_6)
                                P[A6] = H6[1]
                                K6 = 298894-298886
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = -460227- -424892
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[7] = 564466+-736507
                                H6[6] = H6[7]- -136789
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[2] = _6-Z6
                                H6[1] = K6(O6,H6[2])
                                P[A6] = H6[1]
                                K6 = -1041365- -1041373
                                P = E6[K6]
                                K6 = _U.fn25
                                H6[1] = _U.fn29
                                H6[3] = -406414+371450
                                H6[2] = {H6[1](H6[3])}
                                A6 = K6(table.unpack(H6[2]))
                                H6[2] = _U.fn25
                                H6[4] = _U.fn29
                                H6[9] = 1795843652%7415717
                                H6[8] = H6[9]-227212
                                H6[6] = 977674-H6[8]
                                H6[5] = {H6[4](H6[6])}
                                H6[3] = H6[2](table.unpack(H6[5]))
                                K6 = Vector2[H6[3]]
                                H6[1] = K6(O6,_6)
                                P[A6] = H6[1]
                                H6[2] = {ipairs(E6)}
                                K6 = H6[2][1]
                                H6[1] = H6[2][3]
                                A6 = H6[2][2]
                                while true do
                                    K6(A6,H6[1])
                                    if not (H6[1]) then break end
                                    H6[4] = _U.fn25(_U.fn29(-35054))
                                    P = _U.fn25
                                    H6[4] = P(_U.fn29(-34841))
                                end
                            else
                                P = C6[(_U.fn25(_U.fn29(-34996)))]
                                if P then
                                    P = C6[(_U.fn25(_U.fn29(-34996)))]
                                    E6 = _U.fn25(_U.fn29(-35160))
                                    P[E6] = (Vector2[(_U.fn25(_U.fn29(-35252)))])(U6,Y6)
                                    P = C6[(_U.fn25(_U.fn29(-34996)))]
                                    E6 = _U.fn25(_U.fn29(-35236))
                                    P[E6] = (Vector2[(_U.fn25(_U.fn29(-35252)))])(G6,J6)
                                    P = C6[(_U.fn25(_U.fn29(-34996)))]
                                    E6 = _U.fn25(_U.fn29(-35054))
                                    P[E6] = T6
                                    P = C6[(_U.fn25(_U.fn29(-34996)))]
                                    E6 = _U.fn25(_U.fn29(-34841))
                                    P[E6] = true
                                end
                            end
                        end
                        Z6 = _U.u_H621[(_U.fn25(_U.fn29(-35241)))]
                        T6 = Z6
                        if Z6 then
                            T6 = (C6[(_U.fn25(_U.fn29(-34852)))])
                        end
                        if T6 then
                            A6 = {ipairs(_U.u_H622)}
                            Z6 = A6[2]
                            E6 = A6[3]
                            T6 = A6[1]
                            while true do
                                E6,A6 = T6(Z6,E6)
                                if not (E6) then break end
                                K6 = E6
                                H6[1] = _U.u_H625(P6,A6[1])
                                P = _U.u_H625
                                H6[2] = P(P6,A6[2])
                                H6[3] = H6[1]
                                if H6[1] then
                                    H6[3] = H6[2]
                                end
                                if H6[3] then
                                    P = I:WorldToViewportPoint((H6[1][(_U.fn25(_U.fn29(-35160)))]))
                                    H6[5] = _U.fn25
                                    H6[3] = P
                                    P = I:WorldToViewportPoint((H6[2][(H6[5](_U.fn29(-35160)))]))
                                    H6[8] = _U.fn25
                                    H6[4] = P
                                    H6[6] = (H6[3][(H6[8](_U.fn29(-35240)))])>0
                                    H6[5] = H6[6]
                                    if H6[6] then
                                        H6[5] = ((H6[4][(_U.fn25(_U.fn29(-35240)))])>0)
                                    end
                                    if H6[5] then
                                        P = (C6[(_U.fn25(_U.fn29(-34852)))])[K6]
                                        H6[6] = _U.fn25(_U.fn29(-35335))
                                        P[H6[6]] = (Vector2[(_U.fn25(_U.fn29(-35252)))])((H6[3][(_U.fn25(_U.fn29(-34930)))]),(H6[3][(_U.fn25(_U.fn29(-35263)))]))
                                        P = (C6[(_U.fn25(_U.fn29(-34852)))])[K6]
                                        H6[6] = _U.fn25(_U.fn29(-34964))
                                        P[H6[6]] = (Vector2[(_U.fn25(_U.fn29(-35252)))])((H6[4][(_U.fn25(_U.fn29(-34930)))]),(H6[4][(_U.fn25(_U.fn29(-35263)))]))
                                        P = (C6[(_U.fn25(_U.fn29(-34852)))])[K6]
                                        H6[6] = _U.fn25(_U.fn29(-34841))
                                        P[H6[6]] = true
                                    end
                                end
                            end
                        end
                        Z6 = _U.u_H621[(_U.fn25(_U.fn29(-34892)))]
                        T6 = Z6
                        if Z6 then
                            T6 = (C6[(_U.fn25(_U.fn29(-35155)))])
                        end
                        if T6 then
                            E6 = P
                            K6 = (_U.u_H621[(_U.fn25(_U.fn29(-34768)))])==(_U.fn25(_U.fn29(-34743)))
                            Z6 = K6
                            if K6 then
                                Z6 = (V[(_U.fn25(_U.fn29(-35225)))])
                            end
                            P = E6
                            T6 = Z6
                            if not (Z6) then
                                E6 = P
                                K6 = V[(_U.fn25(_U.fn29(-34821)))]
                                Z6 = K6
                                if not (K6) then
                                    Z6 = (V[(_U.fn25(_U.fn29(-35225)))])
                                end
                                T6 = Z6
                            end
                            P = C6[(_U.fn25(_U.fn29(-35155)))]
                            E6 = _U.fn25(_U.fn29(-34789))
                            P[E6] = T6
                            P = C6[(_U.fn25(_U.fn29(-35155)))]
                            E6 = _U.fn25(_U.fn29(-35054))
                            P[E6] = (_U.u_H621[(_U.fn25(_U.fn29(-34869)))])
                            P = C6[(_U.fn25(_U.fn29(-35155)))]
                            E6 = _U.fn25(_U.fn29(-35160))
                            P[E6] = (Vector2[(_U.fn25(_U.fn29(-35252)))])((F6[(_U.fn25(_U.fn29(-34930)))]),(Y6-14))
                            P = C6[(_U.fn25(_U.fn29(-35155)))]
                            E6 = _U.fn25(_U.fn29(-34841))
                            P[E6] = true
                        end
                        Z6 = _U.u_H621[(_U.fn25(_U.fn29(-35308)))]
                        T6 = Z6
                        if Z6 then
                            E6 = P
                            K6 = C6[(_U.fn25(_U.fn29(-34920)))]
                            Z6 = K6
                            if K6 then
                                Z6 = U
                            end
                            T6 = Z6
                            P = E6
                        end
                        if T6 then
                            T6 = ((D6[(_U.fn25(_U.fn29(-35160)))])-(U[(_U.fn25(_U.fn29(-35160)))])[(_U.fn25(_U.fn29(-34874)))])
                            P = C6[(_U.fn25(_U.fn29(-34920)))]
                            E6 = _U.fn25(_U.fn29(-34789))
                            P[E6] = (string[(_U.fn25(_U.fn29(-34972)))])((_U.fn25(_U.fn29(-35362))),(math[(_U.fn25(_U.fn29(-34814)))])((T6+(-175272+(922085+-746812.5)))))
                            P = C6[(_U.fn25(_U.fn29(-34920)))]
                            E6 = _U.fn25(_U.fn29(-35054))
                            P[E6] = (_U.u_H621[(_U.fn25(_U.fn29(-34970)))])
                            P = C6[(_U.fn25(_U.fn29(-34920)))]
                            E6 = _U.fn25(_U.fn29(-35160))
                            P[E6] = (Vector2[(_U.fn25(_U.fn29(-35252)))])((F6[(_U.fn25(_U.fn29(-34930)))]),(_6+4))
                            P = C6[(_U.fn25(_U.fn29(-34920)))]
                            E6 = _U.fn25(_U.fn29(-34841))
                            P[E6] = true
                        end
                        Z6 = _U.u_H621[(_U.fn25(_U.fn29(-35334)))]
                        T6 = Z6
                        if Z6 then
                            E6 = P
                            K6 = C6[(_U.fn25(_U.fn29(-35278)))]
                            Z6 = K6
                            if K6 then
                                Z6 = (C6[(_U.fn25(_U.fn29(-35152)))])
                            end
                            T6 = Z6
                        end
                        if T6 then
                            T6 = (P6:FindFirstChildOfClass(_U.fn25(_U.fn29(-35215))))
                            Z6 = T6
                            if T6 then
                                Z6 = ((T6[(_U.fn25(_U.fn29(-35154)))])>0)
                            end
                            if Z6 then
                                Z6 = (math[(_U.fn25(_U.fn29(-34761)))])((T6[(_U.fn25(_U.fn29(-34985)))])/(T6[(_U.fn25(_U.fn29(-35154)))]),0,1)
                                if Z6>0 then
                                    E6 = (U6-12)
                                    P = C6[(_U.fn25(_U.fn29(-35152)))]
                                    A6 = _U.fn25(_U.fn29(-35236))
                                    P[A6] = (Vector2[(_U.fn25(_U.fn29(-35252)))])(6,J6)
                                    P = C6[(_U.fn25(_U.fn29(-35152)))]
                                    A6 = _U.fn25(_U.fn29(-35160))
                                    P[A6] = (Vector2[(_U.fn25(_U.fn29(-35252)))])(E6,Y6)
                                    P = C6[(_U.fn25(_U.fn29(-35152)))]
                                    A6 = _U.fn25(_U.fn29(-34841))
                                    P[A6] = true
                                    P = math[(_U.fn25(_U.fn29(-34929)))]
                                    K6 = P((J6*Z6),0)
                                    if (_U.u_H621[(_U.fn25(_U.fn29(-35116)))])==(_U.fn25(_U.fn29(-34758))) then
                                        if Z6<=(814134+-814133.75) then
                                            A6 = (Color3[(_U.fn25(_U.fn29(-35016)))])(200,90,90)
                                        else
                                            if Z6<=(82252.5-82252) then
                                                A6 = (Color3[(_U.fn25(_U.fn29(-35016)))])(212,181,96)
                                            else
                                                A6 = (Color3[(_U.fn25(_U.fn29(-35016)))])(95,200,140)
                                            end
                                        end
                                    else
                                        A6 = (_U.u_H621[(_U.fn25(_U.fn29(-35298)))]):Lerp((Color3[(_U.fn25(_U.fn29(-35016)))])(200,90,90),(1-Z6))
                                    end
                                    P = C6[(_U.fn25(_U.fn29(-35278)))]
                                    H6[6] = _U.fn25(_U.fn29(-35236))
                                    P[H6[6]] = (Vector2[(_U.fn25(_U.fn29(-35252)))])(6,K6)
                                    P = C6[(_U.fn25(_U.fn29(-35278)))]
                                    H6[6] = _U.fn25(_U.fn29(-35160))
                                    P[H6[6]] = (Vector2[(_U.fn25(_U.fn29(-35252)))])(E6,((Y6+J6)-K6))
                                    P = C6[(_U.fn25(_U.fn29(-35278)))]
                                    H6[6] = _U.fn25(_U.fn29(-35054))
                                    P[H6[6]] = A6
                                    P = C6[(_U.fn25(_U.fn29(-35278)))]
                                    H6[6] = _U.fn25(_U.fn29(-34841))
                                    P[H6[6]] = true
                                end
                            end
                        end
                    end
                end
            end
        end
        V = {ipairs(O)}
        S = V[3]
        _ = V[1]
        L = V[2]
        while true do
            S,C6 = _(L,S)
            if not (S) then break end
            _U.u_H628(C6)
        end
        return
    end
end

function _F.fn_38()
    local G, I, L, N, O, P, U, _
    N = "pairs"
    I = {}
    P = C[N]
    _ = {P(_U.u_H623)}
    U = _[3]
    N = _[1]
    O = N
    G = _[2]
    while true do
        U = O(G,U)
        if not (U) then break end
        P = table[(_U.fn25(_U.fn29(-34950)))]
        L = P(I,U)
    end
    _ = {ipairs(I)}
    U = _[2]
    O = _[3]
    G = _[1]
    while true do
        O,L = G(U,O)
        if not (O) then break end
        P = _U.u_H628
        P(L)
    end
    L = {pairs(_U.u_H624)}
    U = L[2]
    G = L[1]
    O = L[3]
    while true do
        O,L = G(U,O)
        if not (O) then break end
        L = P
        pcall(function()
            local N, P
            N = "Disconnect"
            P = _U.fn_38_L
            N = P[N]
            N = N(P)
        end)
    end
end

function _F.fn_39()
    local G, I, L, N, P, U, _
    N = _U.u_H620
    if not N then
        N = _U.u_H627((_U.fn25(_U.fn29(-35213))),_U.fn25(_U.fn29(-35228)))
        return
    else
        N = "ipairs"
        P = C[N]
        U = _U.u_H67
        _ = U.GetPlayers
        U = {P(_(U))}
        G = U[3]
        N = U[1]
        I = U[2]
        U = N
        while true do
            G,_ = U(I,G)
            if not (G) then break end
            _ = P
            P = X[_]~=_U.u_H619
            if P then
                if X[_][(_U.fn25(_U.fn29(-35035)))] then
                    pcall(_U.u_H630,X[_],(X[_][(_U.fn25(_U.fn29(-35035)))]))
                end
                P = not _U.u_H624[X[_]]
                if P then
                    P = _U.u_H624
                    L = X[_]
                    P[L] = (X[_][(_U.fn25(_U.fn29(-35323)))]):Connect(function(arg1)
                        local I, N
                        N = C.task
                        I = arg1
                        N = (N[(_U.fn25(_U.fn29(-35233)))])((216779+(905909+(-939767+-182920.5))))
                        N = _U.u_H621
                        if N[(_U.fn25(_U.fn29(-35221)))] then
                            N = "pcall"
                            N = C[N](_U.u_H630,_U.fn_39__,I)
                        end
                    end)
                end
            end
        end
        return
    end
end

function _F.fn_40()
    local B6, C6, D6, F6, G, I, L, N, N6, O, P, R6, S, U, W6, X6, _
    N = _U.u_H634[(_U.fn25(_U.fn29(-35148)))]
    if N==0 then
        return _U.fn25(_U.fn29(-35173))
    else
        N = {[(_U.fn25(_U.fn29(-35234)))]=(_U.fn25(_U.fn29(-35314))),[(_U.fn25(_U.fn29(-35167)))]=(_U.fn25(_U.fn29(-34819)))}
        I = {[(_U.fn25(_U.fn29(-35234)))]=(_U.fn25(_U.fn29(-34755))),[(_U.fn25(_U.fn29(-35167)))]=(_U.fn25(_U.fn29(-35089)))}
        G = {[(_U.fn25(_U.fn29(-35234)))]=(_U.fn25(_U.fn29(-35071))),[(_U.fn25(_U.fn29(-35167)))]=(_U.fn25(_U.fn29(-35312)))}
        U = {[(_U.fn25(_U.fn29(-35234)))]=(_U.fn25(_U.fn29(-34830))),[(_U.fn25(_U.fn29(-35167)))]=(_U.fn25(_U.fn29(-35100)))}
        L = _U.fn25(_U.fn29(-35234))
        S = _U.fn25(_U.fn29(-35083))
        P = {N,I,G,U,{[L]=S,[(_U.fn25(_U.fn29(-35167)))]=(_U.fn25(_U.fn29(-35102)))}}
        N = "ipairs"
        G = {}
        _ = {C[N](P)}
        U = _[2]
        N = _[1]
        O = _[3]
        _ = N
        while true do
            O,S = _(U,O)
            if not (O) then break end
            P = table[(_U.fn25(_U.fn29(-34950)))]
            C6 = string[(_U.fn25(_U.fn29(-34972)))]
            B6 = _U.fn25(_U.fn29(-34778))
            D6 = S[(_U.fn25(_U.fn29(-35167)))]
            W6 = P
            N6 = P
            X6 = (_U.u_H634[(_U.fn25(_U.fn29(-35266)))])[(S[(_U.fn25(_U.fn29(-35234)))])]
            R6 = X6
            if X6 then
                R6 = (_U.fn25(_U.fn29(-35157)))
            end
            F6 = R6
            if not (R6) then
                F6 = (_U.fn25(_U.fn29(-35033)))
            end
            W6(G,C6(B6,D6,F6))
        end
        return (string[(_U.fn25(_U.fn29(-34972)))])((_U.fn25(_U.fn29(-35150))),(tick()-(_U.u_H634[(_U.fn25(_U.fn29(-35148)))])),(table[(_U.fn25(_U.fn29(-35333)))])(G,_U.fn25(_U.fn29(-35355))))
    end
end

function _F.fn_41()
    local G, I, N, U
    N = _U.fn25
    I = N(_U.fn29(-35266))
end

function _F.fn_42(arg1)
    local G, I, N, O, P, U
    I = arg1
    N = _U.u_H619
    G = (N[(_U.fn25(_U.fn29(-35035)))])
    N = G
    if G then
        N = (G:FindFirstChild(_U.fn25(_U.fn29(-34812))))
    end
    U = N
    if not U then
        P = _U.u_H627
        N = P((_U.fn25(_U.fn29(-35313))),_U.fn25(_U.fn29(-34807)))
        return P
    else
        N = _U.u_H634[(_U.fn25(_U.fn29(-35266)))]
        O = N[I]
        N = O
        if O then
            N = (O[(_U.fn25(_U.fn29(-35297)))])
        end
        if N then
            N = _U.fn25(_U.fn29(-35346))
            U[N] = (CFrame[(_U.fn25(_U.fn29(-35252)))])((O[(_U.fn25(_U.fn29(-35160)))])+(Vector3[(_U.fn25(_U.fn29(-35252)))])(0,5,0))
            return true
        else
            P = _U.u_H627
            N = P((_U.fn25(_U.fn29(-35313))),(string[(_U.fn25(_U.fn29(-34972)))])((_U.fn25(_U.fn29(-35139))),I))
            return P
        end
    end
end

function _F.fn_43(arg1)
    local G, I, num, N, O, U
    I = arg1
    N = _U.u_H619
    G = (N[(_U.fn25(_U.fn29(-35035)))])
    N = G
    if G then
        N = (G:FindFirstChildOfClass(_U.fn25(_U.fn29(-35215))))
    end
    U = N
    if U then
        N = _U.fn25(_U.fn29(-35118))
        num = tonumber(I)
        O = num
        if not (num) then
            O = 16
        end
        U[N] = O
    end
end

function _F.fn_44(arg1)
    local G, I, num, N, O, U
    N = _U.u_H619
    I = arg1
    G = (N[(_U.fn25(_U.fn29(-35035)))])
    N = G
    if G then
        N = (G:FindFirstChildOfClass(_U.fn25(_U.fn29(-35215))))
    end
    U = N
    if U then
        N = _U.fn25(_U.fn29(-35208))
        U[N] = true
        N = _U.fn25(_U.fn29(-35104))
        num = tonumber(I)
        O = num
        if not (num) then
            O = 50
        end
        U[N] = O
    end
end

function _F.fn_45(arg1)
    local G, I, N, U, _
    N = C.workspace
    I = arg1
    G = (N[(_U.fn25(_U.fn29(-35075)))])
    if G then
        N = _U.fn25(_U.fn29(-34878))
        _ = tonumber(I)
        U = _
        if not (_) then
            U = 70
        end
        G[N] = U
    end
end

function _F.fn_46(arg1)
    local G, N
    if arg1 then
        N = _U.fn25
        G = N(_U.fn29(-35293))
        N = 1025263348%15302438
        _U.u_H613[G] = N
        N = _U.fn25
        G = N(_U.fn29(-34820))
        N = -23201- -23213
        _U.u_H613[G] = N
        N = _U.fn25
        G = N(_U.fn29(-35349))
        N = false
        _U.u_H613[G] = N
        N = _U.fn25
        G = N(_U.fn29(-35151))
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.u_H613[G] = N(178,178,178)
        N = _U.fn25
        G = N(_U.fn29(-34753))
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.u_H613[G] = N(178,178,178)
    else
        N = _U.fn25
        G = N(_U.fn29(-35293))
        N = 339473-339472
        _U.u_H613[G] = N
        N = _U.fn25
        G = N(_U.fn29(-34820))
        N = -887471+887485
        _U.u_H613[G] = N
        N = _U.fn25
        G = N(_U.fn29(-35349))
        N = true
        _U.u_H613[G] = N
        N = _U.fn25
        G = N(_U.fn29(-35151))
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.u_H613[G] = N(70,70,70)
        N = _U.fn25
        G = N(_U.fn29(-34753))
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.u_H613[G] = N(128,128,128)
    end
end

function _F.fn_47()
    local N
    if _U.u_H626 then
        return
    else
        N = C.task
        N = (N[(_U.fn25(_U.fn29(-35053)))])(function()
            local I, N, P
            while true do
                I = _U.u_H621[(_U.fn25(_U.fn29(-35008)))]
                N = I
                if I then
                    N = (not (_G[(_U.fn25(_U.fn29(-35142)))]))
                end
                if not (N) then break end
                N = "pcall"
                N = C[N](function()
            local G, I, L, N, O, P, S, U, V, _
            N = "game"
            P = C[N]
            N = "GetService"
            N = P[N]
            N = N(P,_U.fn25(_U.fn29(-35272)))
            I = (N:FindFirstChild(_U.fn25(_U.fn29(-35062))))
            N = I
            if I then
                N = (I:FindFirstChild(_U.fn25(_U.fn29(-35072))))
            end
            G = N
            N = G
            if G then
                N = (G:FindFirstChild(_U.fn25(_U.fn29(-35212))))
            end
            U = N
            N = U
            if U then
                N = (U:FindFirstChildOfClass(_U.fn25(_U.fn29(-34817))))
            end
            O = N
            N = O
            if O then
                N = (O[(_U.fn25(_U.fn29(-34841)))])
            end
            if N then
                N = C.string
                P = N[(_U.fn25(_U.fn29(-35309)))]
                N = P((O[(_U.fn25(_U.fn29(-34789)))]))
                _ = N
                L = _:find(_U.fn25(_U.fn29(-35340)))
                N = L
                if not (L) then
                    S = P
                    V = _:find(_U.fn25(_U.fn29(-35170)))
                    L = V
                    if not (V) then
                        L = (_:find(_U.fn25(_U.fn29(-34833))))
                    end
                    N = L
                end
                if N then
                    N = C.task
                    N = (N[(_U.fn25(_U.fn29(-35233)))])(1)
                    N = "pcall"
                    N = C[N](function()
                local N, P
                P = _U.u_H614
                N = "Teleport"
                N = P[N]
                N = N(P,(game[(_U.fn25(_U.fn29(-34915)))]),_U.u_H619)
            end)
                end
            end
        end)
                N = C.task
                P = N[(_U.fn25(_U.fn29(-35233)))]
                N = P(2)
            end
            _U.u_H626 = P
        end)
        _U.u_H626 = N
        return
    end
end

function _F.fn_48(arg1)
    local G, N
    _U.fn_48_cell_I = arg1
    G = not _U.fn_48_cell_I
    N = G
    if not (G) then
        N = (_U.fn_48_cell_I==(_U.fn25(_U.fn29(-35018))))
    end
    if N then
        return
    else
        N = "pcall"
        N = C[N](function()
            local N, P
            N = _U.u_H616[(_U.fn25(_U.fn29(-34838)))]
            if N==((Enum[(_U.fn25(_U.fn29(-34838)))])[(_U.fn25(_U.fn29(-35301)))]) then
                N = _U.u_H616[(_U.fn25(_U.fn29(-35361)))]
                P = N[(_U.fn25(_U.fn29(-34849)))]
                N = "SendAsync"
                N = P[N]
                N = N(P,_U.fn_48_cell_I)
            else
                P = _U.u_H619
                N = "Chat"
                N = P[N]
                N = N(P,_U.fn_48_cell_I)
            end
        end)
        return
    end
end

function _F.fn_49()
    local I, N, P
    N = _U.fn25
    I = N(_U.fn29(-35008))
    N = false
    _U.u_H621[I] = N
    if _U.u_H626 then
        N = "pcall"
        P = C[N]
        N = P((task[(_U.fn25(_U.fn29(-35220)))]),_U.u_H626)
        _U.u_H626 = P
    end
end

function _F.fn_50()
    local N
    if _U.u_H618 then
        return
    else
        N = C.task
        N = (N[(_U.fn25(_U.fn29(-35053)))])(function()
            local I, N, P, U
            while true do
                I = _U.u_H621[(_U.fn25(_U.fn29(-34912)))]
                N = I
                if I then
                    N = (not (_G[(_U.fn25(_U.fn29(-35142)))]))
                end
                if not (N) then break end
                U = _U.fn25(_U.fn29(-34871))
                tostring((_U.u_H621[(_U.fn25(_U.fn29(-35024)))]))
                N = _U.u_H641((U..O))
                N = C.task
                P = N[(_U.fn25(_U.fn29(-35233)))]
                N = P((_U.u_H621[(_U.fn25(_U.fn29(-34959)))]))
            end
            _U.u_H618 = P
        end)
        _U.u_H618 = N
        return
    end
end

function _F.fn_51()
    local I, N, P
    N = _U.fn25
    I = N(_U.fn29(-34912))
    N = false
    _U.u_H621[I] = N
    if _U.u_H618 then
        N = "pcall"
        P = C[N]
        N = P((task[(_U.fn25(_U.fn29(-35220)))]),_U.u_H618)
        _U.u_H618 = P
    end
end

function _F.fn_52()
    local N
    N = C._G
    if N[(_U.fn25(_U.fn29(-35037)))] then
        N = C._G
        N = (N[(_U.fn25(_U.fn29(-35037)))])()
    end
end

function _F.fn_53(arg1)
    local G, I, N
    N = _U.fn25
    I = arg1
    G = N(_U.fn29(-35221))
    N = I
    _U.u_H621[G] = N
    if I then
        N = _U.u_H632()
    else
        N = _U.u_H629()
    end
end

function _F.fn_54(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-35194))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_55(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34968))
    N = string[(_U.fn25(_U.fn29(-35309)))]
    _U.u_H621[G] = N(arg1)
end

function _F.fn_56(arg1)
    local B6, C6, D6, G, I, N, O, P, S, U, V, _
    N = _U.fn25
    I = arg1
    G = N(_U.fn29(-35145))
    N = I
    _U.u_H621[G] = N
    N = "pairs"
    _ = {C[N](_U.u_H623)}
    G = _[2]
    U = _[3]
    N = _[1]
    O = N
    while true do
        U,L = O(G,U)
        if not (U) then break end
        if L[(_U.fn25(_U.fn29(-34996)))] then
            P = L[(_U.fn25(_U.fn29(-34996)))]
            V = _U.fn25(_U.fn29(-35054))
            P[V] = I
        end
        if L[(_U.fn25(_U.fn29(-35254)))] then
            D6 = {ipairs((L[(_U.fn25(_U.fn29(-35254)))]))}
            S = D6[1]
            C6 = D6[3]
            V = D6[2]
            while true do
                C6,D6 = S(V,C6)
                if not (C6) then break end
                B6 = _U.fn25(_U.fn29(-35054))
                D6[B6] = I
            end
        end
    end
end

function _F.fn_57(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-35241))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_58(arg1)
    local B6, C6, D6, G, I, N, O, S, U, V, _
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-34897))
    N = I
    _U.u_H621[G] = N
    N = "pairs"
    _ = {C[N](_U.u_H623)}
    N = _[1]
    U = _[3]
    G = _[2]
    O = N
    while true do
        U,L = O(G,U)
        if not (U) then break end
        if L[(_U.fn25(_U.fn29(-34852)))] then
            D6 = {ipairs((L[(_U.fn25(_U.fn29(-34852)))]))}
            C6 = D6[3]
            V = D6[2]
            S = D6[1]
            while true do
                C6,D6 = S(V,C6)
                if not (C6) then break end
                B6 = _U.fn25(_U.fn29(-35054))
                D6[B6] = I
            end
        end
    end
end

function _F.fn_59(arg1)
    local C6, G, I, L, N, O, P, S, U, V, _
    local _s = 208
    while _s do
        if _s == 208 then
            I = arg1
            N = _U.fn25
            G = N(_U.fn29(-35147))
            N = I
            _U.u_H621[G] = N
            N = "pairs"
            _ = {C[N](_U.u_H623)}
            U = _[3]
            G = _[2]
            N = _[1]
            O = N
            _s = 321
        elseif _s == 321 then
            U,L = O(G,U)
            if U then _s = 769 else _s = 990 end
        elseif _s == 769 then
            if I then _s = 1000 else _s = 165 end
        elseif _s == 990 then
            N = {}
            _s = nil
        elseif _s == 1000 then
            V = L[(_U.fn25(_U.fn29(-35095)))]
            S = V
            if V then _s = 221 else _s = 292 end
        elseif _s == 165 then
            if L[(_U.fn25(_U.fn29(-34850)))] then _s = 916 else _s = 815 end
        elseif _s == 221 then
            S = (not (L[(_U.fn25(_U.fn29(-34850)))]))
            _s = 292
        elseif _s == 292 then
            if S then _s = 811 else _s = 273 end
        elseif _s == 916 then
            S = (L[(_U.fn25(_U.fn29(-34850)))]):Destroy()
            P = _U.fn25
            S = P(_U.fn29(-34850))
            L[S] = P
            _s = 815
        elseif _s == 815 then
            _s = 779
        elseif _s == 811 then
            S = (Instance[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35281)))
            V = _U.fn25(_U.fn29(-35247))
            S[V] = (_U.u_H621[(_U.fn25(_U.fn29(-35040)))])
            P = _U.fn25
            V = P(_U.fn29(-35055))
            S[V] = P
            V = _U.fn25(_U.fn29(-35259))
            C6 = (Color3[(_U.fn25(_U.fn29(-35252)))])((((_U.u_H621[(_U.fn25(_U.fn29(-35040)))])[(_U.fn25(_U.fn29(-35140)))])*0.6),(((_U.u_H621[(_U.fn25(_U.fn29(-35040)))])[(_U.fn25(_U.fn29(-35357)))])*0.6),(((_U.u_H621[(_U.fn25(_U.fn29(-35040)))])[(_U.fn25(_U.fn29(-35059)))])*0.6))
            S[V] = C6
            V = _U.fn25(_U.fn29(-34905))
            S[V] = ((Enum[(_U.fn25(_U.fn29(-35163)))])[(_U.fn25(_U.fn29(-35015)))])
            V = _U.fn25(_U.fn29(-34965))
            S[V] = (L[(_U.fn25(_U.fn29(-35095)))])
            V = _U.fn25(_U.fn29(-35297))
            S[V] = workspace
            V = _U.fn25(_U.fn29(-34850))
            L[V] = S
            _s = 273
        elseif _s == 273 then
            _s = 779
        elseif _s == 779 then
            _s = 321
        elseif _s == 0 then
            G = {_U.u_H621()}
            I = G[2]
            N = G[1]
            G = N
            N = "pcall"
            N = C[N](_F.fn_1)
            if G then _s = 28 else _s = 886 end
        elseif _s == 28 then
            N = _U.u_H623((X[F[5]](X[F[6]](-35313))),X[F[5]](X[F[6]](-35180)))
            _s = 114
        elseif _s == 886 then
            O = X[F[5]](X[F[6]](-35313))
            L = X[F[5]](X[F[6]](-34837))
            tostring(I)
            N = _U.u_H623(O,(L..S))
            _s = 114
        elseif _s == 114 then
            N = {}
            _s = nil
        else
            _s = nil
        end
    end
    if N then return table.unpack(N) end
end

function _F.fn_60(arg1)
    local G, I, N, O, P, U, V, _
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-35040))
    N = I
    _U.u_H621[G] = N
    N = "pairs"
    _ = {C[N](_U.u_H623)}
    N = _[1]
    U = _[3]
    O = N
    G = _[2]
    while true do
        U,L = O(G,U)
        if not (U) then break end
        if L[(_U.fn25(_U.fn29(-34850)))] then
            P = L[(_U.fn25(_U.fn29(-34850)))]
            V = _U.fn25(_U.fn29(-35247))
            P[V] = I
            P = L[(_U.fn25(_U.fn29(-34850)))]
            V = _U.fn25(_U.fn29(-35259))
            P[V] = (Color3[(_U.fn25(_U.fn29(-35252)))])(((I[(_U.fn25(_U.fn29(-35140)))])*0.6),((I[(_U.fn25(_U.fn29(-35357)))])*0.6),((I[(_U.fn25(_U.fn29(-35059)))])*0.6))
        end
    end
end

function _F.fn_61(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34892))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_62(arg1)
    local G, L, N, O, P, U, _
    P = _U.u_H621
    N = _U.fn25
    _ = P
    U = P
    G = N(_U.fn29(-34768))
    L = arg1==(_U.fn25(_U.fn29(-35214)))
    O = L
    if L then
        O = (_U.fn25(_U.fn29(-34743)))
    end
    N = O
    if not (O) then
        N = (_U.fn25(_U.fn29(-34840)))
    end
    U[G] = N
end

function _F.fn_63(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34869))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_64(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-35308))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_65(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34970))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_66(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-35334))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_67(arg1)
    local G, L, N, O, P, U, _
    P = _U.u_H621
    N = _U.fn25
    _ = P
    U = P
    G = N(_U.fn29(-35116))
    L = arg1==(_U.fn25(_U.fn29(-35052)))
    O = L
    if L then
        O = (_U.fn25(_U.fn29(-34758)))
    end
    N = O
    if not (O) then
        N = (_U.fn25(_U.fn29(-35202)))
    end
    U[G] = N
end

function _F.fn_68(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-35298))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_69()
    local G, I, L, N, O
    G = {_U.u_H633()}
    I = G[2]
    N = G[1]
    G = N
    N = "pcall"
    N = C[N](_F.fn_1)
    if G then
        N = _U.u_H627((_U.fn25(_U.fn29(-35313))),_U.fn25(_U.fn29(-35180)))
    else
        O = _U.fn25(_U.fn29(-35313))
        L = _U.fn25(_U.fn29(-34837))
        tostring(I)
        N = _U.u_H627(O,(L..S))
    end
end

function _F.fn_70()
    local N
    N = _U.u_H636(_U.fn25(_U.fn29(-35314)))
end

function _F.fn_71()
    local N
    N = _U.u_H636(_U.fn25(_U.fn29(-34755)))
end

function _F.fn_72()
    local N
    N = _U.u_H636(_U.fn25(_U.fn29(-35071)))
end

function _F.fn_73()
    local N
    N = _U.u_H636(_U.fn25(_U.fn29(-34830)))
end

function _F.fn_74()
    local N
    N = _U.u_H636(_U.fn25(_U.fn29(-35083)))
end

function _F.fn_75(arg1)
    local G, I, N
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-34863))
    N = I
    _U.u_H621[G] = N
    N = _U.u_H637(I)
end

function _F.fn_76(arg1)
    local G, I, N
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-35218))
    N = I
    _U.u_H621[G] = N
    N = _U.u_H638(I)
end

function _F.fn_77(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34862))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_78(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34868))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_79()
    local N
    N = _U.u_H637((_U.u_H621[(_U.fn25(_U.fn29(-34863)))]))
    N = _U.u_H638((_U.u_H621[(_U.fn25(_U.fn29(-35218)))]))
    N = _U.u_H627((_U.fn25(_U.fn29(-34978))),_U.fn25(_U.fn29(-35043)))
end

function _F.fn_80()
    local N
    N = _U.u_H619
    _U.fn_80_cell_I = (N[(_U.fn25(_U.fn29(-35035)))])
    if _U.fn_80_cell_I then
        N = "pcall"
        N = C[N](function()
            local N, P
            N = "BreakJoints"
            P = _U.fn_80_cell_I
            N = P[N]
            N = N(P)
        end)
    end
end

function _F.copyToClipboard()
    local N
    N = "setclipboard"
    if C[N] then
        N = "pcall"
        N = C[N](setclipboard,tostring((_U.u_H619[(_U.fn25(_U.fn29(-34770)))])))
    end
    N = _U.u_H627((_U.fn25(_U.fn29(-34938))),_U.fn25(_U.fn29(-35082)))
end

function _F.fn_82(arg1)
    local G, I, N
    N = _U.fn25
    I = arg1
    G = N(_U.fn29(-35353))
    N = I
    _U.u_H621[G] = N
    N = _U.u_H640(I)
end

function _F.fn_83(arg1)
    local G, I, N
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-35058))
    N = I
    _U.u_H621[G] = N
    N = _U.u_H639(I)
end

function _F.fn_84()
    local I, N
    N = _U.fn25
    I = N(_U.fn29(-35058))
    N = -367088- -367158
    _U.u_H621[I] = N
    N = _U.u_H639(70)
    N = _U.u_H627((_U.fn25(_U.fn29(-34937))),_U.fn25(_U.fn29(-35056)))
end

function _F.fn_85()
    local L, N, P, _
    N = C.workspace
    _U.fn_85_cell_I = (N[(_U.fn25(_U.fn29(-35075)))])
    N = _U.fn_85_cell_I
    if not N then
        return
    else
        N = _U.fn_85_cell_I
        _U.fn_85_cell_G = (N[(_U.fn25(_U.fn29(-35346)))])
        N = C.os
        P = N[(_U.fn25(_U.fn29(-34747)))]
        N = P()
        _U.fn_85_cell_U = N
        _U.fn_85_cell_O = P
        N = _U.u_H69
        P = N[(_U.fn25(_U.fn29(-35231)))]
        N = "Connect"
        N = P[N]
        N = N(P,function()
            local G, I, N, O, P
            N = (os[(_U.fn25(_U.fn29(-34747)))])()-_U.fn_85_cell_U
            if N>3 then
                N = _U.fn25
                I = N(_U.fn29(-35346))
                N = _U.fn_85_cell_G
                _U.fn_85_cell_I[I] = N
                P = _U.fn_85_cell_O
                N = "Disconnect"
                N = P[N]
                N = N(P)
                return
            else
                N = _U.fn25
                I = N(_U.fn29(-35346))
                G = _U.fn_85_cell_G*(CFrame[(_U.fn25(_U.fn29(-35252)))])(((math[(_U.fn25(_U.fn29(-35030)))])(-5,5)/10),((math[(_U.fn25(_U.fn29(-35030)))])(-5,5)/10),((math[(_U.fn25(_U.fn29(-35030)))])(-5,5)/10))
                O = (CFrame[(_U.fn25(_U.fn29(-34756)))])((math[(_U.fn25(_U.fn29(-34975)))])((math[(_U.fn25(_U.fn29(-35030)))])(-10,10)),(math[(_U.fn25(_U.fn29(-34975)))])((math[(_U.fn25(_U.fn29(-35030)))])(-10,10)),(math[(_U.fn25(_U.fn29(-34975)))])((math[(_U.fn25(_U.fn29(-35030)))])(-10,10)))
                N = G*O
                _U.fn_85_cell_I[I] = N
                return
            end
        end)
        _U.fn_85_cell_O = N
        _ = (Instance[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35131)))
        L = _U.fn25(_U.fn29(-35297))
        _[L] = _U.fn_85_cell_I
        L = _U.fn25(_U.fn29(-34903))
        _[L] = (Color3[(_U.fn25(_U.fn29(-35016)))])((math[(_U.fn25(_U.fn29(-35030)))])(0,255),(math[(_U.fn25(_U.fn29(-35030)))])(0,255),(math[(_U.fn25(_U.fn29(-35030)))])(0,255))
        _U.u_H617:AddItem(_,3)
        return
    end
end

function _F.fn_86()
    local C6, I, L, N, O, P, S, U, V, _
    P = _U.u_H619
    N = "FindFirstChild"
    N = P[N]
    N = N(P,_U.fn25(_U.fn29(-35330)))
    I = N
    if not I then
        return
    else
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34799)))
        _U.fn_86_cell_G = N
        N = _U.fn25
        U = N(_U.fn29(-35225))
        N = _U.fn25
        _U.fn_86_cell_G[U] = (N(_U.fn29(-34752)))
        N = _U.fn25
        U = N(_U.fn29(-34870))
        N = false
        _U.fn_86_cell_G[U] = N
        N = _U.fn25
        U = N(_U.fn29(-35297))
        N = I
        _U.fn_86_cell_G[U] = N
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35038)))
        _U.fn_86_cell_U = N
        N = _U.fn25
        O = N(_U.fn29(-35236))
        N = UDim2[(_U.fn25(_U.fn29(-35252)))]
        _U.fn_86_cell_U[O] = N(1,0,1,0)
        N = _U.fn25
        O = N(_U.fn29(-35328))
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.fn_86_cell_U[O] = N(255,0,0)
        N = _U.fn25
        O = N(_U.fn29(-35242))
        N = -994346- -994346
        _U.fn_86_cell_U[O] = N
        N = _U.fn25
        O = N(_U.fn29(-34866))
        N = -1007246+1007256
        _U.fn_86_cell_U[O] = N
        N = _U.fn25
        O = N(_U.fn29(-35297))
        N = _U.fn_86_cell_G
        _U.fn_86_cell_U[O] = N
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34817)))
        _U.fn_86_cell_O = N
        N = _U.fn25
        _ = N(_U.fn29(-35236))
        N = UDim2[(_U.fn25(_U.fn29(-35252)))]
        _U.fn_86_cell_O[_] = N(1,0,1,0)
        N = _U.fn25
        _ = N(_U.fn29(-34760))
        N = 834709-834708
        _U.fn_86_cell_O[_] = N
        N = _U.fn25
        _ = N(_U.fn29(-34789))
        N = _U.fn25
        _U.fn_86_cell_O[_] = (N(_U.fn29(-35285)))
        N = _U.fn25
        _ = N(_U.fn29(-34827))
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.fn_86_cell_O[_] = N(255,255,255)
        N = _U.fn25
        _ = N(_U.fn29(-34984))
        N = true
        _U.fn_86_cell_O[_] = N
        N = _U.fn25
        _ = N(_U.fn29(-35343))
        N = (Enum[(_U.fn25(_U.fn29(-35343)))])[(_U.fn25(_U.fn29(-35183)))]
        _U.fn_86_cell_O[_] = N
        N = _U.fn25
        _ = N(_U.fn29(-35297))
        N = _U.fn_86_cell_U
        _U.fn_86_cell_O[_] = N
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _ = N(255,0,0)
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        L = N(0,255,0)
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        S = N(0,0,255)
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        V = N(255,255,0)
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        C6 = N(255,0,255)
        N = Color3[(_U.fn25(_U.fn29(-35016)))]
        _U.fn_86_cell__ = {_,L,S,V,C6,N(0,255,255)}
        N = C.task
        N = (N[(_U.fn25(_U.fn29(-35053)))])(function()
            local G, I, L, N, O, P, U
            N = -455264- -455265
            G = 40
            U = 1
            O = U<0
            I = N-U
            while true do
                I = I+U
                N = I<=G
                N = not O and N
                N = (O and (I>=G)) or N
                if not (N) then break end
                N = _U.fn25
                L = N(_U.fn29(-35328))
                N = _U.fn_86_cell__[(math[(_U.fn25(_U.fn29(-35030)))])(#_U.fn_86_cell__)]
                _U.fn_86_cell_U[L] = N
                N = _U.fn25
                L = N(_U.fn29(-34827))
                N = _U.fn_86_cell__[(math[(_U.fn25(_U.fn29(-35030)))])(#_U.fn_86_cell__)]
                _U.fn_86_cell_O[L] = N
                N = _U.fn25
                L = N(_U.fn29(-35160))
                N = UDim2[(_U.fn25(_U.fn29(-35252)))]
                _U.fn_86_cell_U[L] = (N(0,(math[(_U.fn25(_U.fn29(-35030)))])(-30,30),0,(math[(_U.fn25(_U.fn29(-35030)))])(-30,30)))
                N = C.task
                N = (N[(_U.fn25(_U.fn29(-35233)))])(0.05)
            end
            N = _U.fn25
            I = N(_U.fn29(-35160))
            N = UDim2[(_U.fn25(_U.fn29(-35252)))]
            _U.fn_86_cell_U[I] = N(0,0,0,0)
            P = _U.u_H610
            N = "Create"
            N = P[N]
            N = N(P,_U.fn_86_cell_U,(TweenInfo[(_U.fn25(_U.fn29(-35252)))])((1011601+-1011600.5)),{[(_U.fn25(_U.fn29(-34760)))]=1})
            N:Play()
            P = _U.u_H610
            N = "Create"
            N = P[N]
            N = N(P,_U.fn_86_cell_O,(TweenInfo[(_U.fn25(_U.fn29(-35252)))])((471121+-471120.5)),{[(_U.fn25(_U.fn29(-35115)))]=1})
            N:Play()
            N = C.task
            N = (N[(_U.fn25(_U.fn29(-35233)))])(((626412.5-803510)- -177098))
            N = "Destroy"
            P = _U.fn_86_cell_G
            N = P[N]
            N = N(P)
        end)
        return
    end
end

function _F.fn_87()
    local G, I, N, P
    N = C.workspace
    I = (N[(_U.fn25(_U.fn29(-35075)))])
    if not I then
        return
    else
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35131)))
        G = N
        N = _U.fn25(_U.fn29(-35297))
        G[N] = I
        N = _U.fn25(_U.fn29(-35293))
        G[N] = -1
        N = _U.fn25(_U.fn29(-34885))
        G[N] = 1
        N = _U.fn25(_U.fn29(-35282))
        G[N] = -1
        P = _U.u_H617
        N = "AddItem"
        N = P[N]
        N = N(P,G,4)
        return
    end
end

function _F.fn_88()
    local G, I, N, P, U
    P = _U.u_H619
    N = "FindFirstChild"
    N = P[N]
    N = N(P,_U.fn25(_U.fn29(-35330)))
    I = N
    if not I then
        return
    else
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34799)))
        G = N
        N = _U.fn25(_U.fn29(-35225))
        G[N] = (_U.fn25(_U.fn29(-35195)))
        P = _U.fn25
        N = P(_U.fn29(-34870))
        G[N] = P
        N = _U.fn25(_U.fn29(-34976))
        G[N] = 999
        N = _U.fn25(_U.fn29(-35297))
        G[N] = I
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35038)))
        U = N
        N = _U.fn25(_U.fn29(-35236))
        U[N] = (UDim2[(_U.fn25(_U.fn29(-35252)))])(1,0,1,0)
        N = _U.fn25(_U.fn29(-35328))
        U[N] = (Color3[(_U.fn25(_U.fn29(-35016)))])(0,0,0)
        N = _U.fn25(_U.fn29(-35242))
        U[N] = 0
        N = _U.fn25(_U.fn29(-35297))
        U[N] = G
        N = "AddItem"
        P = _U.u_H617
        N = P[N]
        N = N(P,G,3)
        return
    end
end

function _F.fn_89()
    local N
    N = C.os
    N = (N[(_U.fn25(_U.fn29(-34747)))])()
    _U.fn_89_cell_I = N
    N = C.task
    N = (N[(_U.fn25(_U.fn29(-35053)))])(function()
        local I, N
        while true do
            I = ((os[(_U.fn25(_U.fn29(-34747)))])()-_U.fn_89_cell_I)<10
            N = I
            if I then
                N = (not (_G[(_U.fn25(_U.fn29(-35142)))]))
            end
            if not (N) then break end
            N = "pcall"
            N = C[N](function()
            local I, N
            N = _U.fn25
            I = N(_U.fn29(-35151))
            N = Color3[(_U.fn25(_U.fn29(-35016)))]
            _U.u_H613[I] = (N((math[(_U.fn25(_U.fn29(-35030)))])(0,255),(math[(_U.fn25(_U.fn29(-35030)))])(0,255),(math[(_U.fn25(_U.fn29(-35030)))])(0,255)))
        end)
            N = C.task
            N = (N[(_U.fn25(_U.fn29(-35233)))])(0.2)
        end
        N = _U.u_H640((_U.u_H621[(_U.fn25(_U.fn29(-35353)))]))
    end)
end

function _F.fn_90()
    local N
end

function _F.fn_91()
    local N
    N = _U.fn25(_U.fn29(-35018))
    _U.fn_91_cell_I = N
    N = "pcall"
    N = C[N](function()
        local G, N
        G = _U.u_H646:GetFlag(_U.fn25(_U.fn29(-35360)))
        N = G
        if not (G) then
            N = (_U.fn25(_U.fn29(-35018)))
        end
        _U.fn_91_cell_I = N
    end)
    N = _U.fn_91_cell_I
    if N~=(_U.fn25(_U.fn29(-35018))) then
        N = _U.u_H641(_U.fn_91_cell_I)
        N = _U.u_H627((_U.fn25(_U.fn29(-34784))),_U.fn25(_U.fn29(-35112)))
    else
        N = _U.u_H627((_U.fn25(_U.fn29(-34784))),_U.fn25(_U.fn29(-35029)))
    end
end

function _F.fn_92(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-35024))
    N = arg1
    _U.u_H621[G] = N
    N = _U.u_H621
    if N[(_U.fn25(_U.fn29(-34912)))] then
        N = _U.u_H645()
        N = _U.fn25
        G = N(_U.fn29(-34912))
        N = true
        _U.u_H621[G] = N
        N = _U.u_H644()
    end
end

function _F.fn_93(arg1)
    local G, N
    N = _U.fn25
    G = N(_U.fn29(-34959))
    N = arg1
    _U.u_H621[G] = N
end

function _F.fn_94(arg1)
    local G, I, N
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-34912))
    N = I
    _U.u_H621[G] = N
    if I then
        N = _U.u_H644()
    else
        N = _U.u_H645()
    end
end

function _F.fn_95()
    local G, I, N, U
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChild(_U.fn25(_U.fn29(-34812))))
    end
    G = N
    if G then
        N = _U.fn25
        U = N(_U.fn29(-35061))
        N = G[(_U.fn25(_U.fn29(-35346)))]
        _U.u_H621[U] = N
        N = _U.u_H627((_U.fn25(_U.fn29(-35286))),_U.fn25(_U.fn29(-35066)))
    end
end

function _F.fn_96()
    local G, I, N
    N = _U.u_H621[(_U.fn25(_U.fn29(-35061)))]
    if not N then
        N = _U.u_H627((_U.fn25(_U.fn29(-35210))),_U.fn25(_U.fn29(-34751)))
        return
    else
        N = _U.u_H619
        I = (N[(_U.fn25(_U.fn29(-35035)))])
        N = I
        if I then
            N = (I:FindFirstChild(_U.fn25(_U.fn29(-34812))))
        end
        G = N
        if G then
            N = _U.fn25(_U.fn29(-35346))
            G[N] = (_U.u_H621[(_U.fn25(_U.fn29(-35061)))])
            N = _U.u_H627((_U.fn25(_U.fn29(-35210))),_U.fn25(_U.fn29(-34822)))
        end
        return
    end
end

function _F.fn_97()
    local G, I, N, P, U
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChild(_U.fn25(_U.fn29(-34812))))
    end
    G = N
    if not G then
        return
    else
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35347)))
        U = N
        N = _U.fn25(_U.fn29(-35249))
        U[N] = (Vector3[(_U.fn25(_U.fn29(-35252)))])(0,20,0)
        N = _U.fn25(_U.fn29(-35127))
        U[N] = (Vector3[(_U.fn25(_U.fn29(-35252)))])(0,(math[(_U.fn25(_U.fn29(-34774)))]),0)
        N = _U.fn25(_U.fn29(-35297))
        U[N] = G
        P = _U.u_H617
        N = "AddItem"
        N = P[N]
        N = N(P,U,5)
        return
    end
end

function _F.fn_98()
    local G, I, N, P, U
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChild(_U.fn25(_U.fn29(-34812))))
    end
    G = N
    if not G then
        return
    else
        N = C.Instance
        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35245)))
        U = N
        N = _U.fn25(_U.fn29(-34967))
        U[N] = (Vector3[(_U.fn25(_U.fn29(-35252)))])(0,300,0)
        N = _U.fn25(_U.fn29(-34794))
        U[N] = (Vector3[(_U.fn25(_U.fn29(-35252)))])(0,(math[(_U.fn25(_U.fn29(-34774)))]),0)
        N = _U.fn25(_U.fn29(-35297))
        U[N] = G
        P = _U.u_H617
        N = "AddItem"
        N = P[N]
        N = N(P,U,2)
        return
    end
end

function _F.fn_99()
    local I, N
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChild(_U.fn25(_U.fn29(-34812))))
    end
    _U.fn_99_cell_G = N
    N = _U.fn_99_cell_G
    if not N then
        return
    else
        N = "pcall"
        N = C[N](function()
            local I, N
            N = _U.fn25
            I = N(_U.fn29(-34967))
            N = Vector3[(_U.fn25(_U.fn29(-35252)))]
            _U.fn_99_cell_G[I] = (N((math[(_U.fn25(_U.fn29(-35030)))])(-500,500),500,(math[(_U.fn25(_U.fn29(-35030)))])(-500,500)))
        end)
        return
    end
end

function _F.fn_100()
    local I, N
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChildOfClass(_U.fn25(_U.fn29(-35215))))
    end
    _U.fn_100_cell_G = N
    if _U.fn_100_cell_G then
        N = "pcall"
        N = C[N](function()
            local I, N
            N = _U.fn25
            I = N(_U.fn29(-34942))
            N = 651299379%12524988
            _U.fn_100_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35023))
            N = 15572-15569
            _U.fn_100_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35302))
            N = 134337+-134334
            _U.fn_100_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35079))
            N = 2499731586%15058624
            _U.fn_100_cell_G[I] = N
        end)
    end
end

function _F.fn_101()
    local I, N
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChildOfClass(_U.fn25(_U.fn29(-35215))))
    end
    _U.fn_101_cell_G = N
    if _U.fn_101_cell_G then
        N = "pcall"
        N = C[N](function()
            local I, N
            N = _U.fn25
            I = N(_U.fn29(-34942))
            N = 23374.5-23374
            _U.fn_101_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35023))
            N = 300173+(-1310953.5- -1010781)
            _U.fn_101_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35302))
            N = -81041+81041.5
            _U.fn_101_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35079))
            N = -790825+(46427+744398.5)
            _U.fn_101_cell_G[I] = N
        end)
    end
end

function _F.fn_102()
    local I, N
    N = _U.u_H619
    I = (N[(_U.fn25(_U.fn29(-35035)))])
    N = I
    if I then
        N = (I:FindFirstChildOfClass(_U.fn25(_U.fn29(-35215))))
    end
    _U.fn_102_cell_G = N
    if _U.fn_102_cell_G then
        N = "pcall"
        N = C[N](function()
            local I, N
            N = _U.fn25
            I = N(_U.fn29(-34942))
            N = 12978+-12977
            _U.fn_102_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35023))
            N = 811549+-811548
            _U.fn_102_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35302))
            N = -482622- -482623
            _U.fn_102_cell_G[I] = N
            N = _U.fn25
            I = N(_U.fn29(-35079))
            N = -96140+96141
            _U.fn_102_cell_G[I] = N
        end)
    end
end

function _F.fn_103(arg1)
    local G, I, N
    I = arg1
    N = _U.fn25
    G = N(_U.fn29(-35008))
    N = I
    _U.u_H621[G] = N
    if I then
        N = _U.u_H642()
    else
        N = _U.u_H643()
    end
end

function _F.fn_104()
    local G, I, L, N, O, P, S, U, _
    P = _U.u_H619
    N = "FindFirstChild"
    N = P[N]
    N = N(P,_U.fn25(_U.fn29(-35330)))
    I = N
    if I then
        N = "ipairs"
        L = _U.fn25(_U.fn29(-34752))
        _ = {C[N]({L,_U.fn25(_U.fn29(-35195))})}
        G = _[2]
        N = _[1]
        O = N
        U = _[3]
        while true do
            U,L = O(G,U)
            if not (U) then break end
            S = I:FindFirstChild(L)
            if S then
                S:Destroy()
            end
        end
    end
    _U.u_H627((_U.fn25(_U.fn29(-34851))),_U.fn25(_U.fn29(-34766)))
end

function _F.fn_105()
    local N
    N = _U.u_H637((_U.u_H621[(_U.fn25(_U.fn29(-34863)))]))
    N = _U.u_H638((_U.u_H621[(_U.fn25(_U.fn29(-35218)))]))
    N = _U.u_H639((_U.u_H621[(_U.fn25(_U.fn29(-35058)))]))
    N = _U.u_H621
    if N[(_U.fn25(_U.fn29(-35353)))] then
        N = _U.u_H640(true)
    end
    N = _U.u_H627((_U.fn25(_U.fn29(-34851))),_U.fn25(_U.fn29(-34884)))
end

function _F.fn_106()
    local N
    N = "pcall"
    N = C[N](function()
        local N, P
        P = _U.u_H614
        N = "Teleport"
        N = P[N]
        N = N(P,(game[(_U.fn25(_U.fn29(-34915)))]),_U.u_H619)
    end)
end

function _F.serverHop()
    local N
    N = game[(_U.fn25(_U.fn29(-35103)))]
    if N==(_U.fn25(_U.fn29(-35018))) then
        N = _U.u_H627((_U.fn25(_U.fn29(-34911))),_U.fn25(_U.fn29(-35294)))
        return
    else
        N = "pcall"
        N = C[N](function()
            local N, P
            P = _U.u_H614
            N = "TeleportToPlaceInstance"
            N = P[N]
            N = N(P,(game[(_U.fn25(_U.fn29(-34915)))]),(game[(_U.fn25(_U.fn29(-35103)))]),_U.u_H619)
        end)
        return
    end
end

function _F.fn_108()
    local N
    N = "pcall"
    N = C[N](_F.serverHop_2)
end

function _F.copyToClipboard_2()
    local N
    N = game[(_U.fn25(_U.fn29(-35103)))]
    if N==(_U.fn25(_U.fn29(-35018))) then
        N = _U.u_H627((_U.fn25(_U.fn29(-34911))),_U.fn25(_U.fn29(-34940)))
        return
    else
        N = "setclipboard"
        if C[N] then
            N = "pcall"
            N = C[N](setclipboard,(game[(_U.fn25(_U.fn29(-35103)))]))
        end
        N = _U.u_H627((_U.fn25(_U.fn29(-34938))),_U.fn25(_U.fn29(-35000)))
        return
    end
end

function _F.copyToClipboard_3()
    local N
    N = "setclipboard"
    if C[N] then
        N = "pcall"
        N = C[N](setclipboard,tostring((game[(_U.fn25(_U.fn29(-34915)))])))
    end
    N = _U.u_H627((_U.fn25(_U.fn29(-34938))),_U.fn25(_U.fn29(-34834)))
end

function _F.fn_111()
    local G, I, N, U
    N = "pcall"
    U = {C[N](_F.fn_138)}
    N = U[1]
    I = U[2]
    G = N
    N = G
    if G then
        N = (I==true)
    end
    return N
end

function _F.fn_112()
    local N
    N = _U.u_H62
    _U.u_H62 = (N+1)
end

function _F.fn_115()
    local N, P
    while true do
        if not (true) then break end
        N = "newproxy"
        P = C[N]
        N = "c9"
        C[N] = P
        N = C.wait
        N(10)
    end
end

function _F.fn_116()
    local N, P
    N = "game"
    P = C[N]
    N = "GetService"
    N = P[N]
    N = N(P,_U.fn29(-35250))
end

function _F.fn_118()
    local B6, C6, D6, F6, G, G6, I, I6, J6, K6, L, N, N6, O, O6, P, P6, R6, S, T6, U, U6, V, W6, X6, Y6, Z6, _, _6
    N = game[(_U.fn25(_U.fn29(-35290)))]
    I = (N==(_U.fn25(_U.fn29(-35351))))
    N = workspace[(_U.fn25(_U.fn29(-35290)))]
    G = (N==(_U.fn25(_U.fn29(-35303))))
    N = C.typeof
    U = N(((Enum[(_U.fn25(_U.fn29(-34829)))])[(_U.fn25(_U.fn29(-34801)))]))
    N = _U.fn25
    U = (U==(N(_U.fn29(-34973))))
    N = ((Enum[(_U.fn25(_U.fn29(-34829)))])[(_U.fn25(_U.fn29(-34801)))])[(_U.fn25(_U.fn29(-35013)))]
    O = (N==256)
    N = C.typeof
    _ = N((game[(_U.fn25(_U.fn29(-34946)))]))
    N = _U.fn25
    _ = (_==(N(_U.fn29(-34846))))
    N = C.typeof
    L = N((workspace[(_U.fn25(_U.fn29(-34946)))]))
    N = _U.fn25
    S = N(_U.fn29(-34846))
    N = "game"
    L = (L==S)
    P = C[N]
    N = "GetService"
    N = P[N]
    N = N(P,_U.fn25(_U.fn29(-35111)))
    S = N
    N = S[(_U.fn25(_U.fn29(-35290)))]
    P = N==(_U.fn25(_U.fn29(-35111)))
    N = C.typeof
    V = P
    C6 = N((S[(_U.fn25(_U.fn29(-34928)))]))
    N = _U.fn25
    P6 = N(_U.fn29(-34846))
    N = "IsClient"
    C6 = (C6==P6)
    N = S[N]
    N = N(S)
    P6 = (N~=S:IsServer())
    N = C.Instance
    N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
    D6 = N
    B6 = typeof(D6)==(_U.fn25(_U.fn29(-34998)))
    N = B6
    if B6 then
        N = (D6[(_U.fn25(_U.fn29(-35290)))])==(_U.fn25(_U.fn29(-34765)))
    end
    B6 = N
    D6:Destroy()
    N = C.workspace
    F6 = N:GetFullName()
    N = _U.fn25
    P = F6==(N(_U.fn29(-35303)))
    N = C.CFrame
    F6 = P
    P = N[(_U.fn25(_U.fn29(-35252)))]
    N = P(1,2,3)
    W6 = N
    R6 = (W6[(_U.fn25(_U.fn29(-34930)))])==1
    N = R6
    if R6 then
        N6 = P
        X6 = (W6[(_U.fn25(_U.fn29(-35263)))])==2
        R6 = X6
        if X6 then
            R6 = ((W6[(_U.fn25(_U.fn29(-35240)))])==3)
        end
        N = R6
    end
    R6 = N
    N = C.workspace
    P = N[(_U.fn25(_U.fn29(-35239)))]
    N = C.task
    N = (N[(_U.fn25(_U.fn29(-35233)))])(0.1)
    N = C.workspace
    N = (N[(_U.fn25(_U.fn29(-35239)))])-P
    P = N>0
    N = "pcall"
    I6 = P
    P = C[N]
    U6 = {P(function()
        local N, P
        N = "game"
        P = C[N]
        N = "GetService"
        N = P[N]
        N = N(P,_U.fn25(_U.fn29(-34845)))
        return N:GenerateGUID(false)
    end)}
    N = U6[1]
    G6 = N
    N = G6
    J6 = U6[2]
    if G6 then
        O6 = P
        T6 = type(J6)
        K6 = {_U.fn29(-35354)}
        Y6 = T6==_U.fn25(table.unpack(K6))
        U6 = Y6
        if Y6 then
            _6 = P
            T6 = #J6==36
            Y6 = T6
            if T6 then
                Z6 = J6:sub(9,9)
                K6 = _U.fn25(_U.fn29(-34798))
                Y6 = (Z6==K6)
            end
            U6 = Y6
        end
        N = U6
    end
    U6 = N
    N = -998732
    O6 = {I,G,U,O,_,L,V,C6,P6,B6,F6,R6,I6,U6}
    P = N+998732
    N = "ipairs"
    Y6 = P
    Z6 = {C[N](O6)}
    N = Z6[1]
    T6 = Z6[3]
    _6 = Z6[2]
    Z6 = N
    while true do
        T6,K6 = Z6(_6,T6)
        if not (T6) then break end
        if K6 then
            Y6 = (Y6+1)
        end
    end
    if Y6<#O6 then
        _U.u_H64 = true
    end
end

function _F.fn_124()
    local N
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        N = "pcall"
        N = C[N](function()
            local N, P
            N = "renderConn"
            P = C[N]
            N = "Disconnect"
            N = P[N]
            N = N(P)
        end)
        return
    else
        N = "pcall"
        N = C[N](_U.u_H631)
        return
    end
end

function _F.fn_125()
    local G, I, N
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        return
    else
        N = _U.u_H621
        if N[(_U.fn25(_U.fn29(-34862)))] then
            N = _U.u_H619
            I = (N[(_U.fn25(_U.fn29(-35035)))])
            if I then
                N = _U.fn25
                G = (I:FindFirstChildOfClass(N(_U.fn29(-35215))))
                if G then
                    N = (Enum[(_U.fn25(_U.fn29(-34922)))])[(_U.fn25(_U.fn29(-35041)))]
                    G:ChangeState(N)
                end
            end
        end
        return
    end
end

function _F.fn_126(arg1)
    local G, N, P
    _U.fn_126_cell_I = arg1
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        return
    else
        G = _U.u_H621[(_U.fn25(_U.fn29(-35221)))]
        N = G
        if G then
            N = (_U.fn_126_cell_I[(_U.fn25(_U.fn29(-35035)))])
        end
        if N then
            N = "pcall"
            N = C[N](_U.u_H630,_U.fn_126_cell_I,(_U.fn_126_cell_I[(_U.fn25(_U.fn29(-35035)))]))
        end
        N = _U.fn_126_cell_I
        P = N[(_U.fn25(_U.fn29(-35323)))]
        N = "Connect"
        N = P[N]
        N = N(P,function(arg1)
            local I, N
            I = arg1
            N = C.task
            N = (N[(_U.fn25(_U.fn29(-35233)))])((-953084+(1370737.5-417653)))
            N = C._G
            if N[(_U.fn25(_U.fn29(-35142)))] then
                return
            else
                N = _U.u_H621
                if N[(_U.fn25(_U.fn29(-35221)))] then
                    N = "pcall"
                    N = C[N](_U.u_H630,_U.fn_126_cell_I,I)
                end
                return
            end
        end)
        return
    end
end

function _F.fn_127(arg1)
    local N
    _U.fn_127_cell_I = arg1
    N = _U.u_H628(_U.fn_127_cell_I)
    N = _U.u_H624
    if N[_U.fn_127_cell_I] then
        N = "pcall"
        N = C[N](function()
            local N, P
            N = _U.u_H624
            P = N[_U.fn_127_cell_I]
            N = "Disconnect"
            N = P[N]
            N = N(P)
        end)
        N = _U.fn_127_cell_I
        _U.u_H624[N] = nil
    end
end

function _F.fn_128()
    local N
    N = C.task
    N = (N[(_U.fn25(_U.fn29(-35233)))])(1)
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        return
    else
        N = _U.u_H637((_U.u_H621[(_U.fn25(_U.fn29(-34863)))]))
        N = _U.u_H638((_U.u_H621[(_U.fn25(_U.fn29(-35218)))]))
        N = _U.u_H639((_U.u_H621[(_U.fn25(_U.fn29(-35058)))]))
        N = _U.u_H621
        if N[(_U.fn25(_U.fn29(-35353)))] then
            N = _U.u_H640(true)
        end
        return
    end
end

function _F.antiAfk()
    local N
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        return
    else
        N = _U.u_H621
        if N[(_U.fn25(_U.fn29(-34868)))] then
            N = "pcall"
            N = C[N](function()
                local N, P
                N = "CaptureController"
                P = _U.u_H615
                N = P[N]
                N = N(P)
                P = _U.u_H615
                N = "ClickButton2"
                N = P[N]
                N = N(P,(Vector2[(_U.fn25(_U.fn29(-35252)))])())
            end)
        end
        return
    end
end

function _F.fn_130()
    local N
    N = C.task
    N = (N[(_U.fn25(_U.fn29(-35233)))])(1)
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        return
    else
        N = _U.u_H637((_U.u_H621[(_U.fn25(_U.fn29(-34863)))]))
        N = _U.u_H638((_U.u_H621[(_U.fn25(_U.fn29(-35218)))]))
        N = _U.u_H639((_U.u_H621[(_U.fn25(_U.fn29(-35058)))]))
        N = _U.u_H621
        if N[(_U.fn25(_U.fn29(-35353)))] then
            N = _U.u_H640(true)
        end
        N = _U.u_H621
        if N[(_U.fn25(_U.fn29(-35221)))] then
            N = "pcall"
            N = C[N](_U.u_H632)
        end
        return
    end
end

function _F.fn_131()
    local G, I, N, O, P, U, _
    N = C._G
    if N[(_U.fn25(_U.fn29(-35142)))] then
        return
    else
        N = "_G"
        P = C[N]
        N = _U.fn25
        I = N(_U.fn29(-35142))
        N = true
        P[I] = N
        N = _U.u_H629()
        N = _U.u_H645()
        N = _U.u_H643()
        if _U.u_H660 then
            N = "pcall"
            N = C[N](function()
                local N, P
                N = "Disconnect"
                P = _U.u_H660
                N = P[N]
                N = N(P)
            end)
        end
        N = "pairs"
        P = C[N]
        O = {P(_U.u_H624)}
        N = O[1]
        U = N
        G = O[3]
        I = O[2]
        while true do
            G,_ = U(I,G)
            if not (G) then break end
            _ = P
            pcall(function()
                local N, P
                N = "Disconnect"
                P = _U.fn_131__
                N = P[N]
                N = N(P)
            end)
        end
        _U.u_H624 = {}
        pcall(function()
            local uH646, N, P
            uH646 = _U.u_H646
            N = uH646
            if uH646 then
                N = (_U.u_H646[(_U.fn25(_U.fn29(-35124)))])
            end
            if N then
                N = "Destroy"
                P = _U.u_H646
                N = P[N]
                N = N(P)
            end
        end)
        return
    end
end

function _F.fn_136()
    local N
end

function _F.fn_1()
    local N, P
    P = _U.u_H621
    N = "Set"
    N = P[N]
    N = N(P,_U.fn25())
end

function _F.fn_123()
    local B6, C6, D6, G, I, L, N, P, P6, S, U, V, _
    N = "ipairs"
    _ = workspace.GetDescendants
    U = {C[N](_(workspace))}
    N = U[1]
    I = U[2]
    G = U[3]
    U = N
    while true do
        G,_ = U(I,G)
        if not (G) then break end
        if _:IsA(_U.fn25(_U.fn29(-34949))) then
            P = _[(_U.fn25(_U.fn29(-35225)))]
            L = P:lower()
            V = not ((_U.u_H634[(_U.fn25(_U.fn29(-35266)))])[(_U.fn25(_U.fn29(-35314)))])
            S = V
            if V then
                D6 = P
                C6 = P
                B6 = L:find(_U.fn25(_U.fn29(-34831)))
                P6 = B6
                if B6 then
                    P6 = (L:find(_U.fn25(_U.fn29(-35046))))
                end
                V = P6
                if not (P6) then
                    V = (L:find(_U.fn25(_U.fn29(-35314))))
                end
                P = C6
                S = V
            end
            if S then
                P = _U.u_H634[(_U.fn25(_U.fn29(-35266)))]
                V = _U.fn25(_U.fn29(-35314))
                P[V] = _
            else
                V = not ((_U.u_H634[(_U.fn25(_U.fn29(-35266)))])[(_U.fn25(_U.fn29(-34755)))])
                S = V
                if V then
                    D6 = P
                    C6 = P
                    B6 = L:find(_U.fn25(_U.fn29(-34958)))
                    P6 = B6
                    if B6 then
                        P6 = (L:find(_U.fn25(_U.fn29(-35046))))
                    end
                    V = P6
                    if not (P6) then
                        V = (L:find(_U.fn25(_U.fn29(-34755))))
                    end
                    P = C6
                    S = V
                end
                if S then
                    P = _U.u_H634[(_U.fn25(_U.fn29(-35266)))]
                    V = _U.fn25(_U.fn29(-34755))
                    P[V] = _
                else
                    V = not ((_U.u_H634[(_U.fn25(_U.fn29(-35266)))])[(_U.fn25(_U.fn29(-35071)))])
                    S = V
                    if V then
                        D6 = P
                        C6 = P
                        B6 = L:find(_U.fn25(_U.fn29(-35315)))
                        P6 = B6
                        if B6 then
                            P6 = (L:find(_U.fn25(_U.fn29(-35046))))
                        end
                        V = P6
                        if not (P6) then
                            V = (L:find(_U.fn25(_U.fn29(-35071))))
                        end
                        S = V
                        P = C6
                    end
                    if S then
                        P = _U.u_H634[(_U.fn25(_U.fn29(-35266)))]
                        V = _U.fn25(_U.fn29(-35071))
                        P[V] = _
                    else
                        V = not ((_U.u_H634[(_U.fn25(_U.fn29(-35266)))])[(_U.fn25(_U.fn29(-34830)))])
                        S = V
                        if V then
                            S = (L:find(_U.fn25(_U.fn29(-34830))))
                        end
                        if S then
                            P = _U.u_H634[(_U.fn25(_U.fn29(-35266)))]
                            V = _U.fn25(_U.fn29(-34830))
                            P[V] = _
                        else
                            V = not ((_U.u_H634[(_U.fn25(_U.fn29(-35266)))])[(_U.fn25(_U.fn29(-35083)))])
                            S = V
                            if V then
                                C6 = P
                                P6 = L:find(_U.fn25(_U.fn29(-35083)))
                                V = P6
                                if not (P6) then
                                    V = (L:find(_U.fn25(_U.fn29(-34969))))
                                end
                                S = V
                            end
                            if S then
                                P = _U.u_H634[(_U.fn25(_U.fn29(-35266)))]
                                V = _U.fn25(_U.fn29(-35083))
                                P[V] = _
                            end
                        end
                    end
                end
            end
        end
    end
end

function _F.serverHop_2()
    local C6, G, I, L, N, O, P, P6, S, U, V, _
    local _s = 103
    while _s do
        if _s == 103 then
            G = P
            I = syn
            if syn then _s = 178 else _s = 34 end
        elseif _s == 178 then
            I = (syn[(_U.fn25(_U.fn29(-35135)))])
            _s = 34
        elseif _s == 34 then
            P = G
            N = I
            if I then _s = 271 else _s = 311 end
        elseif _s == 271 then
            I = N
            if not I then _s = 609 else _s = 172 end
        elseif _s == 311 then
            O = P
            G = P
            U = http
            if http then _s = 894 else _s = 514 end
        elseif _s == 609 then
            N = _U.u_H627((_U.fn25(_U.fn29(-34911))),_U.fn25(_U.fn29(-34759)))
            N = {}
            _s = nil
        elseif _s == 172 then
            U = _U.fn25(_U.fn29(-34745))
            _ = _U.fn25(_U.fn29(-35197))
            L = game[(_U.fn25(_U.fn29(-34915)))]
            _U.fn25(_U.fn29(-34826))
            N = {[U]=(_..O),[(_U.fn25(_U.fn29(-35246)))]=(_U.fn25(_U.fn29(-35125)))}
            G = I(N)
            U = not G
            N = U
            if U then _s = 677 else _s = 59 end
        elseif _s == 894 then
            U = (http[(_U.fn25(_U.fn29(-35135)))])
            _s = 514
        elseif _s == 514 then
            I = U
            P = O
            if U then _s = 893 else _s = 952 end
        elseif _s == 677 then
            if N then _s = 756 else _s = 652 end
        elseif _s == 59 then
            N = (not (G[(_U.fn25(_U.fn29(-34848)))]))
            _s = 677
        elseif _s == 893 then
            N = I
            _s = 271
        elseif _s == 952 then
            O = P
            U = http_request
            if http_request then _s = 250 else _s = 392 end
        elseif _s == 756 then
            N = {}
            _s = nil
        elseif _s == 652 then
            P = _U.u_H612
            N = "JSONDecode"
            N = P[N]
            N = N(P,(G[(_U.fn25(_U.fn29(-34848)))]))
            U = N
            O = not U
            N = O
            if O then _s = 713 else _s = 214 end
        elseif _s == 250 then
            I = U
            _s = 893
        elseif _s == 392 then
            U = request
            _s = 250
        elseif _s == 713 then
            if N then _s = 910 else _s = 1018 end
        elseif _s == 214 then
            N = (not (U[(_U.fn25(_U.fn29(-35123)))]))
            _s = 713
        elseif _s == 910 then
            N = {}
            _s = nil
        elseif _s == 1018 then
            N = "ipairs"
            V = _U.fn25(_U.fn29(-35123))
            S = {C[N](U[V])}
            N = S[1]
            L = N
            O = S[2]
            _ = S[3]
            _s = 197
        elseif _s == 197 then
            _,V = L(O,_)
            if _ then _s = 751 else _s = 731 end
        elseif _s == 751 then
            P6 = (V[(_U.fn25(_U.fn29(-35175)))])<(V[(_U.fn25(_U.fn29(-35206)))])
            C6 = P6
            if P6 then _s = 346 else _s = 874 end
        elseif _s == 731 then
            N = {}
            _s = nil
        elseif _s == 346 then
            C6 = (V[(_U.fn25(_U.fn29(-34931)))])~=(game[(_U.fn25(_U.fn29(-35103)))])
            _s = 874
        elseif _s == 874 then
            if C6 then _s = 907 else _s = 430 end
        elseif _s == 907 then
            N = {}
            _U.u_H614:TeleportToPlaceInstance((game[(_U.fn25(_U.fn29(-34915)))]),(V[(_U.fn25(_U.fn29(-34931)))]),_U.u_H619)
            _s = nil
        elseif _s == 430 then
            _s = 197
        else
            _s = nil
        end
    end
    if N then return table.unpack(N) end
end

function _F.fn_138()
    local H6 = {}
    local A6, B6, C6, D6, E6, F6, G, G6, I, J6, K6, L, N, N6, O, O6, P, P6, R6, S, T6, U, U6, V, W6, X6, Z6, _, _6
    N = C.game
    I = N:GetService(_U.fn25(_U.fn29(-35107)))
    N = _U.fn25
    P = I[(N(_U.fn29(-35122)))]
    I = P
    G = typeof(I)~=(_U.fn25(_U.fn29(-34998)))
    N = G
    if not (G) then
        N = (I[(_U.fn25(_U.fn29(-35290)))])~=(_U.fn25(_U.fn29(-34978)))
    end
    if N then
        return P
    else
        G = (type((I[(_U.fn25(_U.fn29(-34770)))])))~=(_U.fn25(_U.fn29(-35209)))
        N = G
        if not (G) then
            N = ((I[(_U.fn25(_U.fn29(-34770)))])<=0)
        end
        if N then
            return P
        else
            G = (type((I[(_U.fn25(_U.fn29(-35253)))])))~=(_U.fn25(_U.fn29(-35209)))
            N = G
            if not (G) then
                N = ((I[(_U.fn25(_U.fn29(-35253)))])<0)
            end
            if N then
                return P
            else
                N = _U.fn25
                G = (I[(N(_U.fn29(-35320)))])
                N = C.typeof
                U = N(G)
                N = _U.fn25
                P = U~=(N(_U.fn29(-34973)))
                if P then
                    return P
                else
                    N = G[(_U.fn25(_U.fn29(-35300)))]
                    P = N~=(Enum[(_U.fn25(_U.fn29(-35320)))])
                    if P then
                        return P
                    else
                        N = C.type
                        U = N((G[(_U.fn25(_U.fn29(-35013)))]))
                        N = _U.fn25
                        P = U~=(N(_U.fn29(-35209)))
                        if P then
                            return P
                        else
                            U = (G[(_U.fn25(_U.fn29(-35013)))])<0
                            N = U
                            if not (U) then
                                N = ((G[(_U.fn25(_U.fn29(-35013)))])>4)
                            end
                            if N then
                                return P
                            else
                                U = (type((G[(_U.fn25(_U.fn29(-35225)))])))~=(_U.fn25(_U.fn29(-35354)))
                                N = U
                                if not (U) then
                                    N = ((#(G[(_U.fn25(_U.fn29(-35225)))]))<1)
                                end
                                if N then
                                    return P
                                else
                                    U = G==((Enum[(_U.fn25(_U.fn29(-35320)))])[(_U.fn25(_U.fn29(-34802)))])
                                    N = U
                                    if not (U) then
                                        N = (G==((Enum[(_U.fn25(_U.fn29(-35320)))])[(_U.fn25(_U.fn29(-34847)))]))
                                    end
                                    P = not N
                                    if P then
                                        return P
                                    else
                                        O = (G[(_U.fn25(_U.fn29(-35013)))])~=0
                                        N = O
                                        if O then
                                            N = ((G[(_U.fn25(_U.fn29(-35013)))])~=4)
                                        end
                                        if N then
                                            return P
                                        else
                                            O = (G[(_U.fn25(_U.fn29(-35225)))])~=(_U.fn25(_U.fn29(-34802)))
                                            N = O
                                            if O then
                                                N = (G[(_U.fn25(_U.fn29(-35225)))])~=(_U.fn25(_U.fn29(-34847)))
                                            end
                                            if N then
                                                return P
                                            else
                                                N = "game"
                                                P = C[N]
                                                N = "GetService"
                                                N = P[N]
                                                N = N(P,_U.fn25(_U.fn29(-35256)))
                                                O = N
                                                N = C.typeof
                                                _ = N(O)
                                                N = _U.fn25
                                                P = _~=(N(_U.fn29(-34998)))
                                                if P then
                                                    return P
                                                else
                                                    _ = (type((O[(_U.fn25(_U.fn29(-34910)))])))~=(_U.fn25(_U.fn29(-35354)))
                                                    N = _
                                                    if not (_) then
                                                        N = ((#(O[(_U.fn25(_U.fn29(-34910)))]))<2)
                                                    end
                                                    if N then
                                                        return P
                                                    else
                                                        _ = (type((O[(_U.fn25(_U.fn29(-35186)))])))~=(_U.fn25(_U.fn29(-35354)))
                                                        N = _
                                                        if not (_) then
                                                            N = ((#(O[(_U.fn25(_U.fn29(-35186)))]))<2)
                                                        end
                                                        if N then
                                                            return P
                                                        else
                                                            N = "game"
                                                            P = C[N]
                                                            N = "GetService"
                                                            N = P[N]
                                                            N = N(P,_U.fn25(_U.fn29(-35108)))
                                                            _ = N
                                                            N = C.typeof
                                                            L = N(_)
                                                            N = _U.fn25
                                                            P = L~=(N(_U.fn29(-34998)))
                                                            if P then
                                                                return P
                                                            else
                                                                N = C.typeof
                                                                L = N((_[(_U.fn25(_U.fn29(-35091)))]))
                                                                N = _U.fn25
                                                                P = L~=(N(_U.fn29(-34846)))
                                                                if P then
                                                                    return P
                                                                else
                                                                    N = C.typeof
                                                                    L = N((_[(_U.fn25(_U.fn29(-35121)))]))
                                                                    N = _U.fn25
                                                                    P = L~=(N(_U.fn29(-34846)))
                                                                    if P then
                                                                        return P
                                                                    else
                                                                        N = "game"
                                                                        P = C[N]
                                                                        N = "GetService"
                                                                        N = P[N]
                                                                        N = N(P,_U.fn25(_U.fn29(-34806)))
                                                                        L = N
                                                                        N = C.typeof
                                                                        S = N(L)
                                                                        N = _U.fn25
                                                                        P = S~=(N(_U.fn29(-34998)))
                                                                        if P then
                                                                            return P
                                                                        else
                                                                            N = C.Vector2
                                                                            N = (N[(_U.fn25(_U.fn29(-35252)))])(10000,10000)
                                                                            S = N
                                                                            N = _U.fn25
                                                                            V = N(_U.fn29(-34966))
                                                                            N = 9268-9256
                                                                            V = (L:GetTextSize(V,N,((Enum[(_U.fn25(_U.fn29(-35343)))])[(_U.fn25(_U.fn29(-34952)))]),S))
                                                                            N = _U.fn25
                                                                            C6 = N(_U.fn29(-34773))
                                                                            N = 443931+-443919
                                                                            P = L:GetTextSize(C6,N,((Enum[(_U.fn25(_U.fn29(-35343)))])[(_U.fn25(_U.fn29(-34952)))]),S)
                                                                            N = _U.fn25
                                                                            C6 = P
                                                                            P6 = N(_U.fn29(-34773))
                                                                            N = -42976- -43024
                                                                            P = L:GetTextSize(P6,N,((Enum[(_U.fn25(_U.fn29(-35343)))])[(_U.fn25(_U.fn29(-34952)))]),S)
                                                                            P6 = P
                                                                            D6 = typeof(V)~=(_U.fn25(_U.fn29(-35028)))
                                                                            N = D6
                                                                            if not (D6) then
                                                                                B6 = P
                                                                                F6 = typeof(C6)~=(_U.fn25(_U.fn29(-35028)))
                                                                                D6 = F6
                                                                                if not (F6) then
                                                                                    D6 = (typeof(P6)~=(_U.fn25(_U.fn29(-35028))))
                                                                                end
                                                                                N = D6
                                                                                P = B6
                                                                            end
                                                                            if N then
                                                                                return P
                                                                            else
                                                                                D6 = P
                                                                                B6 = (C6[(_U.fn25(_U.fn29(-34930)))])>(V[(_U.fn25(_U.fn29(-34930)))])
                                                                                N = B6
                                                                                if B6 then
                                                                                    N = (P6[(_U.fn25(_U.fn29(-34930)))])>(C6[(_U.fn25(_U.fn29(-34930)))])
                                                                                end
                                                                                P = not N
                                                                                if P then
                                                                                    return P
                                                                                else
                                                                                    N = "game"
                                                                                    P = C[N]
                                                                                    N = "GetService"
                                                                                    N = P[N]
                                                                                    N = N(P,_U.fn25(_U.fn29(-35174)))
                                                                                    D6 = N
                                                                                    N = _U.fn25
                                                                                    B6 = N(_U.fn29(-34855))
                                                                                    N = math[(_U.fn25(_U.fn29(-35030)))]
                                                                                    N(10000,99999)
                                                                                    B6 = (B6..F6)
                                                                                    N = C.Instance
                                                                                    N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                    F6 = N
                                                                                    N = _U.fn25(_U.fn29(-35297))
                                                                                    F6[N] = workspace
                                                                                    D6:AddTag(F6,B6)
                                                                                    P = D6:GetTagged(B6)
                                                                                    W6 = P
                                                                                    R6 = type(W6)~=(_U.fn25(_U.fn29(-35339)))
                                                                                    N = R6
                                                                                    if not (R6) then
                                                                                        N6 = P
                                                                                        X6 = #W6~=1
                                                                                        R6 = X6
                                                                                        if not (X6) then
                                                                                            R6 = (W6[1]~=F6)
                                                                                        end
                                                                                        N = R6
                                                                                    end
                                                                                    if N then
                                                                                        return F6:Destroy()
                                                                                    else
                                                                                        N = "HasTag"
                                                                                        N = D6[N]
                                                                                        N = N(D6,F6,B6)
                                                                                        if not N then
                                                                                            return F6:Destroy()
                                                                                        else
                                                                                            D6:RemoveTag(F6,B6)
                                                                                            N = #D6:GetTagged(B6)
                                                                                            if N~=0 then
                                                                                                return F6:Destroy()
                                                                                            else
                                                                                                if D6:HasTag(F6,B6) then
                                                                                                    return F6:Destroy()
                                                                                                else
                                                                                                    N = "workspace"
                                                                                                    R6 = C[N]
                                                                                                    N6 = typeof(R6)~=(_U.fn25(_U.fn29(-34998)))
                                                                                                    N = N6
                                                                                                    if not (N6) then
                                                                                                        N = (R6[(_U.fn25(_U.fn29(-35290)))])~=(_U.fn25(_U.fn29(-35303)))
                                                                                                    end
                                                                                                    if N then
                                                                                                        return F6:Destroy()
                                                                                                    else
                                                                                                        N6 = (type((R6[(_U.fn25(_U.fn29(-34995)))])))~=(_U.fn25(_U.fn29(-35209)))
                                                                                                        N = N6
                                                                                                        if not (N6) then
                                                                                                            N = ((R6[(_U.fn25(_U.fn29(-34995)))])<=0)
                                                                                                        end
                                                                                                        if N then
                                                                                                            return F6:Destroy()
                                                                                                        else
                                                                                                            N = "game"
                                                                                                            P = C[N]
                                                                                                            N = "GetService"
                                                                                                            N = P[N]
                                                                                                            N = N(P,_U.fn25(_U.fn29(-35111)))
                                                                                                            N6 = N
                                                                                                            N = C.typeof
                                                                                                            X6 = N(N6)
                                                                                                            N = _U.fn25
                                                                                                            if X6~=(N(_U.fn29(-34998))) then
                                                                                                                return F6:Destroy()
                                                                                                            else
                                                                                                                N = C.type
                                                                                                                X6 = N((N6[(_U.fn25(_U.fn29(-35022)))]))
                                                                                                                N = _U.fn25
                                                                                                                if X6~=(N(_U.fn29(-35113))) then
                                                                                                                    return F6:Destroy()
                                                                                                                else
                                                                                                                    N = "IsClient"
                                                                                                                    N = N6[N]
                                                                                                                    N = N(N6)
                                                                                                                    if N~=true then
                                                                                                                        return F6:Destroy()
                                                                                                                    else
                                                                                                                        N = C.Vector3
                                                                                                                        N = (N[(_U.fn25(_U.fn29(-35252)))])(2,3,4)
                                                                                                                        X6 = N
                                                                                                                        N = C.Vector3
                                                                                                                        N = (N[(_U.fn25(_U.fn29(-35252)))])(5,6,7)
                                                                                                                        J6 = X6:Cross(N)
                                                                                                                        N = C.typeof
                                                                                                                        G6 = N(J6)
                                                                                                                        N = _U.fn25
                                                                                                                        P = G6~=(N(_U.fn29(-34907)))
                                                                                                                        if P then
                                                                                                                            return F6:Destroy()
                                                                                                                        else
                                                                                                                            G6 = (J6[(_U.fn25(_U.fn29(-34930)))])~=-3
                                                                                                                            N = G6
                                                                                                                            if not (G6) then
                                                                                                                                U6 = P
                                                                                                                                O6 = (J6[(_U.fn25(_U.fn29(-35263)))])~=6
                                                                                                                                G6 = O6
                                                                                                                                if not (O6) then
                                                                                                                                    G6 = ((J6[(_U.fn25(_U.fn29(-35240)))])~=-3)
                                                                                                                                end
                                                                                                                                N = G6
                                                                                                                            end
                                                                                                                            if N then
                                                                                                                                return F6:Destroy()
                                                                                                                            else
                                                                                                                                N = C.CFrame
                                                                                                                                N = (N[(_U.fn25(_U.fn29(-35252)))])(10,20,30)
                                                                                                                                U6 = N:Inverse()
                                                                                                                                N = C.typeof
                                                                                                                                O6 = N(U6)
                                                                                                                                N = _U.fn25
                                                                                                                                if O6~=(N(_U.fn29(-35346))) then
                                                                                                                                    return F6:Destroy()
                                                                                                                                else
                                                                                                                                    N = math[(_U.fn25(_U.fn29(-34746)))]
                                                                                                                                    O6 = N((((U6[(_U.fn25(_U.fn29(-35160)))])[(_U.fn25(_U.fn29(-34930)))])+10))
                                                                                                                                    N = 0.01
                                                                                                                                    if O6>N then
                                                                                                                                        return F6:Destroy()
                                                                                                                                    else
                                                                                                                                        N = math[(_U.fn25(_U.fn29(-34746)))]
                                                                                                                                        O6 = N((((U6[(_U.fn25(_U.fn29(-35160)))])[(_U.fn25(_U.fn29(-35263)))])+20))
                                                                                                                                        N = 0.01
                                                                                                                                        if O6>N then
                                                                                                                                            return F6:Destroy()
                                                                                                                                        else
                                                                                                                                            N = math[(_U.fn25(_U.fn29(-34746)))]
                                                                                                                                            O6 = N((((U6[(_U.fn25(_U.fn29(-35160)))])[(_U.fn25(_U.fn29(-35240)))])+30))
                                                                                                                                            N = 0.01
                                                                                                                                            if O6>N then
                                                                                                                                                return F6:Destroy()
                                                                                                                                            else
                                                                                                                                                N = C.UDim2
                                                                                                                                                N = (N[(_U.fn25(_U.fn29(-35252)))])((232627.5-232627),10,0.2,20)
                                                                                                                                                O6 = N
                                                                                                                                                N = C.UDim2
                                                                                                                                                N = (N[(_U.fn25(_U.fn29(-35252)))])(0.1,5,0.1,5)
                                                                                                                                                _6 = (O6+N)
                                                                                                                                                N = C.typeof
                                                                                                                                                T6 = N(_6)
                                                                                                                                                N = _U.fn25
                                                                                                                                                if T6~=(N(_U.fn29(-35261))) then
                                                                                                                                                    return F6:Destroy()
                                                                                                                                                else
                                                                                                                                                    N = math[(_U.fn25(_U.fn29(-34746)))]
                                                                                                                                                    T6 = N((((_6[(_U.fn25(_U.fn29(-34930)))])[(_U.fn25(_U.fn29(-34856)))])-0.6))
                                                                                                                                                    N = 0.001
                                                                                                                                                    if T6>N then
                                                                                                                                                        return F6:Destroy()
                                                                                                                                                    else
                                                                                                                                                        T6 = ((_6[(_U.fn25(_U.fn29(-34930)))])[(_U.fn25(_U.fn29(-35012)))])~=15
                                                                                                                                                        N = T6
                                                                                                                                                        if not (T6) then
                                                                                                                                                            N = (((_6[(_U.fn25(_U.fn29(-35263)))])[(_U.fn25(_U.fn29(-35012)))])~=25)
                                                                                                                                                        end
                                                                                                                                                        if N then
                                                                                                                                                            return F6:Destroy()
                                                                                                                                                        else
                                                                                                                                                            N = _U.fn25(_U.fn29(-35322))
                                                                                                                                                            F6[N] = (BrickColor[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34750)))
                                                                                                                                                            N = C.typeof
                                                                                                                                                            T6 = N((F6[(_U.fn25(_U.fn29(-35054)))]))
                                                                                                                                                            N = _U.fn25
                                                                                                                                                            P = T6~=(N(_U.fn29(-34906)))
                                                                                                                                                            if P then
                                                                                                                                                                return F6:Destroy()
                                                                                                                                                            else
                                                                                                                                                                T6 = ((F6[(_U.fn25(_U.fn29(-35054)))])[(_U.fn25(_U.fn29(-35140)))])<0.99
                                                                                                                                                                N = T6
                                                                                                                                                                if not (T6) then
                                                                                                                                                                    Z6 = P
                                                                                                                                                                    E6 = ((F6[(_U.fn25(_U.fn29(-35054)))])[(_U.fn25(_U.fn29(-35357)))])>0.01
                                                                                                                                                                    T6 = E6
                                                                                                                                                                    if not (E6) then
                                                                                                                                                                        T6 = (((F6[(_U.fn25(_U.fn29(-35054)))])[(_U.fn25(_U.fn29(-35059)))])>0.01)
                                                                                                                                                                    end
                                                                                                                                                                    N = T6
                                                                                                                                                                end
                                                                                                                                                                if N then
                                                                                                                                                                    return F6:Destroy()
                                                                                                                                                                else
                                                                                                                                                                    N = _U.fn25(_U.fn29(-35236))
                                                                                                                                                                    F6[N] = (Vector3[(_U.fn25(_U.fn29(-35252)))])(4,4,4)
                                                                                                                                                                    N = (F6[(_U.fn25(_U.fn29(-35236)))])[(_U.fn25(_U.fn29(-34930)))]
                                                                                                                                                                    if N~=4 then
                                                                                                                                                                        return F6:Destroy()
                                                                                                                                                                    else
                                                                                                                                                                        N = "IsDescendantOf"
                                                                                                                                                                        N = F6[N]
                                                                                                                                                                        N = N(F6,R6)
                                                                                                                                                                        if not N then
                                                                                                                                                                            return F6:Destroy()
                                                                                                                                                                        else
                                                                                                                                                                            F6:Destroy()
                                                                                                                                                                            N = F6[(_U.fn25(_U.fn29(-35297)))]
                                                                                                                                                                            P = N~=nil
                                                                                                                                                                            if P then
                                                                                                                                                                                return P
                                                                                                                                                                            else
                                                                                                                                                                                N = C.typeof
                                                                                                                                                                                T6 = N(((Instance[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35201)))[(_U.fn25(_U.fn29(-34795)))]))
                                                                                                                                                                                N = _U.fn25
                                                                                                                                                                                P = T6~=(N(_U.fn29(-34846)))
                                                                                                                                                                                if P then
                                                                                                                                                                                    return P
                                                                                                                                                                                else
                                                                                                                                                                                    N = "game"
                                                                                                                                                                                    P = C[N]
                                                                                                                                                                                    N = "GetService"
                                                                                                                                                                                    N = P[N]
                                                                                                                                                                                    N = N(P,_U.fn25(_U.fn29(-35126)))
                                                                                                                                                                                    T6 = N
                                                                                                                                                                                    N = C.typeof
                                                                                                                                                                                    Z6 = N(T6:GetMouseLocation())
                                                                                                                                                                                    N = _U.fn25
                                                                                                                                                                                    P = Z6~=(N(_U.fn29(-35028)))
                                                                                                                                                                                    if P then
                                                                                                                                                                                        return P
                                                                                                                                                                                    else
                                                                                                                                                                                        N = C.typeof
                                                                                                                                                                                        Z6 = N(T6:GetPlatform())
                                                                                                                                                                                        N = _U.fn25
                                                                                                                                                                                        P = Z6~=(N(_U.fn29(-34973)))
                                                                                                                                                                                        if P then
                                                                                                                                                                                            return P
                                                                                                                                                                                        else
                                                                                                                                                                                            N = T6:GetPlatform()[(_U.fn25(_U.fn29(-35225)))]
                                                                                                                                                                                            P = N==(_U.fn25(_U.fn29(-35018)))
                                                                                                                                                                                            if P then
                                                                                                                                                                                                return P
                                                                                                                                                                                            else
                                                                                                                                                                                                N = C.typeof
                                                                                                                                                                                                E6 = N(I:WaitForChild(_U.fn25(_U.fn29(-35330))))
                                                                                                                                                                                                N = _U.fn25
                                                                                                                                                                                                P = E6~=(N(_U.fn29(-34998)))
                                                                                                                                                                                                if P then
                                                                                                                                                                                                    return P
                                                                                                                                                                                                else
                                                                                                                                                                                                    N = "game"
                                                                                                                                                                                                    P = C[N]
                                                                                                                                                                                                    N = "GetService"
                                                                                                                                                                                                    N = P[N]
                                                                                                                                                                                                    N = N(P,_U.fn25(_U.fn29(-35317)))
                                                                                                                                                                                                    E6 = N
                                                                                                                                                                                                    N = _U.fn25
                                                                                                                                                                                                    K6 = (E6[(N(_U.fn29(-34902)))])
                                                                                                                                                                                                    N = -605595- -605595
                                                                                                                                                                                                    P = K6<=N
                                                                                                                                                                                                    if P then
                                                                                                                                                                                                        return P
                                                                                                                                                                                                    else
                                                                                                                                                                                                        N = math[(_U.fn25(_U.fn29(-35060)))]
                                                                                                                                                                                                        A6 = (K6*N)
                                                                                                                                                                                                        N = math[(_U.fn25(_U.fn29(-34746)))]
                                                                                                                                                                                                        H6[1] = N(((A6/(math[(_U.fn25(_U.fn29(-35060)))]))-K6))
                                                                                                                                                                                                        N = 1e-05
                                                                                                                                                                                                        P = H6[1]>N
                                                                                                                                                                                                        if P then
                                                                                                                                                                                                            return P
                                                                                                                                                                                                        else
                                                                                                                                                                                                            N = C.Instance
                                                                                                                                                                                                            N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                                                                                                                                            H6[1] = N
                                                                                                                                                                                                            N = _U.fn25(_U.fn29(-34829))
                                                                                                                                                                                                            H6[1][N] = ((Enum[(_U.fn25(_U.fn29(-34829)))])[(_U.fn25(_U.fn29(-34790)))])
                                                                                                                                                                                                            N = H6[1][(_U.fn25(_U.fn29(-34829)))]
                                                                                                                                                                                                            if N~=((Enum[(_U.fn25(_U.fn29(-34829)))])[(_U.fn25(_U.fn29(-34790)))]) then
                                                                                                                                                                                                                return H6[1]:Destroy()
                                                                                                                                                                                                            else
                                                                                                                                                                                                                N = _U.fn25(_U.fn29(-34829))
                                                                                                                                                                                                                H6[1][N] = ((Enum[(_U.fn25(_U.fn29(-34829)))])[(_U.fn25(_U.fn29(-35019)))])
                                                                                                                                                                                                                N = H6[1][(_U.fn25(_U.fn29(-34829)))]
                                                                                                                                                                                                                if N~=((Enum[(_U.fn25(_U.fn29(-34829)))])[(_U.fn25(_U.fn29(-35019)))]) then
                                                                                                                                                                                                                    return H6[1]:Destroy()
                                                                                                                                                                                                                else
                                                                                                                                                                                                                    H6[1]:Destroy()
                                                                                                                                                                                                                    N = C.Instance
                                                                                                                                                                                                                    N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35038)))
                                                                                                                                                                                                                    H6[2] = N
                                                                                                                                                                                                                    N = _U.fn25(_U.fn29(-35236))
                                                                                                                                                                                                                    H6[2][N] = (UDim2[(_U.fn25(_U.fn29(-35252)))])((-123228+123228.5),0,1,-50)
                                                                                                                                                                                                                    H6[3] = (((H6[2][(_U.fn25(_U.fn29(-35236)))])[(_U.fn25(_U.fn29(-34930)))])[(_U.fn25(_U.fn29(-34856)))])~=(564814.5-564814)
                                                                                                                                                                                                                    N = H6[3]
                                                                                                                                                                                                                    if not (H6[3]) then
                                                                                                                                                                                                                        N = ((((H6[2][(_U.fn25(_U.fn29(-35236)))])[(_U.fn25(_U.fn29(-35263)))])[(_U.fn25(_U.fn29(-35012)))])~=-50)
                                                                                                                                                                                                                    end
                                                                                                                                                                                                                    if N then
                                                                                                                                                                                                                        return H6[2]:Destroy()
                                                                                                                                                                                                                    else
                                                                                                                                                                                                                        H6[2]:Destroy()
                                                                                                                                                                                                                        N = C.Instance
                                                                                                                                                                                                                        N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                                                                                                                                                        P = _U.fn25
                                                                                                                                                                                                                        H6[4] = _U.fn29
                                                                                                                                                                                                                        H6[3] = N
                                                                                                                                                                                                                        N = P(H6[4](-35054))
                                                                                                                                                                                                                        H6[3][N] = (Color3[(_U.fn25(_U.fn29(-35191)))])(_U.fn25(_U.fn29(-35161)))
                                                                                                                                                                                                                        H6[4] = ((H6[3][(_U.fn25(_U.fn29(-35054)))])[(_U.fn25(_U.fn29(-35140)))])<0.99
                                                                                                                                                                                                                        N = H6[4]
                                                                                                                                                                                                                        if not (H6[4]) then
                                                                                                                                                                                                                            N = (((H6[3][(_U.fn25(_U.fn29(-35054)))])[(_U.fn25(_U.fn29(-35059)))])<0.99)
                                                                                                                                                                                                                        end
                                                                                                                                                                                                                        if N then
                                                                                                                                                                                                                            return H6[3]:Destroy()
                                                                                                                                                                                                                        else
                                                                                                                                                                                                                            H6[3]:Destroy()
                                                                                                                                                                                                                            N = C.task
                                                                                                                                                                                                                            P = N[(_U.fn25(_U.fn29(-35233)))]
                                                                                                                                                                                                                            N = P(0.1)
                                                                                                                                                                                                                            H6[4] = N
                                                                                                                                                                                                                            H6[5] = typeof(H6[4])~=(_U.fn25(_U.fn29(-35209)))
                                                                                                                                                                                                                            N = H6[5]
                                                                                                                                                                                                                            if not (H6[5]) then
                                                                                                                                                                                                                                H6[6] = P
                                                                                                                                                                                                                                H6[7] = H6[4]<=0
                                                                                                                                                                                                                                H6[5] = H6[7]
                                                                                                                                                                                                                                if not (H6[7]) then
                                                                                                                                                                                                                                    H6[5] = (H6[4]>1)
                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                N = H6[5]
                                                                                                                                                                                                                                P = H6[6]
                                                                                                                                                                                                                            end
                                                                                                                                                                                                                            if N then
                                                                                                                                                                                                                                return P
                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                N = "GetMouse"
                                                                                                                                                                                                                                N = I[N]
                                                                                                                                                                                                                                N = N(I)
                                                                                                                                                                                                                                P = N==nil
                                                                                                                                                                                                                                if P then
                                                                                                                                                                                                                                    return P
                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                    N = C.workspace
                                                                                                                                                                                                                                    P = N[(_U.fn25(_U.fn29(-35075)))]
                                                                                                                                                                                                                                    H6[5] = P
                                                                                                                                                                                                                                    H6[6] = not H6[5]
                                                                                                                                                                                                                                    N = H6[6]
                                                                                                                                                                                                                                    if not (H6[6]) then
                                                                                                                                                                                                                                        N = ((H6[5][(_U.fn25(_U.fn29(-34878)))])<=0)
                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                    if N then
                                                                                                                                                                                                                                        return P
                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                        N = C.workspace
                                                                                                                                                                                                                                        N = (N[(_U.fn25(_U.fn29(-34886)))])[(_U.fn25(_U.fn29(-35248)))]
                                                                                                                                                                                                                                        P = N==(Color3[(_U.fn25(_U.fn29(-35252)))])(0,0,0)
                                                                                                                                                                                                                                        if P then
                                                                                                                                                                                                                                            return P
                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                            N = _U.fn25
                                                                                                                                                                                                                                            H6[7] = (I[(N(_U.fn29(-35035)))])
                                                                                                                                                                                                                                            N = H6[7]
                                                                                                                                                                                                                                            if H6[7] then
                                                                                                                                                                                                                                                N = (H6[7]:FindFirstChild(_U.fn25(_U.fn29(-35215))))
                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                            if N then
                                                                                                                                                                                                                                                N = _U.fn25
                                                                                                                                                                                                                                                P = H6[7]:FindFirstChild(N(_U.fn29(-35215)))
                                                                                                                                                                                                                                                H6[11] = _U.fn25
                                                                                                                                                                                                                                                H6[8] = P
                                                                                                                                                                                                                                                H6[9] = (H6[8][(H6[11](_U.fn29(-34985)))])<0
                                                                                                                                                                                                                                                N = H6[9]
                                                                                                                                                                                                                                                if not (H6[9]) then
                                                                                                                                                                                                                                                    N = ((H6[8][(_U.fn25(_U.fn29(-35154)))])<=0)
                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                if N then
                                                                                                                                                                                                                                                    return P
                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                    N = "game"
                                                                                                                                                                                                                                                    P = C[N]
                                                                                                                                                                                                                                                    N = "GetService"
                                                                                                                                                                                                                                                    N = P[N]
                                                                                                                                                                                                                                                    N = N(P,_U.fn25(_U.fn29(-34816)))
                                                                                                                                                                                                                                                    H6[8] = N
                                                                                                                                                                                                                                                    N = C.type
                                                                                                                                                                                                                                                    H6[9] = N((H6[8][(_U.fn25(_U.fn29(-35350)))]))
                                                                                                                                                                                                                                                    N = _U.fn25
                                                                                                                                                                                                                                                    P = H6[9]~=(N(_U.fn29(-35113)))
                                                                                                                                                                                                                                                    if P then
                                                                                                                                                                                                                                                        return P
                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                        N = "game"
                                                                                                                                                                                                                                                        P = C[N]
                                                                                                                                                                                                                                                        N = "GetService"
                                                                                                                                                                                                                                                        N = P[N]
                                                                                                                                                                                                                                                        N = N(P,_U.fn25(_U.fn29(-34872)))
                                                                                                                                                                                                                                                        H6[9] = N
                                                                                                                                                                                                                                                        N = C.type
                                                                                                                                                                                                                                                        H6[10] = N((H6[9][(_U.fn25(_U.fn29(-34921)))]))
                                                                                                                                                                                                                                                        N = _U.fn25
                                                                                                                                                                                                                                                        P = H6[10]~=(N(_U.fn29(-35113)))
                                                                                                                                                                                                                                                        if P then
                                                                                                                                                                                                                                                            return P
                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                            N = (Enum[(_U.fn25(_U.fn29(-34934)))])[(_U.fn25(_U.fn29(-35081)))]
                                                                                                                                                                                                                                                            P = H6[9]:GetCoreGuiEnabled(N)
                                                                                                                                                                                                                                                            N = C.typeof
                                                                                                                                                                                                                                                            H6[11] = N(P)
                                                                                                                                                                                                                                                            N = _U.fn25
                                                                                                                                                                                                                                                            P = H6[11]~=(N(_U.fn29(-34844)))
                                                                                                                                                                                                                                                            if P then
                                                                                                                                                                                                                                                                return P
                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                N = "game"
                                                                                                                                                                                                                                                                P = C[N]
                                                                                                                                                                                                                                                                N = "GetService"
                                                                                                                                                                                                                                                                N = P[N]
                                                                                                                                                                                                                                                                N = N(P,_U.fn25(_U.fn29(-35274)))
                                                                                                                                                                                                                                                                H6[11] = N
                                                                                                                                                                                                                                                                N = C.type
                                                                                                                                                                                                                                                                H6[12] = N((H6[11][(_U.fn25(_U.fn29(-35117)))]))
                                                                                                                                                                                                                                                                N = _U.fn25
                                                                                                                                                                                                                                                                P = H6[12]~=(N(_U.fn29(-35113)))
                                                                                                                                                                                                                                                                if P then
                                                                                                                                                                                                                                                                    return P
                                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                                    N = C.Instance
                                                                                                                                                                                                                                                                    N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35141)))
                                                                                                                                                                                                                                                                    H6[12] = N
                                                                                                                                                                                                                                                                    N = _U.fn25(_U.fn29(-35225))
                                                                                                                                                                                                                                                                    H6[14] = _U.fn25(_U.fn29(-35007))
                                                                                                                                                                                                                                                                    H6[15] = (math[(_U.fn25(_U.fn29(-35030)))])(1000,9999)
                                                                                                                                                                                                                                                                    H6[12][N] = (H6[14]..H6[15])
                                                                                                                                                                                                                                                                    N = C.Instance
                                                                                                                                                                                                                                                                    N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                                                                                                                                                                                                    P = _U.fn25
                                                                                                                                                                                                                                                                    H6[14] = _U.fn29
                                                                                                                                                                                                                                                                    H6[13] = N
                                                                                                                                                                                                                                                                    N = P(H6[14](-35225))
                                                                                                                                                                                                                                                                    H6[13][N] = (_U.fn25(_U.fn29(-35216)))
                                                                                                                                                                                                                                                                    N = _U.fn25(_U.fn29(-34800))
                                                                                                                                                                                                                                                                    N = _U.fn25(_U.fn29(-35297))
                                                                                                                                                                                                                                                                    N = C.Instance
                                                                                                                                                                                                                                                                    N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                                                                                                                                                                                                    P = _U.fn25
                                                                                                                                                                                                                                                                    H6[15] = _U.fn29
                                                                                                                                                                                                                                                                    H6[14] = N
                                                                                                                                                                                                                                                                    N = P(H6[15](-35225))
                                                                                                                                                                                                                                                                    H6[14][N] = (_U.fn25(_U.fn29(-35146)))
                                                                                                                                                                                                                                                                    N = _U.fn25(_U.fn29(-34800))
                                                                                                                                                                                                                                                                    N = _U.fn25(_U.fn29(-35297))
                                                                                                                                                                                                                                                                    H6[15] = H6[12]:GetDescendants()
                                                                                                                                                                                                                                                                    H6[16] = typeof(H6[15])~=(_U.fn25(_U.fn29(-35339)))
                                                                                                                                                                                                                                                                    N = H6[16]
                                                                                                                                                                                                                                                                    if not (H6[16]) then
                                                                                                                                                                                                                                                                        N = (#H6[15]~=2)
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                    if N then
                                                                                                                                                                                                                                                                        return H6[12]:Destroy()
                                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                                        H6[16] = H6[12]:Clone()
                                                                                                                                                                                                                                                                        H6[17] = (H6[16][(_U.fn25(_U.fn29(-35297)))])~=nil
                                                                                                                                                                                                                                                                        N = H6[17]
                                                                                                                                                                                                                                                                        if not (H6[17]) then
                                                                                                                                                                                                                                                                            N = (#H6[16]:GetChildren()~=2)
                                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                                        if N then
                                                                                                                                                                                                                                                                            H6[12]:Destroy()
                                                                                                                                                                                                                                                                            return H6[16]:Destroy()
                                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                                            H6[12]:ClearAllChildren()
                                                                                                                                                                                                                                                                            N = #H6[12]:GetChildren()
                                                                                                                                                                                                                                                                            if N~=0 then
                                                                                                                                                                                                                                                                                H6[12]:Destroy()
                                                                                                                                                                                                                                                                                return H6[16]:Destroy()
                                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                                N = "game"
                                                                                                                                                                                                                                                                                H6[12]:Destroy()
                                                                                                                                                                                                                                                                                H6[16]:Destroy()
                                                                                                                                                                                                                                                                                P = C[N]
                                                                                                                                                                                                                                                                                N = "GetService"
                                                                                                                                                                                                                                                                                N = P[N]
                                                                                                                                                                                                                                                                                N = N(P,_U.fn25(_U.fn29(-35111)))
                                                                                                                                                                                                                                                                                H6[17] = N
                                                                                                                                                                                                                                                                                N = "game"
                                                                                                                                                                                                                                                                                P = C[N]
                                                                                                                                                                                                                                                                                N = "GetService"
                                                                                                                                                                                                                                                                                N = P[N]
                                                                                                                                                                                                                                                                                N = N(P,_U.fn25(_U.fn29(-35111)))
                                                                                                                                                                                                                                                                                P = H6[17]~=N
                                                                                                                                                                                                                                                                                if P then
                                                                                                                                                                                                                                                                                    return P
                                                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                                                    return true
                                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                N = "game"
                                                                                                                                                                                                                                                P = C[N]
                                                                                                                                                                                                                                                N = "GetService"
                                                                                                                                                                                                                                                N = P[N]
                                                                                                                                                                                                                                                N = N(P,_U.fn25(_U.fn29(-34816)))
                                                                                                                                                                                                                                                H6[8] = N
                                                                                                                                                                                                                                                N = C.type
                                                                                                                                                                                                                                                H6[9] = N((H6[8][(_U.fn25(_U.fn29(-35350)))]))
                                                                                                                                                                                                                                                N = _U.fn25
                                                                                                                                                                                                                                                P = H6[9]~=(N(_U.fn29(-35113)))
                                                                                                                                                                                                                                                if P then
                                                                                                                                                                                                                                                    return P
                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                    N = "game"
                                                                                                                                                                                                                                                    P = C[N]
                                                                                                                                                                                                                                                    N = "GetService"
                                                                                                                                                                                                                                                    N = P[N]
                                                                                                                                                                                                                                                    N = N(P,_U.fn25(_U.fn29(-34872)))
                                                                                                                                                                                                                                                    H6[9] = N
                                                                                                                                                                                                                                                    N = C.type
                                                                                                                                                                                                                                                    H6[10] = N((H6[9][(_U.fn25(_U.fn29(-34921)))]))
                                                                                                                                                                                                                                                    N = _U.fn25
                                                                                                                                                                                                                                                    P = H6[10]~=(N(_U.fn29(-35113)))
                                                                                                                                                                                                                                                    if P then
                                                                                                                                                                                                                                                        return P
                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                        N = (Enum[(_U.fn25(_U.fn29(-34934)))])[(_U.fn25(_U.fn29(-35081)))]
                                                                                                                                                                                                                                                        P = H6[9]:GetCoreGuiEnabled(N)
                                                                                                                                                                                                                                                        N = C.typeof
                                                                                                                                                                                                                                                        H6[11] = N(P)
                                                                                                                                                                                                                                                        N = _U.fn25
                                                                                                                                                                                                                                                        P = H6[11]~=(N(_U.fn29(-34844)))
                                                                                                                                                                                                                                                        if P then
                                                                                                                                                                                                                                                            return P
                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                            N = "game"
                                                                                                                                                                                                                                                            P = C[N]
                                                                                                                                                                                                                                                            N = "GetService"
                                                                                                                                                                                                                                                            N = P[N]
                                                                                                                                                                                                                                                            N = N(P,_U.fn25(_U.fn29(-35274)))
                                                                                                                                                                                                                                                            H6[11] = N
                                                                                                                                                                                                                                                            N = C.type
                                                                                                                                                                                                                                                            H6[12] = N((H6[11][(_U.fn25(_U.fn29(-35117)))]))
                                                                                                                                                                                                                                                            N = _U.fn25
                                                                                                                                                                                                                                                            P = H6[12]~=(N(_U.fn29(-35113)))
                                                                                                                                                                                                                                                            if P then
                                                                                                                                                                                                                                                                return P
                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                N = C.Instance
                                                                                                                                                                                                                                                                N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-35141)))
                                                                                                                                                                                                                                                                H6[12] = N
                                                                                                                                                                                                                                                                N = _U.fn25(_U.fn29(-35225))
                                                                                                                                                                                                                                                                H6[14] = _U.fn25(_U.fn29(-35007))
                                                                                                                                                                                                                                                                H6[15] = (math[(_U.fn25(_U.fn29(-35030)))])(1000,9999)
                                                                                                                                                                                                                                                                H6[12][N] = (H6[14]..H6[15])
                                                                                                                                                                                                                                                                N = C.Instance
                                                                                                                                                                                                                                                                N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                                                                                                                                                                                                P = _U.fn25
                                                                                                                                                                                                                                                                H6[14] = _U.fn29
                                                                                                                                                                                                                                                                H6[13] = N
                                                                                                                                                                                                                                                                N = P(H6[14](-35225))
                                                                                                                                                                                                                                                                H6[13][N] = (_U.fn25(_U.fn29(-35216)))
                                                                                                                                                                                                                                                                N = _U.fn25(_U.fn29(-34800))
                                                                                                                                                                                                                                                                N = _U.fn25(_U.fn29(-35297))
                                                                                                                                                                                                                                                                N = C.Instance
                                                                                                                                                                                                                                                                N = (N[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
                                                                                                                                                                                                                                                                P = _U.fn25
                                                                                                                                                                                                                                                                H6[15] = _U.fn29
                                                                                                                                                                                                                                                                H6[14] = N
                                                                                                                                                                                                                                                                N = P(H6[15](-35225))
                                                                                                                                                                                                                                                                H6[14][N] = (_U.fn25(_U.fn29(-35146)))
                                                                                                                                                                                                                                                                N = _U.fn25(_U.fn29(-34800))
                                                                                                                                                                                                                                                                N = _U.fn25(_U.fn29(-35297))
                                                                                                                                                                                                                                                                H6[15] = H6[12]:GetDescendants()
                                                                                                                                                                                                                                                                H6[16] = typeof(H6[15])~=(_U.fn25(_U.fn29(-35339)))
                                                                                                                                                                                                                                                                N = H6[16]
                                                                                                                                                                                                                                                                if not (H6[16]) then
                                                                                                                                                                                                                                                                    N = (#H6[15]~=2)
                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                                if N then
                                                                                                                                                                                                                                                                    return H6[12]:Destroy()
                                                                                                                                                                                                                                                                else
                                                                                                                                                                                                                                                                    H6[16] = H6[12]:Clone()
                                                                                                                                                                                                                                                                    H6[17] = (H6[16][(_U.fn25(_U.fn29(-35297)))])~=nil
                                                                                                                                                                                                                                                                    N = H6[17]
                                                                                                                                                                                                                                                                    if not (H6[17]) then
                                                                                                                                                                                                                                                                        N = (#H6[16]:GetChildren()~=2)
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                    if N then
                                                                                                                                                                                                                                                                        H6[12]:Destroy()
                                                                                                                                                                                                                                                                        return H6[16]:Destroy()
                                                                                                                                                                                                                                                                    else
                                                                                                                                                                                                                                                                        H6[12]:ClearAllChildren()
                                                                                                                                                                                                                                                                        N = #H6[12]:GetChildren()
                                                                                                                                                                                                                                                                        if N~=0 then
                                                                                                                                                                                                                                                                            H6[12]:Destroy()
                                                                                                                                                                                                                                                                            return H6[16]:Destroy()
                                                                                                                                                                                                                                                                        else
                                                                                                                                                                                                                                                                            N = "game"
                                                                                                                                                                                                                                                                            H6[12]:Destroy()
                                                                                                                                                                                                                                                                            H6[16]:Destroy()
                                                                                                                                                                                                                                                                            P = C[N]
                                                                                                                                                                                                                                                                            N = "GetService"
                                                                                                                                                                                                                                                                            N = P[N]
                                                                                                                                                                                                                                                                            N = N(P,_U.fn25(_U.fn29(-35111)))
                                                                                                                                                                                                                                                                            H6[17] = N
                                                                                                                                                                                                                                                                            N = "game"
                                                                                                                                                                                                                                                                            P = C[N]
                                                                                                                                                                                                                                                                            N = "GetService"
                                                                                                                                                                                                                                                                            N = P[N]
                                                                                                                                                                                                                                                                            N = N(P,_U.fn25(_U.fn29(-35111)))
                                                                                                                                                                                                                                                                            P = H6[17]~=N
                                                                                                                                                                                                                                                                            if P then
                                                                                                                                                                                                                                                                                return P
                                                                                                                                                                                                                                                                            else
                                                                                                                                                                                                                                                                                return true
                                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                                end
                                                                                                                                                                                                                                            end
                                                                                                                                                                                                                                        end
                                                                                                                                                                                                                                    end
                                                                                                                                                                                                                                end
                                                                                                                                                                                                                            end
                                                                                                                                                                                                                        end
                                                                                                                                                                                                                    end
                                                                                                                                                                                                                end
                                                                                                                                                                                                            end
                                                                                                                                                                                                        end
                                                                                                                                                                                                    end
                                                                                                                                                                                                end
                                                                                                                                                                                            end
                                                                                                                                                                                        end
                                                                                                                                                                                    end
                                                                                                                                                                                end
                                                                                                                                                                            end
                                                                                                                                                                        end
                                                                                                                                                                    end
                                                                                                                                                                end
                                                                                                                                                            end
                                                                                                                                                        end
                                                                                                                                                    end
                                                                                                                                                end
                                                                                                                                            end
                                                                                                                                        end
                                                                                                                                    end
                                                                                                                                end
                                                                                                                            end
                                                                                                                        end
                                                                                                                    end
                                                                                                                end
                                                                                                            end
                                                                                                        end
                                                                                                    end
                                                                                                end
                                                                                            end
                                                                                        end
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

-- ==================== MAIN APPLICATION ====================
do
    local H6 = {}
    local B6, C6, D6, E6, F6, L, N, N6, O, P, P6, R6, S, U, U6, V, W6, X6, Y6, Z6, _, _6
    N = ";ic'GCithNPAcJBM?"
    P = {N,";jiPo:2uD-NGk,J",";gP!pPBG%",";j*2gD/tblD0BW3DOYchG*R,[",";g+RgKST",";gWG?Ncg;%",";k7E.DhW.PX_3=",";fIG7",";jru*Nc16",";c%:=H\"D#;",";k7fMH'4SSBU+aAHYJ@k",";l=ncAW3[NODfd",";j`\\dN(]4PO)t",";iuo]E,V$",";k.cJH'i<+O(30UK`",";lYdrOFqF^KTCc",";flGbE+O&4A7]jo@ru9m",";k.c`LhUs@FaRo+D171X",";gF:OCNGbYKnbYM",";ks",";jrtmML'8YM2$_1B6eKBRZ2<T",";jiYeQ@X!sM3`j*:hu5BEH;",";nFd+\\i;N3",";lbb,Gl",";hb",";fe4P",";hoX`Fo",";lbUmL1Q=:Nc0L",";lk[jR#,opG]f$kKmE",";j_K8",";lk[oQ%XR=EbP",";jrYbLM;i_Ztu\"lFHq6!/oY`^+E`KcEK5$TNb&",";jiYgA<<4j[:?3",";iliUPs1FHMiNaMI/",";iliUPl",";lbUmL1Q=:NGt2E",";j)uLGd*6QR>c*AB)",";j)uLGf5\\TG5",";gF:O<H+4FP%fd",";gVr5PBE#",";lk[fO(j]SUPX)IBoE",";fm_5MHFe@R>_",";ic0WOEkR",";i\\6",";jN8[R?3JHKE",";lP[tFDd4XK`",";jhE/",";jiMjDhP34O)]o-",";f[kSLM?",";lY,)Q&^oIH2",";fHlAS;D=",";lP[t9R1W(WfMpXEW",";nFc25!VM$",";fReE@$$Y!Q%Y%",";jiPo<H+4FP%fd",";m):3F*3deOCWWq",";k%TG@>):%ChudZAp/<LG'a",";i>aKL1u8",";k.Q>R\"]pHGu]ZGNcY",";k%H3K9MgdHi",";jNDfAS[!^H@'\\<I<5",";i?HOQ#`)",";g+%EI!`e-cY%fKH&L%.O+NOUI]daQER0G8cY%6[H%Ra",";pG",";jiYeQ@X!sM3`a0EJp$AKm3",";gF:O>*!t",";k.cDR7<-LDJ=/iDigc8CjC_kI!Y",";jNJ]Ps1k\"I<K0",";g=7>O\\V0f",";lkggNeEm?Nd,T*CrCRZQ^;NRF4t_lR9FfSNb!'`",";k%]]J_!GSJkU<u",";j3Jp;f@tI",";iuoVX*/E'NG!rTAV>5dPD&",";lb1jHA-?6O(3HuH*qA",";k.cV33eNZFT",";nFc46:`pu",";k.9VQ\\CB>",";j)uLGaW`.BoHnNN;",";jrtmMJ8/fGl",";j`\\mDKOZnJUDO(EeDM^H'X,;F-:[3",";jiPo<-=+VH#St4UMk$gMu",";jir-Kq!7<",";lYUaKoi'dMM?t7Pl",";ll%5JVoS.NW",";i[#hH&[nu",";k%]AN+mojO`-=cQ%X=?PD&",";lY7tGD1p44O$,BE0#1^H^fS(DO#NQKlr7",";g`M$R/",";j)uLGcZmDM?",";fde2PBE;",";lbh!DKUhtN[1$.?i",";lFu'Kpcu",";f[k<R?@",";jibdMIgR`JW0",";k.cV3/*<0H#T/+Jo%!+H%LA",";lY##PB2gsK6m",";jNDeDJYS^N-)RtI!BI%O+`b",";lkggNeEL4GBn;<EfC",";nGMT3&GeZ",";m)1>Q&:]BNW",";lk[fO(j]&gimLeDTJ3-MgLMFDO#R+Q'T4HMBH\\kCQk$>",";k.cV32:D4O)t",";iHEAL3W",";i??IQi",";fIS5Pu=#tR;N",";j!&e883d<G&.",";g`M69lH>C",";g+RgNeDLPLB",";k7oSFa7qJ",";j*,mMC<O]I?;#_<R<UXHWYQ+DlbCG",";lF\\]GB/adH>AXrAH",";f[kMMHakeD?",";gF:O>EYCkEr",";i\\3",";gF:O>*!u6O)g;/",";lk[cH'4SS",";lbU^DfD)RZuL_@",";jiYeQ@X!sM3`sSC6`aUO+E+@Ac",";j`V^P^.?",";lf",";im&\"V2NK`R>-E:FI@F",";gOL[ODp7lF8",";nG$+aLF2t",";k%H7G//6>MHkCoOGS^1N.tANH#e^`JpR",";iHEQFa8%S",";k.9SM.D$pN[0pQH'2\\",";lXb[B5WumH%>",";i>U?I$9S)MZ",";k%]AO+a!@EdD;<FH)?!FbZ8p@tj",";e'KLEW",";m(glR?G.0A!<7<Dfp#BP^J%\"K8OB%R?2K8",";im&tO`chgRs&4fOc+s.Hi",";j!&eA<2CpF`d",";lP[tFHqr4M2\"roEe]EdPl",";jVW/",";js,$H?sLX",";gP!jM#",";j*2gD/s<KI<fOc",";m(5'ObRscFDmJ!@tnBFFGjghHY'^LDN0\"#M4+",";j`\\dKUHp]M2R:GDM4!eKR9\\YK8*fR@qfu",";lkggNeEm?Nd,T*C]",";l=o&PA>JiQ$*",";jWbo8T]iTL5h:MPaQQ;IZJf$Vfd+",";gF:O:jHW4G&4FEFI<",";lY+rFJs4sNcU)/MM7.=Gl",";iZQNQ&9[+",";g=\"6PD4pTNW",";iuo`H\\mNG=GqlPL&",";lk,%A!N!rM48&",";iZoYOGE",";j*2eAn?8",";j!&kF*3A!Ec$_gPEgNOQ&B2",";m):3H&6Wq",";g37jDu",";k.cV32oiJ",";j;uUMHFe@R>_",";j<>h<I+",";j!,pOE^",";jibdMIjM8H#Aau",";jNJ]Pl",";j!&e@$Q[mHN",";dt#oAH",";lb\"oEW",";hp6EOE6Q",";gW1lI#X&AFbB",";iHECH'4SS",";j)uLGaW`.BoI\"fB)",";lXb[B5Wt",";m(5'ObRscH&RZ=D0'8XOcF:2Q=ZK",";jiYgA<<4&",";p:>H",";lbjkL1Q;",";lY\"tNG/",";jiPo:jHW4G&4FEFI<",";i??SFEN[XK)",";jiYeQ@X!sM3ag!Fd)",";fRkPOE^",";lP[tFM*m);JV>>Q'lp",";k7lF",";m(5!NGX&gW0qa`",";jNi2Q;a9$Ch3",";js,3HBEg",";j)uLGd*6QR>c!)N;",";k82YDkqZ*O)U,5@tj",";k%oMMIgaKX.=6eH=6",";jEB!KoC8dZYtkbMK8",";k.cV",";iYs\\ObRsRG'S1kH%c",";i5aXKU;",";iZQQMZ",";i>dY",";i>XPM0,-",";lGkO",";m)1>Q&:]BN[0O+O*l5/",";k82YDlnnbKU&$M7X8rr.#+./FcLB^HJEa`fQN+.Eb[dmO+VFqM3!aF",";jiPo>EYCkF%_RSDgV",";ji;^BlKG^PV@rOFcpa#Q&1D",";ll%+E,U&=N,O]!H:N[+",";i?3]M/$h9KTVCR",";iZh",";k*",";g=@X",";k%H7NI(",";k%3XQ&L]sI\"dK4GQ",";j`\\dN*(+;NcU)/MM7.=Gl",";k%]AO+[",";i>U?GE;",";lk[aK8,5=Gl",";iliUPqlH`Q%Og:Nf01LglcB2DM45",";jEJnGD-",";iHcjJVo0+K6I",";k7f`Ps1=d9)",";nGMTAqm1k",";g`#3M#",";k%3SKSaenZ>#)>NW",";jrPhD0g2?NW",";lb\"kL3)'sE-Q>eM0]",";gP!pPBG(",";j;uUMK+_j",";gF:O>EYCkF%_RSDgV",";k82YDmFM&O*Y@q;hBjG",";j`M`NG/",";jiYeQ@X!sM3`sSC6`aUO+E)",";lY\"pG//luK2.QSGE6Za,^+idb)M+\\E/.k\"hM6iAD]jFhf`",";k%H7I#X&AFbB",";m)+9MfP)9/l@[PNe@",";fS(DMfFhk",";gi\\FO,(tlDg-.",";jNi2NeDMYZ#>qn",";iH9fR#d4",";jiZ'M0.O(.#j(AK5kO87VIpAHZf",";lFhkMJn0b",";j)uLGc$O?GQ",";jEQ-O8",";p@/)",";gFLDMIfUuD.N",";k.cJH'`62L5]>H@<,o",";jDufEcILdH2",";j;uUMHXSBF`iUc",";gW1hK9H",";l=PPRK",";Z",";k%]CQALB9KoLo",";g=7>O^qOX",";k7l_KnYG'NgOa2",";k%]]J_!Y6I=lZCXf;",";lFu'Kp_",";icZHH\\I=",";hT.L",";j`])HZl'^H&I@",";j*,\\R?G.0A!<7<Dfp#BP^J%\"K8OB%R?2K8",";giq9DkqZ*O)U,5@tj",";kIY",";jiPo:jHW4G&44?Cl`Z",";lkggNeEX:NbA",";jiPoCNGbYKnbYMRr<1_Mu",";k%H7I#X&AFbIDKKo1OtOGA_",";j*E$NeDOoLK7i&G1^keEJ]R4",";nHU$]0SeE",";j<>h/=!e/Rr<mmBmK",";gi\\FO,(u&J,",";jEAqMJ8/fGl",";j`8XN,!Z]QYqH",";g`M6",";jWAYLi%Hl",";fReM9n$f<",";gOjVAXdjgPVA8G9NH:tO,8NU5<f",";nHXT\\V8::",";lkP(K:-e,\\8d[bAV=0:Nd1",";i?HSBP*37",";jiPo>*!t",";fRk:O8",";k%fQAncRL6Hk^ZNermDD1.\"YEr",";lYdrOFrF]EbUVnGl",";jNi2NeDK",";lY+rFK:=jCh7n",";m(5!NGX&g",";gF:O<.0(@",";ji;KEeSgb",";jNi2Q2",";f[kGFc:Y",";m):3H&6V",";fGNX",";jrtmNbj]#YB6/\"H2",";iH9p",";jibdMIft:N+%,",";jiZ&NE(k(N;",";g=@\\O`cN",";k7f`Q!J'e",";gF:O<-=+VH#St4UMk$gMu",";iZinMfP)9",";gF:O>*!u,O(s@",";lFi#O)pG,Gl",";l9",";k7T?KT;=?",";lXa",";ic'GCithN",";lk[bEcm;+;N$^#MLgD%Bn?",";j`S^OE[FgR;S;",";m):3H&6WPAW;aqOcX2",";gFLDMIft:N+%,",";p5",";k.uTFDm6",";jEAfEH$n\\PqoY!EII",";nHOLcG2h5",";k%H7I#X&AFbID=DKL#REr",";lbOkR>I$(EbTcdOA)'sL2!-1Er",";j)uMKq!V",";lk[oR<kgDSW/JbE<",";g\"+QH$\"i",";k.9SM,n&4M?",";iliUPs1CMODfd",";lb%_AW1tnH&TsVSTA@OJT,K",";k%H7OEY9%",";lFi#O(j'N6,<",";im&n5_FE3DJk`.:4\\7H",";jrtmNbj]#fT))VGl",";k.cJH*3EHGA`(D@rZO7",";lYdrOFrF]EbUV[",";im&\"Ec72HX[W",";jiPo>EYCkEr",";k%]]Oa1[",";lF\\oH%g9c",";jNi2NeDMYUlg<",";j;uUML0-0EbP",";k%]_M+;]&Uj7-K",";i?QfNbe",";nFf24?P_[",";g\"H",";l0",";fReE",";jNi2KSY5:H%l",";lb1jHA->",";jrtmRuc!ZNG\",jEr",";jiPo:2uD-PAcJBM?",";lakWO>M<-OaM\"uFI@d",";jiPo:jHW4G&.",";jN8[R?3JHKO]a^GaYRcG)6",";jWbo95fKKGDV;nDMaU<Q&#",";gO^MMJ8/fGtsK\\Fcl",";k82YDmF,GRr=CKH(0N",";j*2eAtW[qF*3@sDia",";k%H7NI.\\;O)g;/",";lY##KU=$jM2R&",";m):3F*2VK",";j)uLGf6.pOT",";lPRmNbNfn",";gFLDMIgR`JW0",";lbUmL1Q;",";ll%+E,U&!O(3HuH*qA",";iHcjJVo0+K8Xp",";gP!pPB?",";lFhkMJn0c",";k%]AO+b[",";js,%KTr`[Lm7",";i?WPNcb",";lXu#LdQ*$O)t",";jrtmMJ8/fH!\"X!FH:M",";k%3SKSaenUPX)ID1dN",";lk[fO(j]SUQ(Cm/?4bW",";j*E$NeDOoLB",";j`8V",";gF:OCNGbYKnbYMRr<1_Mu",";ic'GCithNUk3lRMfNNXFcKsW",";j;uUMC;GBGBn9",";lY,)Q&^oIHA_",";k7E.H'!g",";gF:O:2uD-",";j`SfB)",";iHcaF*3?",";lXtbChW",";ji;^Ed;^",";gW1hKo?",";lY+hHARW#",";k%]CLiSoAL]",";k7lFe;K$8L5h:MHQmcm;2'[DE/eRT",";k%H7G/05OK6q<VK`",";jWo7Pl",";j!?*",";j`\\mDKOZpL/_c)H%u",";lkggNeE^:O*U",";j`\\mDKKf1W0*L'",";i8;XBmO?SGW9f4",";jiPoCNGbYKnbYM",";g\"+TH$Y^#Lm<k",";j!&`E,BoXFEI",";jE`1R>L",";lb\"kN-K&q=,Dn",";m1m#",";lk[oR<jp5PC@LqNW",";gF:O:2uD-PAcJBM?",";giP@Q!J'e",";k82YE,UC",";l#7fR#-7",";nHM^^-G(O",";j<>h/=!d",";hoX[PA>JiQ$*",";g\"+FEH$n\\Q&L!NMu",";gW>'@??>'",";k7fIR<++7JSUF2DMOL5",";lXbnH]J",";j*E+R/",";k%]CNcghKF`m",";lbOZDKP",";kIc<",";m):3H&6W?KTqmn",";lb%_AW1tnH&TsVSTA@OJT,MXd8kjQd#iEhR;n(CF_Z&?",";i?QVDKUhtNW",";k7THBlK8MF8",";gW1lNI(",";llcuLLkF9JrPo",";k.cJGl",";m(4rNHL);",";llcuRu;ZNLkKQ#B5hF$",";jN;eI%+]#G]Aq4",";g`M%P'*=W",";js,/Ko(t;",";jiPo>*!u,O(s@",";lF\\oQ$dO^",";gO^MNbj]#",";nHX%BXqeF",";k%H7G*Z]mHZbC2",";lbOZE3tpRM2mji7'l",";g\"+FDZ",";lOYMODfo9",";m):3F*6?AUem89LimEF",";f[qWHH:`\"Nc(,GFH)?!",";l=o&P<,1nKpA)",";p>",";g+4=Pl",";j!&qKoD::Mu",";j*,\\R?G.0A!<7<Dfp#B",";lY+rFIR2hO*\"\"",";m1P5FG>L&HS;+I@Vh<^5BCb#G`RN\"BoKm1K9OB:EH.7g]feQd",";gWG?Ncg9",";i?3]M#",";ho@1Qi",";lk[tFc;>pF>/Mh3/a2JAS>7rO+WR<Bl@q",";jrtmNbj]#Y%;U0",";k%TAPB1>qNF`",";pBB*",";lk[bEcm;+;M^0eBmYSOO,a",";lY+rFHDc0M2h",";jW2TUQpd]M48&",";g`#3M.D$pNW",";g==@O+[",";llcuRu;ZNLkJuNDN8:<G*R!+",";jN8[R?3JHKOSk\\KOg'oF8",";lkggNeFBhMOARjFdE",";jiYeQ@X!sM3`sSC&",";gO^MRf",";k82YDkhT6Gl",";k%H7I#X&AFbIDFDg&@&O+E+@Ac",";lY+rFK:+KG]Aq4",";jNi5N,R)",";gOjnR=,",";k%]]J_!hRBoL8Q=9",";im&XR/",";m):3K8,5P",";k7fIQB-]aPQ",";lbOkR>I#\\M3.",";m?",";jNDeDJYS^N-&<:D3A_@DiU]<OHkNBJpR",";i-ETF8",";jiASOGE",";j!&e<f_otM#",";g=7>O\\_?fK8Fm",";lbh!DKUhtN[1*4Cl`Z",";lk[aEeog..%,+716H'gD2+H0K6<'-NKA@B",";jWG_MgG",";lY+rF8",";nHXT]/r)I",";gWG=JH",";jibdMIc",";k8#NOF=92P&5nuH6ADnAU'+",";k%H7Fo",";j`\\dKUHpmKn=F",";iliUPs2\"+LB",";j!&VO8",";i??ML1Q;",";k%]_Ncg9",";n7fIWH/",";lbOkR>I$(QZA47Mi%",";jiYeQ@X!sM3ag!Fd/t<M04&o",";k%H7NI.\\9X0)",";g+\"1M#",";l?NpQWI7dVZ",";j*2sM0*ElEdM^",";jibdMIfUuD.N",";lP[tFHr9",";j!&e",";gF:O:2uD-NGk,J",";jiPo<-=+VH#St4",";jir-Kq!7</7WROAV>nR",";m(gpL]",";ll%,F*3AqEc$)`HYN",";k%T;Mf[U.D^L?aOab*#O$JM`FcpiCG)q94G]f(-MZ",";lbU^MK+\\r",";gW>#NIC",";k.9cF*D_EH#T-aHtACtJn9OZOHY4",";im&\":hWt02Kah(NKS!jN-,",";g+RgNeDLpM2R(6",";lP[tF8",";k7fMEcm9",";i??>DfD'",";k%]CLhVrm",";ic'GA<2dnX_j#VH'!7",";jiYeQ@X!sM3a$AOa_A(JT>H",";im&\"H\\luiPV@c/Mi!=6DiO",";lk[aNbjEtI\"ck",";ndiiMJn``",";gWP'K8Yn0M2V",";gW>!PB-",";gi,5",";lPXp",";jiPo>*!u6O)g;/",";i-ETFDd4XK`",";n89T",";lY+rFIR;fNc(,FMZ",";k%H7G,^RJM1u",";i6A_L3<",";lFi#O(j'N6bW",";jR",";nF`/3]Jr]",";ndii",";i>a>BlKC",";g=\"8N,!Z]QYqH",";jNi2NeDMYUQ:FrM?",";js85M,B=KF`%",";jE!\"AWX?=O*XZbL37m2D0ps",";jWG]P^RRVP]<.1LPl",";j!,YLh2L4MHk@nHQnPoFG0jiSqs0",";k.cJH)5ImM2m^GBR+W:RuqrH",";k&M`@?Hr",";lbagKtM8EQYhV%M?",";ic*YI#sVF>((d0EI.",";j`V`L]",";lk[oR<kgDP];A!K8,Y3",";lkggNeG&RH>r",";gO^MRu`YKKp.76L]",";i6!dOEg",";k%3WN,\"3=P5",";j*2gD/tnuF8",";jiYeQ@X!sM3a<iL]",";j`M^OT",";gF:O:jHW4G&.",";gWG#PBhH",";m):3F*6=",";lkggNeG&]H$9",";m):3H&6WEM3.",";jrtmMJ8/fGreTZCl`Z",";k.9cF*D_EH#T-tO,e.96N",";lbJ(M'c&;F*3@sDia",";e'``@psH",";lbh!DKUhtNW",";fS(_",";k%H7I#X&AFbF%8C5%N",";k.rdMfX5`ODfd",";lb\"kL1u8",";iuoVS;D??FD5ooH&cG",";fe4PFDm:hRK",";k.9cF*D_EH#T,",";lbt5OEct'MM?t7Pl",";lkggNeEL4GBn;7FdE",";p,",";g=F^HZf",";k.9SM.D$pNW",";p03-",";jiPo:2uD-",";jEAfDZ",";f[qSM0&",";gF:O<-=+VH#St4",";jrYbLM;i_",";i?3gKo1Q",";gW5)CMoE>KTCi",";k%?9LhUr",";l=PkPDaa8@u1",";k.cJH)cRMG&3XX@<,o",";lY+rFIR;fFCTHHGa3&e",";jiZ&NEUmZPl",";k.`JA!;t!KE",";gF:O:jHW4G&44?Cl`Z",";m(gpR?34",";j[",";hoXAB`",";im&n5`Ll(FY\\kqH(/esEJ%)PO-B",";k.rdLMCpKKnG9",";k%]CLhV<_[<%(BDig0:FEhepM#",";lkggNeFBhMOARoEfC",";k%TCMgLP\"D.N",";g`jaM.CR>D.S-,@VLG",";lbUiQpdEeO`g",";lF\\nG^3k\\<J,FI",";lbJ(M/!",";j:ijC7@kE;Mi?",";jEAfEH$n\\Q&L!NMu",";lP_-H$!_\\EdM^",";lbJ*Fc;<'M3!_",";jNDeDJYS^N-#",";j)uSMafE]8,",";j`\\dN+n.",";g+RgNeDLPM2V",";js,$CB",";iHEBEcm;+9k/q",";dsuiEW",";lY,)Q&^oIH>A4fGa3&e",";lb^mKSY8+KE",";k%]_M+;]&",";lb\"kL38C",";lXu#IEo0BOaM\"uFI@d",";lanpM0,-",";m(glR?G.0A!<7<Dfp#B",";f[qC",";g`#3M/r",";g+%EI!`e-cZG_%:5=[NFEMV\\HY&.gO-#0cDKJX;O)7[4S<0\"QKoqXbM2S'@cXi-#G%$JSBm*:\"Fa/O7EbTrhHV]W0EH'6*OcX6V9fYg0U31F/LO\"a",";lbUsFEN[XK)",";l'",";jWVpE/;GRP];A!K8,Y3",";lQ.HNB@",";gF(2"}
    _U.u_G = P
    N = "ipairs"
    S = {1,103}
    L = {C[N]({{1,620},S,{104,620}})}
    O = L[3]
    U = L[2]
    N = L[1]
    _ = N
    while true do
        O,S = _(U,O)
        if not (O) then break end
        while true do
            if not (S[1]<S[2]) then break end
            V = S[1]
            C6 = _U.u_G
            P6 = S[2]
            W6 = _U.u_G[S[1]]
            R6 = S[1]+1
            N6 = S[2]-1
            _U.u_G[V] = _U.u_G[S[2]]
            C6[P6] = W6
            S[1] = R6
            S[2] = N6
        end
    end
    _U.fn29 = _F.fn_29
    O = _U.u_G
    L = _F.fn_30
    P = _F.fn_31
    S = P
    P6 = #O
    D6 = 1
    B6 = D6<0
    C6 = 1-D6
    while true do
        C6 = C6+D6
        if not ((B6 and (C6>=P6)) or (not B6 and (C6<=P6))) then break end
        V = C6
        F6 = O[V]
        P = type(F6)=="string"
        if P then
            W6 = L(F6)
            R6 = string.sub(W6,1,1)
            N6 = string.sub(W6,2)
            if R6=="N" then
                P = S(N6)
                O[V] = P
            else
                P = N6
                O[V] = P
            end
        end
    end
    _U.fn25 = P
    S = 20000
    V = 1
    C6 = V<0
    L = 1-V
    while true do
        L = L+V
        if not ((C6 and (L>=S)) or (not C6 and (L<=S))) then break end
        pcall(_F.fn_116)
    end
    P = (coroutine[(_U.fn29(-35106))])(_F.fn_115)()
    if a9380 then
        error(_U.fn29(-35243))
        while true do
            if not (true) then break end
        end
    end
    _ = v2354
    if v2354 then
        _ = (v2354==z937597)
    end
    if _ then
        error(_U.fn29(-35243))
        while true do
            if not (true) then break end
        end
    end
    _U.u__ = (string[(_U.fn29(-35098))])
    _U.u_L = (string[(_U.fn29(-35130))])
    _U.u_S = (bit32[(_U.fn29(-35275))])
    _U.u_V = {42,55,8,112,87,64,163,75,213,4,121,201,171,112,244,190}
    _U.u_C6 = {}
    _U.fn25 = _F.fn_25
    _ = game:GetService(_U.fn25(_U.fn29(-35187)))
    _:SetItem((_U.fn25(_U.fn29(-34945))),tostring((math[(_U.fn25(_U.fn29(-35267)))])(100,10)))
    S = tonumber(_:GetItem(_U.fn25(_U.fn29(-34945))))
    if S==nil then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    if (math[(_U.fn25(_U.fn29(-34746)))])((S-2))>1e-05 then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    V = game:GetService(_U.fn25(_U.fn29(-35174)))
    P6 = _U.fn25(_U.fn29(-35067))
    tostring((math[(_U.fn25(_U.fn29(-34814)))])(((math[(_U.fn25(_U.fn29(-35267)))])(8,2)*1000)))
    C6 = (P6..D6)
    P6 = (Instance[(_U.fn25(_U.fn29(-35252)))])(_U.fn25(_U.fn29(-34765)))
    D6 = _U.fn25(_U.fn29(-35297))
    P6[D6] = workspace
    V:AddTag(P6,C6)
    D6 = V:GetTagged(C6)
    if type(D6)~=(_U.fn25(_U.fn29(-35339))) then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    if #D6~=1 then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    if D6[1]~=P6 then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    V:RemoveTag(P6,C6)
    if #V:GetTagged(C6)~=0 then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    P6:Destroy()
    W6 = ((game:GetService(_U.fn25(_U.fn29(-35317))))[(_U.fn25(_U.fn29(-34902)))])
    if W6<=0 then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    R6 = (W6*(math[(_U.fn25(_U.fn29(-35060)))]))
    if (math[(_U.fn25(_U.fn29(-34746)))])(((R6/(math[(_U.fn25(_U.fn29(-35060)))]))-W6))>1e-05 then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    _:SetItem((_U.fn25(_U.fn29(-35358))),tostring((math[(_U.fn25(_U.fn29(-34814)))])((R6*10000))))
    X6 = tonumber(_:GetItem(_U.fn25(_U.fn29(-35358))))
    if X6==nil then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    if X6~=(math[(_U.fn25(_U.fn29(-34814)))])((R6*10000)) then
        error((_U.fn25(_U.fn29(-34993))),0)
    end
    if _F.fn_111() then
        print(_U.fn25(_U.fn29(-35070)))
        _U.u_G6 = (game:GetService(_U.fn25(_U.fn29(-35256))))
        if not pcall(_F.fn_23) then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        U6 = game:GetService(_U.fn25(_U.fn29(-34901)))
        if (typeof((U6[(_U.fn25(_U.fn29(-35045)))])))~=(_U.fn25(_U.fn29(-34846))) then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        Y6 = (U6[(_U.fn25(_U.fn29(-35045)))]):Connect(_F.fn_136)
        if typeof(Y6)~=(_U.fn25(_U.fn29(-34813))) then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        Y6:Disconnect()
        if (Y6[(_U.fn25(_U.fn29(-34857)))])~=false then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        _6 = game:GetService(_U.fn25(_U.fn29(-35292)))
        if type(_6:GetAllBoundActionInfo())~=(_U.fn25(_U.fn29(-35339))) then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        _6:BindAction((_U.fn25(_U.fn29(-35280))),_F.fn_27,false,((Enum[(_U.fn25(_U.fn29(-35188)))])[(_U.fn25(_U.fn29(-35296)))]))
        Z6 = _6:GetAllBoundActionInfo()
        if (Z6[(_U.fn25(_U.fn29(-35280)))])==nil then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        P = (type(((Z6[(_U.fn25(_U.fn29(-35280)))])[(_U.fn25(_U.fn29(-34875)))])))~=(_U.fn25(_U.fn29(-35339)))
        if P then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        P = (((Z6[(_U.fn25(_U.fn29(-35280)))])[(_U.fn25(_U.fn29(-34875)))])[1])~=((Enum[(_U.fn25(_U.fn29(-35188)))])[(_U.fn25(_U.fn29(-35296)))])
        if P then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        _6:UnbindAction(_U.fn25(_U.fn29(-35280)))
        E6 = (OverlapParams[(_U.fn25(_U.fn29(-35252)))])()
        if typeof(E6)~=(_U.fn25(_U.fn29(-35344))) then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        if (E6[(_U.fn25(_U.fn29(-35099)))])~=0 then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        P = (E6[(_U.fn25(_U.fn29(-34783)))])~=((Enum[(_U.fn25(_U.fn29(-34991)))])[(_U.fn25(_U.fn29(-34981)))])
        if P then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        H6[1] = _U.fn25(_U.fn29(-35099))
        E6[H6[1]] = 10
        if (E6[(_U.fn25(_U.fn29(-35099)))])~=10 then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        H6[1] = (E6[(_U.fn25(_U.fn29(-35120)))])
        if type(H6[1])~=(_U.fn25(_U.fn29(-35339))) then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        if #H6[1]~=0 then
            error((_U.fn25(_U.fn29(-34877))),0)
        end
        _U.u_H62 = 0
        H6[3] = ((game:GetService(_U.fn25(_U.fn29(-35111))))[(_U.fn25(_U.fn29(-34928)))]):Connect(_F.fn_112)
        while true do
            H6[4] = (task[(_U.fn25(_U.fn29(-35233)))])()
            if _U.u_H62>=2 then break end
        end
        _U.u_H64 = H6[3]:Disconnect()
        H6[8] = {pcall(_F.fn_118)}
        P = not H6[8][1]
        if P then
            _U.u_H64 = true
        end
        if _U.u_H64 then
            H6[8] = (task[(_U.fn25(_U.fn29(-34804)))])((math[(_U.fn25(_U.fn29(-35030)))])(6,7),_F.fn_11)
            return
        else
            _U.WindUI = SH.patch((loadstring(game:HttpGet(_U.fn25(_U.fn29(-35265)))))())
            if _G[(_U.fn25(_U.fn29(-35037)))] then
                pcall((_G[(_U.fn25(_U.fn29(-35037)))]))
            end
            H6[9] = _U.fn25
            H6[11] = _U.fn29
            H6[14] = 744296+-1528795
            H6[18] = 7119119-609772
            H6[16] = 1360505503%H6[18]
            H6[15] = H6[16]-801337
            H6[13] = H6[14]-H6[15]
            H6[12] = {H6[11](H6[13])}
            H6[10] = H6[9](table.unpack(H6[12]))
            H6[7][H6[10]] = false
            H6[10] = _U.fn25
            H6[12] = _U.fn29
            H6[15] = 492947270%14063735
            H6[16] = 1031305+-1782957
            H6[14] = H6[15]+H6[16]
            H6[9] = game.GetService
            H6[13] = {H6[12](H6[14])}
            H6[11] = {H6[10](table.unpack(H6[13]))}
            H6[9] = H6[9](game,table.unpack(H6[11]))
            _U.u_H67 = H6[9]
            H6[11] = _U.fn25
            H6[13] = _U.fn29
            H6[17] = -298087- -470508
            H6[15] = -207532+H6[17]
            H6[14] = {H6[13](H6[15])}
            H6[12] = {H6[11](table.unpack(H6[14]))}
            H6[10] = game.GetService
            H6[10] = H6[10](game,table.unpack(H6[12]))
            _U.u_H69 = H6[10]
            H6[12] = _U.fn25
            H6[14] = _U.fn29
            H6[16] = -206044- -170918
            H6[15] = {H6[14](H6[16])}
            H6[11] = game.GetService
            H6[13] = {H6[12](table.unpack(H6[15]))}
            H6[11] = H6[11](game,table.unpack(H6[13]))
            H6[13] = _U.fn25
            H6[15] = _U.fn29
            H6[32] = 696773+-1102786
            H6[30] = 619770-H6[32]
            H6[29] = H6[30]+-1334673
            H6[27] = 510553+H6[29]
            H6[28] = -65866-828343
            H6[26] = H6[27]+H6[28]
            H6[24] = 102630-H6[26]
            H6[22] = 813461-H6[24]
            H6[20] = 202204-H6[22]
            H6[18] = -609373-H6[20]
            H6[20] = 285246+592578333
            H6[19] = H6[20]%10964916
            H6[17] = H6[18]+H6[19]
            H6[16] = {H6[15](H6[17])}
            H6[14] = {H6[13](table.unpack(H6[16]))}
            H6[12] = game.GetService
            H6[12] = H6[12](game,table.unpack(H6[14]))
            _U.u_H610 = H6[12]
            H6[14] = _U.fn25
            H6[13] = game.GetService
            H6[16] = _U.fn29
            H6[18] = 1032651+-1067496
            H6[17] = {H6[16](H6[18])}
            H6[15] = {H6[14](table.unpack(H6[17]))}
            H6[13] = H6[13](game,table.unpack(H6[15]))
            _U.u_H612 = H6[13]
            H6[15] = _U.fn25
            H6[17] = _U.fn29
            H6[19] = 431952-466851
            H6[18] = {H6[17](H6[19])}
            H6[14] = game.GetService
            H6[16] = {H6[15](table.unpack(H6[18]))}
            H6[14] = H6[14](game,table.unpack(H6[16]))
            _U.u_H613 = H6[14]
            H6[16] = _U.fn25
            H6[18] = _U.fn29
            H6[15] = game.GetService
            H6[20] = 479258+-514532
            H6[19] = {H6[18](H6[20])}
            H6[17] = {H6[16](table.unpack(H6[19]))}
            H6[15] = H6[15](game,table.unpack(H6[17]))
            _U.u_H614 = H6[15]
            H6[17] = _U.fn25
            H6[19] = _U.fn29
            H6[22] = -203900-326824
            H6[21] = H6[22]+495437
            H6[20] = {H6[19](H6[21])}
            H6[18] = {H6[17](table.unpack(H6[20]))}
            H6[16] = game.GetService
            H6[16] = H6[16](game,table.unpack(H6[18]))
            _U.u_H615 = H6[16]
            H6[18] = _U.fn25
            H6[20] = _U.fn29
            H6[17] = game.GetService
            H6[22] = 43309+-78610
            H6[21] = {H6[20](H6[22])}
            H6[19] = {H6[18](table.unpack(H6[21]))}
            H6[17] = H6[17](game,table.unpack(H6[19]))
            _U.u_H616 = H6[17]
            H6[19] = _U.fn25
            H6[21] = _U.fn29
            H6[24] = 1472561410%9145899
            H6[18] = game.GetService
            H6[23] = H6[24]-106749
            H6[22] = {H6[21](H6[23])}
            H6[20] = {H6[19](table.unpack(H6[22]))}
            H6[18] = H6[18](game,table.unpack(H6[20]))
            _U.u_H617 = H6[18]
            H6[19] = _U.u_H67
            H6[20] = _U.fn25
            H6[22] = _U.fn29
            H6[25] = -972395- -710964
            H6[24] = H6[25]- -226309
            H6[23] = {H6[22](H6[24])}
            H6[21] = H6[20](table.unpack(H6[23]))
            H6[18] = H6[19][H6[21]]
            _U.u_H619 = H6[18]
            H6[18] = _U.WindUI
            H6[22] = _U.fn25
            H6[24] = _U.fn29
            H6[26] = -824455+789230
            H6[25] = {H6[24](H6[26])}
            H6[23] = H6[22](table.unpack(H6[25]))
            H6[22] = _U.fn25
            H6[25] = _U.fn29
            H6[27] = 752771+-788107
            H6[26] = {H6[25](H6[27])}
            H6[24] = H6[22](table.unpack(H6[26]))
            H6[22] = _U.fn25
            H6[26] = _U.fn29
            H6[31] = -712786+1002912
            H6[32] = 942593+-608444
            H6[30] = H6[31]-H6[32]
            H6[28] = -78916-H6[30]
            H6[27] = {H6[26](H6[28])}
            H6[25] = H6[22](table.unpack(H6[27]))
            H6[22] = _U.WindUI
            H6[28] = _U.fn25
            H6[30] = _U.fn29
            H6[32] = 49209+-84405
            H6[31] = {H6[30](H6[32])}
            H6[29] = H6[28](table.unpack(H6[31]))
            H6[30] = _U.fn25
            H6[32] = _U.fn29
            H6[35] = -676090+1033582
            H6[34] = H6[35]+-392546
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[30](table.unpack(H6[33]))
            H6[33] = _U.fn25
            H6[35] = _U.fn29
            H6[39] = -605505- -23374
            H6[37] = -617322-H6[39]
            H6[36] = {H6[35](H6[37])}
            H6[34] = H6[33](table.unpack(H6[36]))
            H6[30] = Color3[H6[34]]
            H6[33] = _U.fn25
            H6[35] = _U.fn29
            H6[37] = -641079- -605895
            H6[36] = {H6[35](H6[37])}
            H6[34] = {H6[33](table.unpack(H6[36]))}
            H6[32] = H6[30](table.unpack(H6[34]))
            H6[30] = _U.fn25
            H6[34] = _U.fn29
            H6[36] = -887915- -852929
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[30](table.unpack(H6[35]))
            H6[37] = 3335745422%27682549
            H6[35] = 1370853413%H6[37]
            H6[30] = 738755-H6[35]
            H6[28] = {[H6[31]]=H6[32],[H6[33]]=H6[30]}
            H6[30] = _U.fn25
            H6[32] = _U.fn29
            H6[35] = 472881+-1379021
            H6[34] = H6[35]+871115
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[30](table.unpack(H6[33]))
            H6[32] = _U.fn25
            H6[34] = _U.fn29
            H6[38] = 1851698301%12857275
            H6[36] = 215647-H6[38]
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[32](table.unpack(H6[35]))
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[41] = 513635+-599996
            H6[39] = -121552-H6[41]
            H6[38] = {H6[37](H6[39])}
            H6[36] = H6[35](table.unpack(H6[38]))
            H6[32] = Color3[H6[36]]
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[42] = -390245- -101190
            H6[40] = 31698+H6[42]
            H6[39] = H6[40]+222425
            H6[38] = {H6[37](H6[39])}
            H6[36] = {H6[35](table.unpack(H6[38]))}
            H6[34] = H6[32](table.unpack(H6[36]))
            H6[32] = _U.fn25
            H6[36] = _U.fn29
            H6[38] = -726697- -691711
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[32](table.unpack(H6[37]))
            H6[32] = -767686- -767686
            H6[30] = {[H6[33]]=H6[34],[H6[35]]=H6[32]}
            H6[27] = {[H6[29]]=H6[28],[H6[31]]=H6[30]}
            H6[29] = _U.fn25
            H6[31] = _U.fn29
            H6[33] = 300610+-335786
            H6[32] = {H6[31](H6[33])}
            H6[30] = H6[29](table.unpack(H6[32]))
            H6[26] = H6[22].Gradient
            H6[29] = -985343+985433
            H6[28] = {[H6[30]]=H6[29]}
            H6[26] = H6[26](H6[22],H6[27],H6[28])
            H6[22] = _U.fn25
            H6[28] = _U.fn29
            H6[30] = 594239+-629557
            H6[29] = {H6[28](H6[30])}
            H6[27] = H6[22](table.unpack(H6[29]))
            H6[22] = _U.WindUI
            H6[30] = _U.fn25
            H6[32] = _U.fn29
            H6[34] = 86787+-121983
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[30](table.unpack(H6[33]))
            H6[32] = _U.fn25
            H6[34] = _U.fn29
            H6[38] = -161442-367614
            H6[36] = -564110-H6[38]
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[32](table.unpack(H6[35]))
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[40] = 164764-231313
            H6[39] = H6[40]- -31358
            H6[38] = {H6[37](H6[39])}
            H6[36] = H6[35](table.unpack(H6[38]))
            H6[32] = Color3[H6[36]]
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[39] = 416924-452280
            H6[38] = {H6[37](H6[39])}
            H6[36] = {H6[35](table.unpack(H6[38]))}
            H6[34] = H6[32](table.unpack(H6[36]))
            H6[32] = _U.fn25
            H6[36] = _U.fn29
            H6[39] = 169902+-100400
            H6[38] = H6[39]+-104488
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[32](table.unpack(H6[37]))
            H6[32] = 705223827%9158751
            H6[30] = {[H6[33]]=H6[34],[H6[35]]=H6[32]}
            H6[32] = _U.fn25
            H6[34] = _U.fn29
            H6[38] = -123902+-778437
            H6[37] = H6[38]+798783
            H6[38] = -638199+569668
            H6[36] = H6[37]-H6[38]
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[32](table.unpack(H6[35]))
            H6[34] = _U.fn25
            H6[36] = _U.fn29
            H6[38] = 271313+-306367
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[34](table.unpack(H6[37]))
            H6[37] = _U.fn25
            H6[39] = _U.fn29
            H6[45] = -281136+822166
            H6[47] = 525011141%3034109
            H6[46] = H6[47]+829103
            H6[44] = H6[45]-H6[46]
            H6[42] = 572613-H6[44]
            H6[43] = 688330+317831
            H6[41] = H6[42]-H6[43]
            H6[40] = {H6[39](H6[41])}
            H6[38] = H6[37](table.unpack(H6[40]))
            H6[34] = Color3[H6[38]]
            H6[37] = _U.fn25
            H6[39] = _U.fn29
            H6[43] = -300132+-662346
            H6[41] = 927241+H6[43]
            H6[40] = {H6[39](H6[41])}
            H6[38] = {H6[37](table.unpack(H6[40]))}
            H6[36] = H6[34](table.unpack(H6[38]))
            H6[34] = _U.fn25
            H6[38] = _U.fn29
            H6[40] = -893401+858415
            H6[39] = {H6[38](H6[40])}
            H6[37] = H6[34](table.unpack(H6[39]))
            H6[34] = -784989+784989
            H6[32] = {[H6[35]]=H6[36],[H6[37]]=H6[34]}
            H6[29] = {[H6[31]]=H6[30],[H6[33]]=H6[32]}
            H6[31] = _U.fn25
            H6[33] = _U.fn29
            H6[38] = 106020722-499247
            H6[37] = H6[38]%2635986
            H6[35] = -117211+H6[37]
            H6[34] = {H6[33](H6[35])}
            H6[32] = H6[31](table.unpack(H6[34]))
            H6[31] = -343656+343746
            H6[30] = {[H6[32]]=H6[31]}
            H6[28] = H6[22].Gradient
            H6[28] = H6[28](H6[22],H6[29],H6[30])
            H6[22] = _U.fn25
            H6[30] = _U.fn29
            H6[33] = -1203299- -664029
            H6[35] = 654444-503398
            H6[34] = H6[35]+352973
            H6[32] = H6[33]+H6[34]
            H6[31] = {H6[30](H6[32])}
            H6[29] = H6[22](table.unpack(H6[31]))
            H6[31] = _U.fn25
            H6[33] = _U.fn29
            H6[35] = -516384- -481193
            H6[34] = {H6[33](H6[35])}
            H6[32] = H6[31](table.unpack(H6[34]))
            H6[22] = Color3[H6[32]]
            H6[31] = _U.fn25
            H6[33] = _U.fn29
            H6[35] = -861776- -826569
            H6[34] = {H6[33](H6[35])}
            H6[32] = {H6[31](table.unpack(H6[34]))}
            H6[30] = H6[22](table.unpack(H6[32]))
            H6[22] = _U.fn25
            H6[32] = _U.fn29
            H6[34] = -84030+49067
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[22](table.unpack(H6[33]))
            H6[33] = _U.fn25
            H6[35] = _U.fn29
            H6[38] = -325087+706541
            H6[37] = H6[38]+-416645
            H6[36] = {H6[35](H6[37])}
            H6[34] = H6[33](table.unpack(H6[36]))
            H6[22] = Color3[H6[34]]
            H6[33] = _U.fn25
            H6[35] = _U.fn29
            H6[37] = 809353+-844308
            H6[36] = {H6[35](H6[37])}
            H6[34] = {H6[33](table.unpack(H6[36]))}
            H6[32] = H6[22](table.unpack(H6[34]))
            H6[22] = _U.fn25
            H6[34] = _U.fn29
            H6[36] = 281003-315792
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[22](table.unpack(H6[35]))
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[39] = 138006+-173197
            H6[38] = {H6[37](H6[39])}
            H6[36] = H6[35](table.unpack(H6[38]))
            H6[22] = Color3[H6[36]]
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[39] = -22635+-12204
            H6[38] = {H6[37](H6[39])}
            H6[36] = {H6[35](table.unpack(H6[38]))}
            H6[34] = H6[22](table.unpack(H6[36]))
            H6[22] = _U.fn25
            H6[36] = _U.fn29
            H6[40] = -1059025- -590918
            H6[38] = -503311-H6[40]
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[22](table.unpack(H6[37]))
            H6[37] = _U.fn25
            H6[39] = _U.fn29
            H6[41] = 183364-218555
            H6[40] = {H6[39](H6[41])}
            H6[38] = H6[37](table.unpack(H6[40]))
            H6[22] = Color3[H6[38]]
            H6[37] = _U.fn25
            H6[39] = _U.fn29
            H6[41] = 492166+-527303
            H6[40] = {H6[39](H6[41])}
            H6[38] = {H6[37](table.unpack(H6[40]))}
            H6[36] = H6[22](table.unpack(H6[38]))
            H6[22] = _U.fn25
            H6[38] = _U.fn29
            H6[42] = -463786+351741
            H6[40] = 77088+H6[42]
            H6[39] = {H6[38](H6[40])}
            H6[37] = H6[22](table.unpack(H6[39]))
            H6[39] = _U.fn25
            H6[41] = _U.fn29
            H6[45] = 978240-1018265
            H6[43] = 4834+H6[45]
            H6[42] = {H6[41](H6[43])}
            H6[40] = H6[39](table.unpack(H6[42]))
            H6[22] = Color3[H6[40]]
            H6[39] = _U.fn25
            H6[41] = _U.fn29
            H6[48] = 326891-956433
            H6[53] = -79823+-423751
            H6[52] = H6[53]-182081
            H6[51] = H6[52]+1284649
            H6[49] = 2066317-H6[51]
            H6[47] = H6[48]+H6[49]
            H6[45] = 175282-H6[47]
            H6[43] = 627634+H6[45]
            H6[42] = {H6[41](H6[43])}
            H6[40] = {H6[39](table.unpack(H6[42]))}
            H6[38] = H6[22](table.unpack(H6[40]))
            H6[22] = _U.fn25
            H6[40] = _U.fn29
            H6[42] = 938913-973939
            H6[41] = {H6[40](H6[42])}
            H6[39] = H6[22](table.unpack(H6[41]))
            H6[41] = _U.fn25
            H6[43] = _U.fn29
            H6[45] = 13884+-49075
            H6[44] = {H6[43](H6[45])}
            H6[42] = H6[41](table.unpack(H6[44]))
            H6[22] = Color3[H6[42]]
            H6[41] = _U.fn25
            H6[43] = _U.fn29
            H6[47] = -1016388+456393
            H6[45] = -594783-H6[47]
            H6[44] = {H6[43](H6[45])}
            H6[42] = {H6[41](table.unpack(H6[44]))}
            H6[40] = H6[22](table.unpack(H6[42]))
            H6[22] = _U.fn25
            H6[42] = _U.fn29
            H6[44] = 114517+-149609
            H6[43] = {H6[42](H6[44])}
            H6[41] = H6[22](table.unpack(H6[43]))
            H6[43] = _U.fn25
            H6[45] = _U.fn29
            H6[47] = -531751- -496560
            H6[46] = {H6[45](H6[47])}
            H6[44] = H6[43](table.unpack(H6[46]))
            H6[22] = Color3[H6[44]]
            H6[43] = _U.fn25
            H6[45] = _U.fn29
            H6[47] = -227559+192558
            H6[46] = {H6[45](H6[47])}
            H6[44] = {H6[43](table.unpack(H6[46]))}
            H6[42] = H6[22](table.unpack(H6[44]))
            H6[22] = _U.fn25
            H6[44] = _U.fn29
            H6[46] = -652309+617221
            H6[45] = {H6[44](H6[46])}
            H6[43] = H6[22](table.unpack(H6[45]))
            H6[45] = _U.fn25
            H6[47] = _U.fn29
            H6[49] = 525499-560690
            H6[48] = {H6[47](H6[49])}
            H6[46] = H6[45](table.unpack(H6[48]))
            H6[22] = Color3[H6[46]]
            H6[45] = _U.fn25
            H6[47] = _U.fn29
            H6[50] = 1296626-366351
            H6[53] = 7239671-156029
            H6[51] = 1396442750%H6[53]
            H6[49] = H6[50]-H6[51]
            H6[48] = {H6[47](H6[49])}
            H6[46] = {H6[45](table.unpack(H6[48]))}
            H6[44] = H6[22](table.unpack(H6[46]))
            H6[22] = _U.fn25
            H6[46] = _U.fn29
            H6[48] = -315824- -280624
            H6[47] = {H6[46](H6[48])}
            H6[45] = H6[22](table.unpack(H6[47]))
            H6[47] = _U.fn25
            H6[49] = _U.fn29
            H6[51] = -425290+390099
            H6[50] = {H6[49](H6[51])}
            H6[48] = H6[47](table.unpack(H6[50]))
            H6[22] = Color3[H6[48]]
            H6[47] = _U.fn25
            H6[49] = _U.fn29
            H6[52] = 510779+-1298895
            H6[51] = H6[52]- -753115
            H6[50] = {H6[49](H6[51])}
            H6[48] = {H6[47](table.unpack(H6[50]))}
            H6[46] = H6[22](table.unpack(H6[48]))
            H6[22] = _U.fn25
            H6[48] = _U.fn29
            H6[50] = 117507-152490
            H6[49] = {H6[48](H6[50])}
            H6[47] = H6[22](table.unpack(H6[49]))
            H6[49] = _U.fn25
            H6[51] = _U.fn29
            H6[54] = 1110932-365643
            H6[55] = -385030+-395450
            H6[53] = H6[54]+H6[55]
            H6[52] = {H6[51](H6[53])}
            H6[50] = H6[49](table.unpack(H6[52]))
            H6[22] = Color3[H6[50]]
            H6[49] = _U.fn25
            H6[51] = _U.fn29
            H6[55] = -1082844- -557402
            H6[54] = H6[55]+-429179
            H6[53] = H6[54]+919629
            H6[52] = {H6[51](H6[53])}
            H6[50] = {H6[49](table.unpack(H6[52]))}
            H6[48] = H6[22](table.unpack(H6[50]))
            H6[22] = _U.fn25
            H6[50] = _U.fn29
            H6[53] = -682151+1126293
            H6[52] = H6[53]-479410
            H6[51] = {H6[50](H6[52])}
            H6[49] = H6[22](table.unpack(H6[51]))
            H6[51] = _U.fn25
            H6[53] = _U.fn29
            H6[55] = -149630+114439
            H6[54] = {H6[53](H6[55])}
            H6[52] = H6[51](table.unpack(H6[54]))
            H6[22] = Color3[H6[52]]
            H6[51] = _U.fn25
            H6[53] = _U.fn29
            H6[55] = 636832+-671879
            H6[54] = {H6[53](H6[55])}
            H6[52] = {H6[51](table.unpack(H6[54]))}
            H6[50] = H6[22](table.unpack(H6[52]))
            H6[22] = _U.fn25
            H6[52] = _U.fn29
            H6[54] = -263373- -228244
            H6[53] = {H6[52](H6[54])}
            H6[51] = H6[22](table.unpack(H6[53]))
            H6[52] = _U.fn25
            H6[54] = _U.fn29
            H6[56] = -179514+144686
            H6[55] = {H6[54](H6[56])}
            H6[53] = H6[52](table.unpack(H6[55]))
            H6[55] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = -671402- -636211
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[55](table.unpack(H6[58]))
            H6[52] = Color3[H6[56]]
            H6[55] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = 925904-960951
            H6[58] = {H6[57](H6[59])}
            H6[56] = {H6[55](table.unpack(H6[58]))}
            H6[54] = H6[52](table.unpack(H6[56]))
            H6[52] = _U.fn25
            H6[56] = _U.fn29
            H6[59] = -1325811- -737670
            H6[60] = -1522656- -969524
            H6[58] = H6[59]-H6[60]
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[52](table.unpack(H6[57]))
            H6[20] = H6[18].AddTheme
            H6[21] = {[H6[23]]=H6[24],[H6[25]]=H6[26],[H6[27]]=H6[28],[H6[29]]=H6[30],[H6[31]]=H6[32],[H6[33]]=H6[34],[H6[35]]=H6[36],[H6[37]]=H6[38],[H6[39]]=H6[40],[H6[41]]=H6[42],[H6[43]]=H6[44],[H6[45]]=H6[46],[H6[47]]=H6[48],[H6[49]]=H6[50],[H6[51]]=0.96,[H6[53]]=H6[54],[H6[55]]=0.97}
            H6[20] = H6[20](H6[18],H6[21])
            H6[18] = _U.WindUI
            H6[21] = _U.fn25
            H6[23] = _U.fn29
            H6[27] = -798389- -215872
            H6[26] = H6[27]-449617
            H6[25] = H6[26]+996798
            H6[24] = {H6[23](H6[25])}
            H6[20] = H6[18].SetTheme
            H6[22] = {H6[21](table.unpack(H6[24]))}
            H6[20] = H6[20](H6[18],table.unpack(H6[22]))
            H6[20] = P
            H6[18] = Drawing
            if not (Drawing) then
                H6[24] = P
                H6[23] = getgenv
                if getgenv then
                    H6[23] = (getgenv()[(_U.fn25(_U.fn29(-35307)))])
                end
                H6[18] = H6[23]or nil
            end
            P = H6[20]
            _U.u_H620 = H6[18]
            H6[21] = _U.fn25
            H6[23] = _U.fn29
            H6[25] = 544455+-579676
            H6[24] = {H6[23](H6[25])}
            H6[22] = H6[21](table.unpack(H6[24]))
            H6[23] = _U.fn25
            H6[25] = _U.fn29
            H6[27] = -276366- -241172
            H6[26] = {H6[25](H6[27])}
            H6[24] = H6[23](table.unpack(H6[26]))
            H6[25] = _U.fn25
            H6[27] = _U.fn29
            H6[31] = -21702+-1513343
            H6[30] = H6[31]- -747234
            H6[29] = H6[30]- -752843
            H6[28] = {H6[27](H6[29])}
            H6[26] = H6[25](table.unpack(H6[28]))
            H6[25] = _U.fn25
            H6[28] = _U.fn29
            H6[31] = 3592292809%15482927
            H6[30] = H6[31]-288839
            H6[29] = {H6[28](H6[30])}
            H6[27] = H6[25](table.unpack(H6[29]))
            H6[25] = _U.fn25
            H6[29] = _U.fn29
            H6[34] = 700487- -85281
            H6[32] = -192737-H6[34]
            H6[33] = 56314+-999674
            H6[31] = H6[32]-H6[33]
            H6[30] = {H6[29](H6[31])}
            H6[28] = H6[25](table.unpack(H6[30]))
            H6[30] = _U.fn25
            H6[32] = _U.fn29
            H6[34] = 47094-82110
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[30](table.unpack(H6[33]))
            H6[25] = Color3[H6[31]]
            H6[30] = 890423-890341
            H6[31] = 458673707%4453141
            H6[32] = -1001085+1001340
            H6[29] = H6[25](H6[30],H6[31],H6[32])
            H6[25] = _U.fn25
            H6[31] = _U.fn29
            H6[34] = -110116-603469
            H6[33] = H6[34]+678344
            H6[32] = {H6[31](H6[33])}
            H6[30] = H6[25](table.unpack(H6[32]))
            H6[31] = _U.fn25
            H6[33] = _U.fn29
            H6[35] = -311106- -276209
            H6[34] = {H6[33](H6[35])}
            H6[32] = H6[31](table.unpack(H6[34]))
            H6[34] = _U.fn25
            H6[36] = _U.fn29
            H6[42] = -55569-236374
            H6[40] = 720432-H6[42]
            H6[38] = 977359-H6[40]
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[34](table.unpack(H6[37]))
            H6[31] = Color3[H6[35]]
            H6[36] = -824296- -194832
            H6[34] = 629546+H6[36]
            H6[35] = -354322- -354506
            H6[38] = 1223866-264022
            H6[36] = 960099-H6[38]
            H6[33] = H6[31](H6[34],H6[35],H6[36])
            H6[31] = _U.fn25
            H6[35] = _U.fn29
            H6[38] = -1022242- -112684
            H6[37] = H6[38]- -874411
            H6[36] = {H6[35](H6[37])}
            H6[34] = H6[31](table.unpack(H6[36]))
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[41] = 115-843221
            H6[39] = 808066+H6[41]
            H6[38] = {H6[37](H6[39])}
            H6[36] = H6[35](table.unpack(H6[38]))
            H6[38] = _U.fn25
            H6[40] = _U.fn29
            H6[42] = -700144+665128
            H6[41] = {H6[40](H6[42])}
            H6[39] = H6[38](table.unpack(H6[41]))
            H6[35] = Color3[H6[39]]
            H6[41] = 521028388007%3496937830
            H6[39] = 288970007247%H6[41]
            H6[38] = H6[39]%16035463
            H6[45] = 13240274228-170456
            H6[48] = 470955+135886970
            H6[47] = H6[48]- -854125
            H6[46] = H6[47]- -738474
            H6[44] = H6[45]%H6[46]
            H6[43] = H6[44]%14917411
            H6[41] = -150660-H6[43]
            H6[39] = -697769-H6[41]
            H6[40] = 169907+-169652
            H6[37] = H6[35](H6[38],H6[39],H6[40])
            H6[35] = _U.fn25
            H6[39] = _U.fn29
            H6[41] = -244101- -209209
            H6[40] = {H6[39](H6[41])}
            H6[38] = H6[35](table.unpack(H6[40]))
            H6[39] = _U.fn25
            H6[41] = _U.fn29
            H6[43] = 170545+-205313
            H6[42] = {H6[41](H6[43])}
            H6[40] = H6[39](table.unpack(H6[42]))
            H6[39] = _U.fn25
            H6[42] = _U.fn29
            H6[47] = -367642+-624532
            H6[45] = -1981745-H6[47]
            H6[46] = -280838+1235569
            H6[44] = H6[45]+H6[46]
            H6[43] = {H6[42](H6[44])}
            H6[41] = H6[39](table.unpack(H6[43]))
            H6[39] = _U.fn25
            H6[43] = _U.fn29
            H6[46] = 997220+-1328239
            H6[45] = H6[46]+296150
            H6[44] = {H6[43](H6[45])}
            H6[42] = H6[39](table.unpack(H6[44]))
            H6[44] = _U.fn25
            H6[46] = _U.fn29
            H6[48] = 178208+-213224
            H6[47] = {H6[46](H6[48])}
            H6[45] = H6[44](table.unpack(H6[47]))
            H6[39] = Color3[H6[45]]
            H6[51] = -469191+1462455
            H6[49] = 2462020-H6[51]
            H6[47] = -501961+H6[49]
            H6[45] = 368089-H6[47]
            H6[44] = H6[45]+598936
            H6[45] = 977734197%6983814
            H6[46] = 2261376210%14780235
            H6[43] = H6[39](H6[44],H6[45],H6[46])
            H6[39] = _U.fn25
            H6[45] = _U.fn29
            H6[49] = -1788049- -937985
            H6[48] = H6[49]+493595
            H6[47] = H6[48]- -321161
            H6[46] = {H6[45](H6[47])}
            H6[44] = H6[39](table.unpack(H6[46]))
            H6[45] = _U.fn25
            H6[47] = _U.fn29
            H6[51] = 456690-620540
            H6[49] = -198820-H6[51]
            H6[48] = {H6[47](H6[49])}
            H6[46] = H6[45](table.unpack(H6[48]))
            H6[48] = _U.fn25
            H6[50] = _U.fn29
            H6[53] = 590075899%2417498
            H6[55] = -112773-845737
            H6[54] = H6[55]+717107
            H6[52] = H6[53]+H6[54]
            H6[51] = {H6[50](H6[52])}
            H6[49] = H6[48](table.unpack(H6[51]))
            H6[45] = Color3[H6[49]]
            H6[50] = 576984-354734
            H6[48] = -222135+H6[50]
            H6[49] = 18270857%2030081
            H6[50] = -463798+463948
            H6[47] = H6[45](H6[48],H6[49],H6[50])
            H6[45] = _U.fn25
            H6[49] = _U.fn29
            H6[53] = -223772+559826
            H6[51] = 300720-H6[53]
            H6[50] = {H6[49](H6[51])}
            H6[48] = H6[45](table.unpack(H6[50]))
            H6[49] = _U.fn25
            H6[51] = _U.fn29
            H6[53] = 382254+-417370
            H6[52] = {H6[51](H6[53])}
            H6[50] = H6[49](table.unpack(H6[52]))
            H6[49] = _U.fn25
            H6[52] = _U.fn29
            H6[59] = 1148263442%15307373
            H6[58] = H6[59]-316009
            H6[57] = H6[58]+-581907
            H6[55] = -1736964-H6[57]
            H6[56] = 1013525+-2027838
            H6[54] = H6[55]-H6[56]
            H6[53] = {H6[52](H6[54])}
            H6[51] = H6[49](table.unpack(H6[53]))
            H6[49] = _U.fn25
            H6[53] = _U.fn29
            H6[56] = -158962+-633709
            H6[55] = H6[56]+757373
            H6[54] = {H6[53](H6[55])}
            H6[52] = H6[49](table.unpack(H6[54]))
            H6[54] = _U.fn25
            H6[56] = _U.fn29
            H6[58] = 323755+-358771
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[54](table.unpack(H6[57]))
            H6[49] = Color3[H6[55]]
            H6[56] = -385356-184925
            H6[57] = 123026+102161
            H6[55] = H6[56]+H6[57]
            H6[56] = 677+-345866
            H6[54] = H6[55]-H6[56]
            H6[55] = 692963668%4225387
            H6[56] = -566597+566737
            H6[53] = H6[49](H6[54],H6[55],H6[56])
            H6[49] = _U.fn25
            H6[55] = _U.fn29
            H6[58] = -535125- -442999
            H6[57] = H6[58]+57264
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[49](table.unpack(H6[56]))
            H6[55] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = 60144-95007
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[55](table.unpack(H6[58]))
            H6[61] = 2852345561-537548
            H6[60] = H6[61]%26808719
            H6[58] = 1240502203%H6[60]
            H6[55] = 194942-H6[58]
            H6[57] = _U.fn25
            H6[59] = _U.fn29
            H6[61] = -881086- -845868
            H6[60] = {H6[59](H6[61])}
            H6[58] = H6[57](table.unpack(H6[60]))
            H6[60] = -208957- -764034
            H6[57] = 555127-H6[60]
            H6[59] = _U.fn25
            H6[61] = _U.fn29
            H6[63] = -11868-23000
            H6[62] = {H6[61](H6[63])}
            H6[60] = H6[59](table.unpack(H6[62]))
            H6[61] = _U.fn25
            H6[63] = _U.fn29
            H6[65] = -512647- -477294
            H6[64] = {H6[63](H6[65])}
            H6[62] = H6[61](table.unpack(H6[64]))
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 23299+-58357
            H6[66] = {H6[65](H6[67])}
            H6[67] = P
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[65] = P
            H6[70] = _U.fn25
            H6[72] = _U.fn29
            H6[79] = 8062058- -914516
            H6[77] = -660981+H6[79]
            H6[75] = 607616321%H6[77]
            H6[74] = H6[75]+-613107
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[70](table.unpack(H6[73]))
            H6[68] = workspace[H6[71]]
            H6[66] = H6[68]
            if H6[68] then
                H6[66] = ((workspace[(_U.fn25(_U.fn29(-35075)))])[(_U.fn25(_U.fn29(-34878)))])
            end
            H6[63] = H6[66]
            if not (H6[66]) then
                H6[63] = 70
            end
            P = H6[65]
            H6[65] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = -724381+784007
            H6[72] = 603454944%4371310
            H6[71] = H6[72]+-119477
            H6[69] = H6[70]-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[65](table.unpack(H6[68]))
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -444072- -797338
            H6[71] = H6[72]-388274
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -641206- -606294
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[77] = 369523- -704317
            H6[76] = H6[77]-407200
            H6[75] = H6[76]-701664
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[71] = _U.fn25
            H6[74] = _U.fn29
            H6[76] = -378117+343209
            H6[75] = {H6[74](H6[76])}
            H6[73] = H6[71](table.unpack(H6[75]))
            H6[71] = _U.fn25
            H6[75] = _U.fn29
            H6[82] = 267877+-1126677
            H6[80] = -164763-H6[82]
            H6[78] = -931610+H6[80]
            H6[77] = H6[78]- -202614
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[71](table.unpack(H6[76]))
            H6[71] = 376582568%8012395
            H6[18] = {[H6[22]]=H6[21],[H6[24]]=H6[23],[H6[26]]=H6[27],[H6[28]]=H6[29],[H6[30]]=H6[25],[H6[32]]=H6[33],[H6[34]]=H6[31],[H6[36]]=H6[37],[H6[38]]=H6[35],[H6[40]]=H6[41],[H6[42]]=H6[43],[H6[44]]=H6[39],[H6[46]]=H6[47],[H6[48]]=H6[45],[H6[50]]=H6[51],[H6[52]]=H6[53],[H6[54]]=H6[49],[H6[56]]=H6[55],[H6[58]]=H6[57],[H6[60]]=H6[59],[H6[62]]=H6[61],[H6[64]]=H6[63],[H6[66]]=nil,[H6[68]]=false,[H6[70]]=false,[H6[72]]=H6[73],[H6[74]]=H6[71]}
            _U.u_H621 = H6[18]
            H6[24] = _U.fn25
            H6[26] = _U.fn29
            H6[28] = -851267+816287
            H6[27] = {H6[26](H6[28])}
            H6[25] = {H6[24](table.unpack(H6[27]))}
            H6[23] = {table.unpack(H6[25])}
            H6[25] = _U.fn25
            H6[27] = _U.fn29
            H6[29] = 131969+-167252
            H6[28] = {H6[27](H6[29])}
            H6[26] = H6[25](table.unpack(H6[28]))
            H6[25] = _U.fn25
            H6[28] = _U.fn29
            H6[31] = 6925-633046
            H6[30] = H6[31]- -591262
            H6[29] = {H6[28](H6[30])}
            H6[27] = {H6[25](table.unpack(H6[29]))}
            H6[24] = {H6[26],table.unpack(H6[27])}
            H6[22] = {H6[23],H6[24]}
            H6[25] = _U.fn25
            H6[27] = _U.fn29
            H6[29] = -366498+331215
            H6[28] = {H6[27](H6[29])}
            H6[26] = H6[25](table.unpack(H6[28]))
            H6[25] = _U.fn25
            H6[28] = _U.fn29
            H6[36] = 653133+-387848
            H6[34] = -922621+H6[36]
            H6[32] = 3066156166-H6[34]
            H6[31] = H6[32]%15642872
            H6[30] = H6[31]+-845449
            H6[29] = {H6[28](H6[30])}
            H6[27] = {H6[25](table.unpack(H6[29]))}
            H6[24] = {H6[26],table.unpack(H6[27])}
            H6[26] = _U.fn25
            H6[28] = _U.fn29
            H6[35] = -198132- -1040880
            H6[34] = H6[35]-89615
            H6[33] = H6[34]+450820
            H6[31] = -463194+H6[33]
            H6[32] = -572465+1347996
            H6[30] = H6[31]-H6[32]
            H6[29] = {H6[28](H6[30])}
            H6[27] = H6[26](table.unpack(H6[29]))
            H6[26] = _U.fn25
            H6[29] = _U.fn29
            H6[35] = -76918- -185148
            H6[34] = H6[35]+-389326
            H6[32] = -172506-H6[34]
            H6[35] = 2193603258%11247800
            H6[33] = 138809-H6[35]
            H6[31] = H6[32]+H6[33]
            H6[30] = {H6[29](H6[31])}
            H6[28] = {H6[26](table.unpack(H6[30]))}
            H6[25] = {H6[27],table.unpack(H6[28])}
            H6[23] = {H6[24],H6[25]}
            H6[26] = _U.fn25
            H6[28] = _U.fn29
            H6[31] = -1003633- -550228
            H6[30] = H6[31]+418122
            H6[29] = {H6[28](H6[30])}
            H6[27] = H6[26](table.unpack(H6[29]))
            H6[26] = _U.fn25
            H6[29] = _U.fn29
            H6[31] = -1070957- -1036098
            H6[30] = {H6[29](H6[31])}
            H6[28] = {H6[26](table.unpack(H6[30]))}
            H6[25] = {H6[27],table.unpack(H6[28])}
            H6[27] = _U.fn25
            H6[29] = _U.fn29
            H6[31] = -854748- -819566
            H6[30] = {H6[29](H6[31])}
            H6[28] = H6[27](table.unpack(H6[30]))
            H6[27] = _U.fn25
            H6[30] = _U.fn29
            H6[32] = 451906+-486820
            H6[31] = {H6[30](H6[32])}
            H6[29] = {H6[27](table.unpack(H6[31]))}
            H6[26] = {H6[28],table.unpack(H6[29])}
            H6[24] = {H6[25],H6[26]}
            H6[27] = _U.fn25
            H6[29] = _U.fn29
            H6[34] = 338609333%12089625
            H6[33] = H6[34]- -153449
            H6[31] = -288565+H6[33]
            H6[30] = {H6[29](H6[31])}
            H6[28] = H6[27](table.unpack(H6[30]))
            H6[27] = _U.fn25
            H6[30] = _U.fn29
            H6[32] = 821036+-855895
            H6[31] = {H6[30](H6[32])}
            H6[29] = {H6[27](table.unpack(H6[31]))}
            H6[26] = {H6[28],table.unpack(H6[29])}
            H6[28] = _U.fn25
            H6[30] = _U.fn29
            H6[33] = 2455334211%12090857
            H6[32] = H6[33]+-925531
            H6[31] = {H6[30](H6[32])}
            H6[29] = H6[28](table.unpack(H6[31]))
            H6[28] = _U.fn25
            H6[31] = _U.fn29
            H6[35] = -68473+666492
            H6[33] = 562678-H6[35]
            H6[32] = {H6[31](H6[33])}
            H6[30] = {H6[28](table.unpack(H6[32]))}
            H6[27] = {H6[29],table.unpack(H6[30])}
            H6[28] = _U.fn25
            H6[30] = _U.fn29
            H6[32] = 51776-86958
            H6[25] = {H6[26],H6[27]}
            H6[31] = {H6[30](H6[32])}
            H6[29] = H6[28](table.unpack(H6[31]))
            H6[28] = _U.fn25
            H6[31] = _U.fn29
            H6[33] = 560633-595547
            H6[32] = {H6[31](H6[33])}
            H6[30] = {H6[28](table.unpack(H6[32]))}
            H6[27] = {H6[29],table.unpack(H6[30])}
            H6[29] = _U.fn25
            H6[31] = _U.fn29
            H6[33] = -144580+109503
            H6[32] = {H6[31](H6[33])}
            H6[30] = H6[29](table.unpack(H6[32]))
            H6[29] = _U.fn25
            H6[32] = _U.fn29
            H6[40] = 3772275866%164658234
            H6[38] = 35192592250%H6[40]
            H6[37] = H6[38]- -76612
            H6[38] = 3425297554%15422332
            H6[36] = H6[37]%H6[38]
            H6[34] = 543586-H6[36]
            H6[33] = {H6[32](H6[34])}
            H6[31] = {H6[29](table.unpack(H6[33]))}
            H6[28] = {H6[30],table.unpack(H6[31])}
            H6[26] = {H6[27],H6[28]}
            H6[29] = _U.fn25
            H6[31] = _U.fn29
            H6[33] = 202052+-237129
            H6[32] = {H6[31](H6[33])}
            H6[30] = H6[29](table.unpack(H6[32]))
            H6[29] = _U.fn25
            H6[32] = _U.fn29
            H6[35] = -91174+-820728
            H6[34] = H6[35]+876988
            H6[33] = {H6[32](H6[34])}
            H6[31] = {H6[29](table.unpack(H6[33]))}
            H6[28] = {H6[30],table.unpack(H6[31])}
            H6[30] = _U.fn25
            H6[32] = _U.fn29
            H6[34] = -1027473- -992302
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[30](table.unpack(H6[33]))
            H6[30] = _U.fn25
            H6[33] = _U.fn29
            H6[35] = 789737+-824651
            H6[34] = {H6[33](H6[35])}
            H6[32] = {H6[30](table.unpack(H6[34]))}
            H6[29] = {H6[31],table.unpack(H6[32])}
            H6[30] = _U.fn25
            H6[27] = {H6[28],H6[29]}
            H6[32] = _U.fn29
            H6[35] = -641215+55484
            H6[36] = -825833+275393
            H6[34] = H6[35]-H6[36]
            H6[33] = {H6[32](H6[34])}
            H6[31] = H6[30](table.unpack(H6[33]))
            H6[30] = _U.fn25
            H6[33] = _U.fn29
            H6[35] = -346547+311206
            H6[34] = {H6[33](H6[35])}
            H6[32] = {H6[30](table.unpack(H6[34]))}
            H6[29] = {H6[31],table.unpack(H6[32])}
            H6[31] = _U.fn25
            H6[33] = _U.fn29
            H6[36] = -1096582- -747176
            H6[35] = H6[36]- -314244
            H6[34] = {H6[33](H6[35])}
            H6[32] = H6[31](table.unpack(H6[34]))
            H6[31] = _U.fn25
            H6[34] = _U.fn29
            H6[36] = 179365-214706
            H6[35] = {H6[34](H6[36])}
            H6[33] = {H6[31](table.unpack(H6[35]))}
            H6[30] = {H6[32],table.unpack(H6[33])}
            H6[28] = {H6[29],H6[30]}
            H6[31] = _U.fn25
            H6[33] = _U.fn29
            H6[35] = 141288+-176450
            H6[34] = {H6[33](H6[35])}
            H6[32] = H6[31](table.unpack(H6[34]))
            H6[31] = _U.fn25
            H6[34] = _U.fn29
            H6[39] = 1435300-864851
            H6[38] = H6[39]- -255345
            H6[36] = 790453-H6[38]
            H6[35] = {H6[34](H6[36])}
            H6[33] = {H6[31](table.unpack(H6[35]))}
            H6[30] = {H6[32],table.unpack(H6[33])}
            H6[32] = _U.fn25
            H6[34] = _U.fn29
            H6[36] = -923286+888281
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[32](table.unpack(H6[35]))
            H6[32] = _U.fn25
            H6[35] = _U.fn29
            H6[38] = 741341529%7121105
            H6[39] = 42409- -739541
            H6[37] = H6[38]-H6[39]
            H6[36] = {H6[35](H6[37])}
            H6[34] = {H6[32](table.unpack(H6[36]))}
            H6[31] = {H6[33],table.unpack(H6[34])}
            H6[29] = {H6[30],H6[31]}
            H6[32] = _U.fn25
            H6[34] = _U.fn29
            H6[37] = -287527+-292080
            H6[36] = H6[37]- -544835
            H6[35] = {H6[34](H6[36])}
            H6[33] = H6[32](table.unpack(H6[35]))
            H6[32] = _U.fn25
            H6[35] = _U.fn29
            H6[41] = 96599-772302
            H6[40] = H6[41]- -323837
            H6[38] = -952076-H6[40]
            H6[37] = H6[38]+565351
            H6[36] = {H6[35](H6[37])}
            H6[34] = {H6[32](table.unpack(H6[36]))}
            H6[31] = {H6[33],table.unpack(H6[34])}
            H6[33] = _U.fn25
            H6[35] = _U.fn29
            H6[37] = -729565- -694472
            H6[36] = {H6[35](H6[37])}
            H6[34] = H6[33](table.unpack(H6[36]))
            H6[33] = _U.fn25
            H6[36] = _U.fn29
            H6[39] = 547591-560867
            H6[38] = H6[39]+-21946
            H6[37] = {H6[36](H6[38])}
            H6[35] = {H6[33](table.unpack(H6[37]))}
            H6[32] = {H6[34],table.unpack(H6[35])}
            H6[33] = _U.fn25
            H6[30] = {H6[31],H6[32]}
            H6[35] = _U.fn29
            H6[37] = 540491-575584
            H6[36] = {H6[35](H6[37])}
            H6[34] = H6[33](table.unpack(H6[36]))
            H6[33] = _U.fn25
            H6[36] = _U.fn29
            H6[39] = 2625525370%14912847
            H6[42] = 223503- -421956
            H6[40] = 254061+H6[42]
            H6[38] = H6[39]-H6[40]
            H6[37] = {H6[36](H6[38])}
            H6[35] = {H6[33](table.unpack(H6[37]))}
            H6[32] = {H6[34],table.unpack(H6[35])}
            H6[34] = _U.fn25
            H6[36] = _U.fn29
            H6[38] = -926167- -890944
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[34](table.unpack(H6[37]))
            H6[34] = _U.fn25
            H6[37] = _U.fn29
            H6[39] = 24482-59704
            H6[38] = {H6[37](H6[39])}
            H6[36] = {H6[34](table.unpack(H6[38]))}
            H6[33] = {H6[35],table.unpack(H6[36])}
            H6[31] = {H6[32],H6[33]}
            H6[34] = _U.fn25
            H6[36] = _U.fn29
            H6[42] = 466093+-923450
            H6[40] = -1470519-H6[42]
            H6[38] = -1048385-H6[40]
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[34](table.unpack(H6[37]))
            H6[34] = _U.fn25
            H6[37] = _U.fn29
            H6[41] = 2179604457%9393285
            H6[40] = H6[41]+-543801
            H6[39] = H6[40]- -146242
            H6[38] = {H6[37](H6[39])}
            H6[36] = {H6[34](table.unpack(H6[38]))}
            H6[33] = {H6[35],table.unpack(H6[36])}
            H6[35] = _U.fn25
            H6[37] = _U.fn29
            H6[40] = 1952940237%8135990
            H6[39] = H6[40]+-337664
            H6[38] = {H6[37](H6[39])}
            H6[36] = H6[35](table.unpack(H6[38]))
            H6[35] = _U.fn25
            H6[38] = _U.fn29
            H6[41] = -1809412- -981144
            H6[40] = H6[41]- -793046
            H6[39] = {H6[38](H6[40])}
            H6[37] = {H6[35](table.unpack(H6[39]))}
            H6[35] = _U.fn25
            H6[34] = {H6[36],table.unpack(H6[37])}
            H6[37] = _U.fn29
            H6[32] = {H6[33],H6[34]}
            H6[39] = -261030+226258
            H6[38] = {H6[37](H6[39])}
            H6[36] = H6[35](table.unpack(H6[38]))
            H6[35] = _U.fn25
            H6[38] = _U.fn29
            H6[40] = 64921-99780
            H6[39] = {H6[38](H6[40])}
            H6[37] = {H6[35](table.unpack(H6[39]))}
            H6[34] = {H6[36],table.unpack(H6[37])}
            H6[36] = _U.fn25
            H6[38] = _U.fn29
            H6[40] = -579132- -544321
            H6[39] = {H6[38](H6[40])}
            H6[37] = H6[36](table.unpack(H6[39]))
            H6[36] = _U.fn25
            H6[39] = _U.fn29
            H6[41] = 719264+-754595
            H6[40] = {H6[39](H6[41])}
            H6[38] = {H6[36](table.unpack(H6[40]))}
            H6[36] = _U.fn25
            H6[35] = {H6[37],table.unpack(H6[38])}
            H6[38] = _U.fn29
            H6[44] = 232848+-852063
            H6[33] = {H6[34],H6[35]}
            H6[42] = 1052474625-H6[44]
            H6[41] = H6[42]%10321963
            H6[40] = H6[41]+-288425
            H6[39] = {H6[38](H6[40])}
            H6[37] = H6[36](table.unpack(H6[39]))
            H6[36] = _U.fn25
            H6[39] = _U.fn29
            H6[44] = 3867996533%15282144
            H6[42] = -1006481+H6[44]
            H6[43] = -86210+729161
            H6[41] = H6[42]-H6[43]
            H6[40] = {H6[39](H6[41])}
            H6[38] = {H6[36](table.unpack(H6[40]))}
            H6[35] = {H6[37],table.unpack(H6[38])}
            H6[37] = _U.fn25
            H6[39] = _U.fn29
            H6[45] = -527053+817507
            H6[44] = H6[45]+2204294436
            H6[43] = H6[44]%14313526
            H6[41] = 266570-H6[43]
            H6[40] = {H6[39](H6[41])}
            H6[38] = H6[37](table.unpack(H6[40]))
            H6[37] = _U.fn25
            H6[40] = _U.fn29
            H6[42] = 813328-848659
            H6[41] = {H6[40](H6[42])}
            H6[39] = {H6[37](table.unpack(H6[41]))}
            H6[36] = {H6[38],table.unpack(H6[39])}
            H6[37] = _U.fn25
            H6[34] = {H6[35],H6[36]}
            H6[39] = _U.fn29
            H6[41] = -124111+88795
            H6[40] = {H6[39](H6[41])}
            H6[38] = H6[37](table.unpack(H6[40]))
            H6[37] = _U.fn25
            H6[40] = _U.fn29
            H6[42] = 220547-255878
            H6[41] = {H6[40](H6[42])}
            H6[39] = {H6[37](table.unpack(H6[41]))}
            H6[36] = {H6[38],table.unpack(H6[39])}
            H6[38] = _U.fn25
            H6[40] = _U.fn29
            H6[42] = -758341+723462
            H6[41] = {H6[40](H6[42])}
            H6[39] = H6[38](table.unpack(H6[41]))
            H6[38] = _U.fn25
            H6[41] = _U.fn29
            H6[43] = -244668- -209337
            H6[42] = {H6[41](H6[43])}
            H6[40] = {H6[38](table.unpack(H6[42]))}
            H6[37] = {H6[39],table.unpack(H6[40])}
            H6[35] = {H6[36],H6[37]}
            H6[18] = {H6[22],H6[23],H6[24],H6[25],H6[26],H6[27],H6[28],H6[29],H6[30],H6[31],H6[32],H6[33],H6[34],H6[35]}
            _U.u_H622 = H6[18]
            H6[18] = {}
            _U.u_H623 = H6[18]
            H6[18] = {}
            _U.u_H624 = H6[18]
            H6[27] = _F.fn_33
            _U.u_H626 = nil
            H6[28] = _F.fn_34
            _U.u_H618 = nil
            _U.u_H625 = H6[27]
            H6[29] = _F.fn_35
            _U.u_H627 = H6[28]
            H6[31] = _F.fn_36
            _U.u_H628 = H6[29]
            H6[32] = _F.fn_37
            H6[30] = _F.fn_38
            _U.u_H629 = H6[30]
            _U.u_H630 = H6[31]
            _U.u_H631 = H6[32]
            H6[33] = _F.fn_39
            _U.u_H632 = H6[33]
            H6[34] = _U.fn25
            H6[36] = _U.fn29
            H6[39] = 574542+-1512644
            H6[38] = H6[39]+902836
            H6[37] = {H6[36](H6[38])}
            H6[35] = H6[34](table.unpack(H6[37]))
            H6[34] = {}
            H6[36] = _U.fn25
            H6[38] = _U.fn29
            H6[40] = 465045+-500193
            H6[39] = {H6[38](H6[40])}
            H6[37] = H6[36](table.unpack(H6[39]))
            H6[36] = 616175+-616175
            H6[33] = {[H6[35]]=H6[34],[H6[37]]=H6[36]}
            H6[36] = _F.fn_40
            H6[35] = _F.fn_41
            _U.u_H634 = H6[33]
            H6[37] = _F.fn_42
            _U.u_H633 = H6[35]
            H6[38] = _F.fn_43
            _U.u_H635 = H6[36]
            _U.u_H636 = H6[37]
            _U.u_H637 = H6[38]
            H6[39] = _F.fn_44
            _U.u_H638 = H6[39]
            H6[40] = _F.fn_45
            H6[41] = _F.fn_46
            _U.u_H639 = H6[40]
            _U.u_H640 = H6[41]
            H6[43] = _F.fn_47
            H6[42] = _F.fn_48
            _U.u_H641 = H6[42]
            H6[44] = _F.fn_49
            _U.u_H642 = H6[43]
            _U.u_H643 = H6[44]
            H6[45] = _F.fn_50
            _U.u_H644 = H6[45]
            H6[46] = _F.fn_51
            _U.u_H645 = H6[46]
            H6[46] = _U.WindUI
            H6[49] = _U.fn25
            H6[51] = _U.fn29
            H6[61] = 1443196-966455
            H6[62] = -90938+-1608124
            H6[60] = H6[61]+H6[62]
            H6[58] = 492625+H6[60]
            H6[57] = H6[58]+-802136
            H6[55] = 971145+H6[57]
            H6[53] = -595576-H6[55]
            H6[52] = {H6[51](H6[53])}
            H6[50] = H6[49](table.unpack(H6[52]))
            H6[49] = _U.fn25
            H6[52] = _U.fn29
            H6[54] = -259936- -224852
            H6[53] = {H6[52](H6[54])}
            H6[51] = H6[49](table.unpack(H6[53]))
            H6[49] = _U.fn25
            H6[53] = _U.fn29
            H6[55] = -854297- -819271
            H6[54] = {H6[53](H6[55])}
            H6[52] = H6[49](table.unpack(H6[54]))
            H6[49] = _U.fn25
            H6[54] = _U.fn29
            H6[56] = 374210-408958
            H6[55] = {H6[54](H6[56])}
            H6[53] = H6[49](table.unpack(H6[55]))
            H6[49] = _U.fn25
            H6[55] = _U.fn29
            H6[58] = 35878922%5840108
            H6[57] = H6[58]-873141
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[49](table.unpack(H6[56]))
            H6[49] = _U.fn25
            H6[56] = _U.fn29
            H6[61] = 1319208923-961579
            H6[60] = H6[61]%6828249
            H6[58] = -430576+H6[60]
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[49](table.unpack(H6[57]))
            H6[49] = _U.fn25
            H6[57] = _U.fn29
            H6[61] = -610740- -110186
            H6[59] = -535695-H6[61]
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[49](table.unpack(H6[58]))
            H6[49] = _U.fn25
            H6[58] = _U.fn29
            H6[61] = -1112791- -30981
            H6[60] = H6[61]- -1047000
            H6[59] = {H6[58](H6[60])}
            H6[57] = H6[49](table.unpack(H6[59]))
            H6[49] = _U.fn25
            H6[59] = _U.fn29
            H6[62] = -780687+933923
            H6[66] = 360717+-462527
            H6[64] = 342700+H6[66]
            H6[63] = H6[64]-429362
            H6[61] = H6[62]+H6[63]
            H6[60] = {H6[59](H6[61])}
            H6[58] = H6[49](table.unpack(H6[60]))
            H6[60] = _U.fn25
            H6[62] = _U.fn29
            H6[65] = -1093965- -357957
            H6[64] = H6[65]- -701215
            H6[63] = {H6[62](H6[64])}
            H6[61] = H6[60](table.unpack(H6[63]))
            H6[49] = UDim2[H6[61]]
            H6[62] = 264342+1467399862
            H6[61] = H6[62]%54911324
            H6[68] = -28206+-636727
            H6[67] = H6[68]+7371394287
            H6[66] = H6[67]%44226273
            H6[64] = 1563022258%H6[66]
            H6[62] = 1250207285%H6[64]
            H6[60] = H6[61]%H6[62]
            H6[61] = 805384+-804904
            H6[59] = H6[49](H6[60],H6[61])
            H6[49] = _U.fn25
            H6[61] = _U.fn29
            H6[63] = 320717-355804
            H6[62] = {H6[61](H6[63])}
            H6[60] = H6[49](table.unpack(H6[62]))
            H6[49] = _U.fn25
            H6[62] = _U.fn29
            H6[64] = 708323-743659
            H6[63] = {H6[62](H6[64])}
            H6[61] = H6[49](table.unpack(H6[63]))
            H6[49] = _U.fn25
            H6[63] = _U.fn29
            H6[67] = -640966- -1038150
            H6[65] = -432413+H6[67]
            H6[64] = {H6[63](H6[65])}
            H6[62] = H6[49](table.unpack(H6[64]))
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 1215276271%8155808
            H6[67] = -96224+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[65] = 792753+-1345888
            H6[63] = H6[65]+553335
            H6[65] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 562663+-597604
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[65](table.unpack(H6[68]))
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -270718- -235519
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[75] = -949314+53068
            H6[73] = 861113+H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[78] = 643494- -168300
            H6[77] = H6[78]-846982
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[71] = Enum[H6[74]]
            H6[72] = _U.fn25
            H6[74] = _U.fn29
            H6[78] = 44892334%357428
            H6[76] = 178715-H6[78]
            H6[75] = {H6[74](H6[76])}
            H6[73] = H6[72](table.unpack(H6[75]))
            H6[69] = H6[71][H6[73]]
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = -178426+143669
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = -506412- -471322
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[71] = {[H6[74]]=false}
            H6[48] = {[H6[50]]=H6[51],[H6[52]]=H6[53],[H6[54]]=H6[55],[H6[56]]=H6[57],[H6[58]]=H6[59],[H6[60]]=H6[61],[H6[62]]=true,[H6[64]]=H6[63],[H6[66]]=false,[H6[68]]=false,[H6[70]]=H6[69],[H6[72]]=H6[71]}
            H6[47] = H6[46].CreateWindow
            H6[47] = H6[47](H6[46],H6[48])
            H6[49] = _F.fn_52
            _U.u_H646 = H6[47]
            H6[47] = _U.u_H646
            H6[48] = H6[47].OnDestroy
            H6[48] = H6[48](H6[47],H6[49])
            H6[47] = _U.u_H646
            H6[50] = _U.fn25
            H6[52] = _U.fn29
            H6[54] = -719103- -684214
            H6[53] = {H6[52](H6[54])}
            H6[51] = H6[50](table.unpack(H6[53]))
            H6[50] = _U.fn25
            H6[53] = _U.fn29
            H6[55] = -108795+73848
            H6[54] = {H6[53](H6[55])}
            H6[52] = H6[50](table.unpack(H6[54]))
            H6[50] = _U.fn25
            H6[54] = _U.fn29
            H6[56] = -21557-13497
            H6[55] = {H6[54](H6[56])}
            H6[53] = H6[50](table.unpack(H6[55]))
            H6[55] = _U.fn25
            H6[57] = _U.fn29
            H6[60] = -22663-353516
            H6[59] = H6[60]- -340988
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[55](table.unpack(H6[58]))
            H6[50] = Color3[H6[56]]
            H6[55] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = 801675-836630
            H6[58] = {H6[57](H6[59])}
            H6[56] = {H6[55](table.unpack(H6[58]))}
            H6[54] = H6[50](table.unpack(H6[56]))
            H6[48] = H6[47].Tag
            H6[49] = {[H6[51]]=H6[52],[H6[53]]=H6[54]}
            H6[48] = H6[48](H6[47],H6[49])
            H6[47] = _U.WindUI
            H6[49] = _U.u_H646
            H6[51] = _U.fn25
            H6[53] = _U.fn29
            H6[55] = 191036+-225925
            H6[54] = {H6[53](H6[55])}
            H6[52] = H6[51](table.unpack(H6[54]))
            H6[51] = _U.fn25
            H6[54] = _U.fn29
            H6[56] = 319550+-354331
            H6[55] = {H6[54](H6[56])}
            H6[53] = H6[51](table.unpack(H6[55]))
            H6[51] = _U.fn25
            H6[55] = _U.fn29
            H6[58] = 1429405-1001471
            H6[57] = H6[58]-462960
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[51](table.unpack(H6[56]))
            H6[51] = _U.fn25
            H6[56] = _U.fn29
            H6[58] = -586398+551650
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[51](table.unpack(H6[57]))
            H6[51] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = -1048962- -1013745
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[51](table.unpack(H6[58]))
            H6[48] = H6[47].CreateFolder
            H6[50] = {[H6[52]]=H6[53],[H6[54]]=H6[55],[H6[56]]=true}
            H6[48] = H6[48](H6[47],H6[49],H6[50])
            H6[47] = _U.WindUI
            H6[50] = _U.u_H646
            H6[52] = _U.fn25
            H6[54] = _U.fn29
            H6[56] = -354927+320038
            H6[55] = {H6[54](H6[56])}
            H6[53] = H6[52](table.unpack(H6[55]))
            H6[52] = _U.fn25
            H6[55] = _U.fn29
            H6[57] = -700343+665455
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[52](table.unpack(H6[56]))
            H6[52] = _U.fn25
            H6[56] = _U.fn29
            H6[61] = -474951-82824
            H6[59] = -1381258-H6[61]
            H6[58] = H6[59]- -788457
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[52](table.unpack(H6[57]))
            H6[52] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = -429783+394651
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[52](table.unpack(H6[58]))
            H6[49] = H6[47].CreateFolder
            H6[51] = {[H6[53]]=H6[54],[H6[55]]=H6[56]}
            H6[49] = H6[49](H6[47],H6[50],H6[51])
            H6[47] = _U.WindUI
            H6[51] = _U.u_H646
            H6[53] = _U.fn25
            H6[55] = _U.fn29
            H6[59] = 561425+-1608244
            H6[57] = 1011930+H6[59]
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[53](table.unpack(H6[56]))
            H6[53] = _U.fn25
            H6[56] = _U.fn29
            H6[59] = -922837+1911806
            H6[62] = -261570- -113659
            H6[61] = H6[62]+3398315907
            H6[63] = 15562548- -655648
            H6[68] = -865351- -64776
            H6[67] = H6[68]+2699513563
            H6[70] = -167460+-243371
            H6[69] = H6[70]+1912632875
            H6[68] = H6[69]%30106579
            H6[66] = H6[67]%H6[68]
            H6[64] = -120174-H6[66]
            H6[62] = H6[63]-H6[64]
            H6[60] = H6[61]%H6[62]
            H6[58] = H6[59]-H6[60]
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[53](table.unpack(H6[57]))
            H6[53] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = -38165- -3139
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[53](table.unpack(H6[58]))
            H6[53] = _U.fn25
            H6[58] = _U.fn29
            H6[67] = 643481-625619
            H6[66] = H6[67]+1246835000
            H6[64] = -710432+H6[66]
            H6[63] = H6[64]%14155730
            H6[61] = 258066+H6[63]
            H6[50] = H6[47].CreateFolder
            H6[60] = H6[61]-731352
            H6[59] = {H6[58](H6[60])}
            H6[57] = H6[53](table.unpack(H6[59]))
            H6[52] = {[H6[54]]=H6[55],[H6[56]]=H6[57]}
            H6[50] = H6[50](H6[47],H6[51],H6[52])
            H6[52] = _U.fn25
            H6[54] = _U.fn29
            H6[56] = 575009-609898
            H6[55] = {H6[54](H6[56])}
            H6[53] = H6[52](table.unpack(H6[55]))
            H6[52] = _U.fn25
            H6[55] = _U.fn29
            H6[57] = -985115- -949902
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[52](table.unpack(H6[56]))
            H6[52] = _U.fn25
            H6[56] = _U.fn29
            H6[58] = -248347+213321
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[52](table.unpack(H6[57]))
            H6[52] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = 962097+-997357
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[52](table.unpack(H6[58]))
            H6[51] = {[H6[53]]=H6[54],[H6[55]]=H6[56]}
            H6[47] = H6[48].Tab
            H6[47] = H6[47](H6[48],H6[51])
            H6[53] = _U.fn25
            H6[55] = _U.fn29
            H6[57] = 782481-817370
            H6[56] = {H6[55](H6[57])}
            H6[54] = H6[53](table.unpack(H6[56]))
            H6[53] = _U.fn25
            H6[56] = _U.fn29
            H6[59] = 84674- -500263
            H6[58] = H6[59]+-620250
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[53](table.unpack(H6[57]))
            H6[53] = _U.fn25
            H6[57] = _U.fn29
            H6[59] = 217179+-252205
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[53](table.unpack(H6[58]))
            H6[53] = _U.fn25
            H6[58] = _U.fn29
            H6[62] = 2676777163%12562247
            H6[65] = -249421+-1041707
            H6[63] = -702263+H6[65]
            H6[61] = H6[62]+H6[63]
            H6[60] = H6[61]- -939534
            H6[59] = {H6[58](H6[60])}
            H6[57] = H6[53](table.unpack(H6[59]))
            H6[51] = H6[48].Tab
            H6[52] = {[H6[54]]=H6[55],[H6[56]]=H6[57]}
            H6[51] = H6[51](H6[48],H6[52])
            H6[54] = _U.fn25
            H6[56] = _U.fn29
            H6[59] = 395075915%8044468
            H6[60] = 731861490%15551694
            H6[58] = H6[59]-H6[60]
            H6[57] = {H6[56](H6[58])}
            H6[55] = H6[54](table.unpack(H6[57]))
            H6[54] = _U.fn25
            H6[57] = _U.fn29
            H6[63] = 903081+-1271678
            H6[62] = H6[63]- -863140
            H6[60] = 111580+H6[62]
            H6[59] = H6[60]-641101
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[54](table.unpack(H6[58]))
            H6[54] = _U.fn25
            H6[58] = _U.fn29
            H6[60] = -1069306- -1034280
            H6[59] = {H6[58](H6[60])}
            H6[57] = H6[54](table.unpack(H6[59]))
            H6[54] = _U.fn25
            H6[59] = _U.fn29
            H6[62] = 1503205-605537
            H6[61] = H6[62]+-932464
            H6[60] = {H6[59](H6[61])}
            H6[58] = H6[54](table.unpack(H6[60]))
            H6[53] = {[H6[55]]=H6[56],[H6[57]]=H6[58]}
            H6[52] = H6[48].Tab
            H6[52] = H6[52](H6[48],H6[53])
            H6[55] = _U.fn25
            H6[57] = _U.fn29
            H6[62] = -481462-679904
            H6[61] = H6[62]- -694515
            H6[59] = 431962+H6[61]
            H6[58] = {H6[57](H6[59])}
            H6[56] = H6[55](table.unpack(H6[58]))
            H6[55] = _U.fn25
            H6[58] = _U.fn29
            H6[60] = 124113-159050
            H6[59] = {H6[58](H6[60])}
            H6[57] = H6[55](table.unpack(H6[59]))
            H6[55] = _U.fn25
            H6[59] = _U.fn29
            H6[64] = 745916-534029
            H6[62] = 80551-H6[64]
            H6[61] = H6[62]+96310
            H6[60] = {H6[59](H6[61])}
            H6[58] = H6[55](table.unpack(H6[60]))
            H6[55] = _U.fn25
            H6[60] = _U.fn29
            H6[62] = -798636- -763567
            H6[53] = H6[49].Tab
            H6[61] = {H6[60](H6[62])}
            H6[59] = H6[55](table.unpack(H6[61]))
            H6[54] = {[H6[56]]=H6[57],[H6[58]]=H6[59]}
            H6[53] = H6[53](H6[49],H6[54])
            H6[56] = _U.fn25
            H6[58] = _U.fn29
            H6[62] = 1054478158%9854511
            H6[61] = H6[62]- -128209
            H6[60] = H6[61]-208579
            H6[59] = {H6[58](H6[60])}
            H6[57] = H6[56](table.unpack(H6[59]))
            H6[56] = _U.fn25
            H6[59] = _U.fn29
            H6[61] = -413824- -378646
            H6[60] = {H6[59](H6[61])}
            H6[58] = H6[56](table.unpack(H6[60]))
            H6[56] = _U.fn25
            H6[60] = _U.fn29
            H6[64] = -408685+-534096
            H6[62] = -977807-H6[64]
            H6[61] = {H6[60](H6[62])}
            H6[59] = H6[56](table.unpack(H6[61]))
            H6[56] = _U.fn25
            H6[61] = _U.fn29
            H6[64] = -778697- -173970
            H6[63] = H6[64]- -569595
            H6[54] = H6[49].Tab
            H6[62] = {H6[61](H6[63])}
            H6[60] = H6[56](table.unpack(H6[62]))
            H6[55] = {[H6[57]]=H6[58],[H6[59]]=H6[60]}
            H6[54] = H6[54](H6[49],H6[55])
            H6[57] = _U.fn25
            H6[59] = _U.fn29
            H6[61] = -305003+270114
            H6[60] = {H6[59](H6[61])}
            H6[58] = H6[57](table.unpack(H6[60]))
            H6[57] = _U.fn25
            H6[60] = _U.fn29
            H6[67] = 459319384%4090003
            H6[65] = -289851+H6[67]
            H6[70] = 151649077%23592023
            H6[68] = 2050687946%H6[70]
            H6[66] = 988115-H6[68]
            H6[64] = H6[65]+H6[66]
            H6[62] = 893070-H6[64]
            H6[61] = {H6[60](H6[62])}
            H6[59] = H6[57](table.unpack(H6[61]))
            H6[57] = _U.fn25
            H6[61] = _U.fn29
            H6[64] = -973276+-84350
            H6[63] = H6[64]- -1022600
            H6[62] = {H6[61](H6[63])}
            H6[60] = H6[57](table.unpack(H6[62]))
            H6[57] = _U.fn25
            H6[62] = _U.fn29
            H6[55] = H6[49].Tab
            H6[64] = 390966+-426062
            H6[63] = {H6[62](H6[64])}
            H6[61] = H6[57](table.unpack(H6[63]))
            H6[56] = {[H6[58]]=H6[59],[H6[60]]=H6[61]}
            H6[55] = H6[55](H6[49],H6[56])
            H6[58] = _U.fn25
            H6[60] = _U.fn29
            H6[63] = -1224010- -341897
            H6[69] = 114414+-806032
            H6[70] = 1143246272%6112956
            H6[68] = H6[69]+H6[70]
            H6[66] = 35252476-H6[68]
            H6[67] = 2701236-172634
            H6[65] = H6[66]%H6[67]
            H6[64] = H6[65]+427058
            H6[62] = H6[63]+H6[64]
            H6[61] = {H6[60](H6[62])}
            H6[59] = H6[58](table.unpack(H6[61]))
            H6[58] = _U.fn25
            H6[61] = _U.fn29
            H6[63] = -898446+863548
            H6[62] = {H6[61](H6[63])}
            H6[60] = H6[58](table.unpack(H6[62]))
            H6[58] = _U.fn25
            H6[62] = _U.fn29
            H6[64] = -963861+928835
            H6[63] = {H6[62](H6[64])}
            H6[61] = H6[58](table.unpack(H6[63]))
            H6[58] = _U.fn25
            H6[63] = _U.fn29
            H6[68] = 1778297236%14112907
            H6[67] = H6[68]- -342160
            H6[65] = 378210-H6[67]
            H6[64] = {H6[63](H6[65])}
            H6[62] = H6[58](table.unpack(H6[64]))
            H6[57] = {[H6[59]]=H6[60],[H6[61]]=H6[62]}
            H6[56] = H6[49].Tab
            H6[56] = H6[56](H6[49],H6[57])
            H6[59] = _U.fn25
            H6[61] = _U.fn29
            H6[65] = 142606- -202167
            H6[63] = -379662+H6[65]
            H6[62] = {H6[61](H6[63])}
            H6[60] = H6[59](table.unpack(H6[62]))
            H6[59] = _U.fn25
            H6[62] = _U.fn29
            H6[65] = 616199+-1688615
            H6[64] = H6[65]- -1037565
            H6[63] = {H6[62](H6[64])}
            H6[61] = H6[59](table.unpack(H6[63]))
            H6[59] = _U.fn25
            H6[63] = _U.fn29
            H6[66] = -805028- -959100
            H6[65] = H6[66]-189098
            H6[64] = {H6[63](H6[65])}
            H6[62] = H6[59](table.unpack(H6[64]))
            H6[59] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 213026+-248224
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[59](table.unpack(H6[65]))
            H6[57] = H6[49].Tab
            H6[58] = {[H6[60]]=H6[61],[H6[62]]=H6[63]}
            H6[57] = H6[57](H6[49],H6[58])
            H6[60] = _U.fn25
            H6[62] = _U.fn29
            H6[64] = 886470-921359
            H6[63] = {H6[62](H6[64])}
            H6[61] = H6[60](table.unpack(H6[63]))
            H6[60] = _U.fn25
            H6[63] = _U.fn29
            H6[68] = 468835+-859020
            H6[66] = -395238-H6[68]
            H6[65] = H6[66]+-29858
            H6[64] = {H6[63](H6[65])}
            H6[62] = H6[60](table.unpack(H6[64]))
            H6[60] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = -653815+618789
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[60](table.unpack(H6[65]))
            H6[60] = _U.fn25
            H6[65] = _U.fn29
            H6[70] = 933933-164750
            H6[68] = 914366-H6[70]
            H6[67] = H6[68]-179963
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[60](table.unpack(H6[66]))
            H6[59] = {[H6[61]]=H6[62],[H6[63]]=H6[64]}
            H6[58] = H6[50].Tab
            H6[58] = H6[58](H6[50],H6[59])
            H6[61] = _U.fn25
            H6[63] = _U.fn29
            H6[65] = 942025+-976914
            H6[64] = {H6[63](H6[65])}
            H6[62] = H6[61](table.unpack(H6[64]))
            H6[61] = _U.fn25
            H6[64] = _U.fn29
            H6[67] = 451375+141720
            H6[68] = -854493- -226088
            H6[66] = H6[67]+H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[61](table.unpack(H6[65]))
            H6[61] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 289042+-324068
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[61](table.unpack(H6[66]))
            H6[61] = _U.fn25
            H6[66] = _U.fn29
            H6[59] = H6[50].Tab
            H6[68] = -667556- -632720
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[61](table.unpack(H6[67]))
            H6[60] = {[H6[62]]=H6[63],[H6[64]]=H6[65]}
            H6[59] = H6[59](H6[50],H6[60])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[72] = -697531+68225
            H6[71] = H6[72]+810829
            H6[70] = H6[71]+-132795
            H6[69] = H6[70]+201961132
            H6[68] = H6[69]%5178432
            H6[66] = 16123-H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -828234- -498404
            H6[67] = -364914-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = -280288+93070
            H6[68] = H6[69]+151941
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -975626+940773
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -723906+688856
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -1203317- -178400
            H6[71] = H6[72]+990169
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[47].Paragraph
            H6[60] = H6[60](H6[47],H6[61])
            H6[60] = H6[47].Divider
            H6[60] = H6[60](H6[47])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = -185380+150491
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 498598-724164
            H6[68] = H6[69]-260313
            H6[67] = H6[68]+450652
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = -1509826- -1025519
            H6[68] = H6[69]- -449416
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 660462+-695667
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -417030+382017
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[75] = 83800211%7566560
            H6[73] = 532830-H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -927348- -892010
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _F.fn_53
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[47].Toggle
            H6[60] = H6[60](H6[47],H6[61])
            H6[60] = H6[47].Divider
            H6[60] = H6[60](H6[47])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[70] = -760631- -686457
            H6[68] = -1106551-H6[70]
            H6[66] = 997488+H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 370444-880732
            H6[67] = -545361-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -291533- -256256
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 426614-461779
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = 811882-790086
            H6[70] = H6[71]+-56846
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -269378- -234310
            H6[60] = H6[47].Paragraph
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 590270+-625159
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = 355851+-239403
            H6[67] = H6[68]-151553
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = -811773- -371288
            H6[68] = -475376-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = -605898- -562544
            H6[70] = H6[71]-1032455
            H6[75] = -869142+437625
            H6[74] = H6[75]+-531514
            H6[72] = -4086-H6[74]
            H6[71] = H6[72]+-1999765
            H6[69] = H6[70]-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = 138461698%1437374
            H6[70] = H6[71]+-508807
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 929467-964661
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = -195682+-7395
            H6[72] = 167739+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _F.fn_54
            H6[60] = H6[47].Toggle
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = -220129- -185240
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 76581+-111766
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = -708645+1317254
            H6[68] = H6[69]+-643777
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[80] = 270863340954%1198573592
            H6[78] = 890384+H6[80]
            H6[76] = 39095890188%H6[78]
            H6[77] = 5989656-694523
            H6[75] = H6[76]%H6[77]
            H6[73] = -845593-H6[75]
            H6[71] = -1780260-H6[73]
            H6[70] = H6[71]- -774144
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -675253- -640474
            H6[70] = {H6[69](H6[71])}
            H6[68] = {H6[66](table.unpack(H6[70]))}
            H6[66] = _U.fn25
            H6[62] = {H6[67],table.unpack(H6[68])}
            H6[68] = _U.fn29
            H6[70] = -629760+594747
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 813261786%3870542
            H6[71] = H6[72]-483110
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -110505+75614
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -528883- -494041
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[66](table.unpack(H6[72]))
            H6[66] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = -450916- -415578
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[66](table.unpack(H6[73]))
            H6[66] = _F.fn_55
            H6[60] = H6[47].Dropdown
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[70],[H6[71]]=H6[66]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[68] = 2538425019%11859311
            H6[66] = -567354+H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = -1208768- -166697
            H6[67] = H6[68]- -1006913
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 49907-84750
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.u_H621
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 784596+-797894
            H6[71] = -21847+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[62] = H6[66][H6[68]]
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = 884211+-1561324
            H6[70] = 642222+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -393438- -358694
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[75] = -251501-1040709
            H6[74] = H6[75]- -294468
            H6[72] = 962404+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _F.fn_56
            H6[60] = H6[47].Colorpicker
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[66]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[60] = H6[47].Divider
            H6[60] = H6[60](H6[47])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[68] = 969096+-1102171
            H6[66] = 98186+H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -558044+522719
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 433455-468732
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -17913-17280
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[73] = 316663961- -877343
            H6[72] = H6[73]%13216166
            H6[70] = -388370+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 860857+-1224292
            H6[71] = H6[72]- -328263
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[47].Paragraph
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = -400006- -365117
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -649935- -614766
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 664357+-699248
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 171638+-206514
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 808505+-843518
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 558642-593883
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[73] = 968593+-929155
            H6[72] = H6[73]-74776
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[60] = H6[47].Toggle
            H6[68] = _F.fn_57
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[71] = 1551430332%7213081
            H6[74] = 60986- -898061
            H6[72] = -58054-H6[74]
            H6[70] = H6[71]+H6[72]
            H6[68] = -459889+H6[70]
            H6[66] = -893962-H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 959039+-993831
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -843634+808791
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.u_H621
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 1762270281%8722381
            H6[71] = H6[72]-384216
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[62] = H6[66][H6[68]]
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[73] = -176495+1037601070
            H6[74] = 1128793333%11026419
            H6[72] = H6[73]%H6[74]
            H6[70] = -514931+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[74] = 4149092- -475914
            H6[72] = 1101777085%H6[74]
            H6[71] = H6[72]+-1060661
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[76] = 742037+7472198
            H6[74] = 16969175%H6[76]
            H6[72] = 505367-H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _F.fn_58
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[66]}
            H6[60] = H6[47].Colorpicker
            H6[60] = H6[60](H6[47],H6[61])
            H6[60] = H6[47].Divider
            H6[60] = H6[60](H6[47])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 556024+-590913
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[71] = -524891+183223278
            H6[78] = 805829+-1172610
            H6[83] = 901462142%10361557
            H6[81] = 14542-H6[83]
            H6[82] = -672390+104216
            H6[80] = H6[81]+H6[82]
            H6[79] = H6[80]+13061434
            H6[77] = H6[78]+H6[79]
            H6[78] = 527311+-1137548
            H6[76] = H6[77]-H6[78]
            H6[74] = 625328510%H6[76]
            H6[75] = 1005940-218453
            H6[73] = H6[74]+H6[75]
            H6[72] = H6[73]- -509119
            H6[70] = H6[71]%H6[72]
            H6[68] = 658089-H6[70]
            H6[67] = H6[68]+25256
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 348334+-935509
            H6[68] = 551898+H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 867030-901827
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 757192+-792242
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -1149823- -550058
            H6[71] = H6[72]+564786
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[47].Paragraph
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 583377+-618266
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[71] = -268506+-935970
            H6[69] = 501872+H6[71]
            H6[67] = 667829+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 665257610%12775879
            H6[68] = 877011-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -904375- -869436
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = 65499-587285
            H6[70] = 486773+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -905318+870171
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = 442444+182037
            H6[72] = 589143-H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _F.fn_59
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[47].Toggle
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[67] = 410874867%8547587
            H6[66] = H6[67]+-625580
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 801113-836030
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -872239- -837396
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.u_H621
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -258902- -223862
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[62] = H6[66][H6[68]]
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = 807119+574915
            H6[71] = H6[72]-513753
            H6[70] = H6[71]+-903172
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -159406+124342
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 617410-652748
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _F.fn_60
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[66]}
            H6[60] = H6[47].Colorpicker
            H6[60] = H6[60](H6[47],H6[61])
            H6[60] = H6[47].Divider
            H6[60] = H6[60](H6[47])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 798036-832925
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -955228- -919918
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 163207+504341
            H6[68] = 632271-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = 689696+-1655566
            H6[70] = H6[71]- -93648
            H6[69] = H6[70]+837171
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[76] = -97822-496260
            H6[74] = 752559+H6[76]
            H6[73] = H6[74]-912845
            H6[71] = 338164+H6[73]
            H6[70] = H6[71]- -381154
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -149961- -115125
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[60] = H6[47].Paragraph
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[73] = -153154+772144344
            H6[72] = H6[73]%10281494
            H6[70] = 1767706184-H6[72]
            H6[69] = H6[70]%13590939
            H6[67] = 691319-H6[69]
            H6[68] = -1754631- -1033397
            H6[66] = H6[67]+H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 226215-260997
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -899651- -864760
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[74] = -9459+-1479389
            H6[72] = 531273+H6[74]
            H6[70] = 743868+H6[72]
            H6[71] = 689696-868092
            H6[69] = H6[70]-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -977552- -942539
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[74] = 1349268-898440
            H6[77] = 6813875-997472
            H6[75] = 221509034%H6[77]
            H6[73] = H6[74]-H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 714450-749788
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _F.fn_61
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[47].Toggle
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = -329884- -294995
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[73] = -709882- -129080
            H6[71] = 4445445-H6[73]
            H6[69] = 227049794%H6[71]
            H6[67] = -903905+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = 394143601%3751161
            H6[68] = H6[69]+-306864
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 948050+-982993
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -435812- -400598
            H6[70] = {H6[69](H6[71])}
            H6[68] = {H6[66](table.unpack(H6[70]))}
            H6[62] = {H6[67],table.unpack(H6[68])}
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 890100-925113
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[74] = 668855-716835
            H6[72] = 158604-H6[74]
            H6[73] = 258856+-500383
            H6[71] = H6[72]+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -547166+512275
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _U.fn25
            H6[71] = _U.fn29
            H6[74] = -1356888- -624779
            H6[73] = H6[74]+696851
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[66](table.unpack(H6[72]))
            H6[66] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = -195493+160155
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[66](table.unpack(H6[73]))
            H6[66] = _F.fn_62
            H6[60] = H6[47].Dropdown
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[70],[H6[71]]=H6[66]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[67] = -1339094- -655349
            H6[66] = H6[67]- -648856
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -924140+889192
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 756065142%3652317
            H6[68] = 680-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.u_H621
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -479364+-121719
            H6[71] = H6[72]- -566214
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[62] = H6[66][H6[68]]
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 747423-782314
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 985757+-1020682
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -1070181- -1034843
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _F.fn_63
            H6[60] = H6[47].Colorpicker
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[66]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 814299-849188
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -836665- -801484
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 365983-400874
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[72] = -300139+136135
            H6[71] = H6[72]- -636953
            H6[69] = 438182-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -524539+489526
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 876554-911862
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -930683+895345
            H6[71] = {H6[70](H6[72])}
            H6[60] = H6[47].Toggle
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _F.fn_64
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = -874394+839505
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[70] = -522461+1851785
            H6[68] = -402139+H6[70]
            H6[67] = H6[68]-962514
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -359340- -324497
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.u_H621
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -83092- -48122
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[62] = H6[66][H6[68]]
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -1036334+1001443
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = -352639- -130952
            H6[72] = H6[73]+1246905
            H6[71] = H6[72]+-1060397
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = 391381+-1422591
            H6[72] = 995872+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _F.fn_65
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[66]}
            H6[60] = H6[47].Colorpicker
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[68] = -110315- -294356
            H6[70] = -210252+841582406
            H6[69] = H6[70]%4450354
            H6[67] = H6[68]+H6[69]
            H6[66] = H6[67]-474178
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[70] = 1063447820%11192504
            H6[69] = H6[70]-572291
            H6[67] = 377415+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[71] = -6415-448492
            H6[70] = H6[71]+1018698
            H6[68] = 528900-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -577757+542834
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[78] = -116455- -527570
            H6[77] = H6[78]-247398
            H6[76] = H6[77]+3366358162
            H6[75] = H6[76]%21636463
            H6[73] = 643913533%H6[75]
            H6[72] = H6[73]-1044291
            H6[70] = 601445+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[68] = _U.u_H621
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 730439-765773
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[62] = H6[68][H6[70]]
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 77308+-112646
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _F.fn_66
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[62],[H6[69]]=H6[68]}
            H6[60] = H6[47].Toggle
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[72] = -981200+106244
            H6[70] = -163819-H6[72]
            H6[71] = -331553-1013658
            H6[69] = H6[70]+H6[71]
            H6[67] = -429708-H6[69]
            H6[66] = H6[67]-239255
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[72] = 218789138197- -488785
            H6[75] = 59435+1175905787
            H6[73] = 380976+H6[75]
            H6[71] = H6[72]%H6[73]
            H6[70] = H6[71]%9475717
            H6[71] = 252902+-515825
            H6[69] = H6[70]-H6[71]
            H6[70] = -1050284- -626812
            H6[68] = H6[69]+H6[70]
            H6[67] = H6[68]- -58357
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 506314-541482
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 375315+-410636
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[75] = -2261947- -952736
            H6[73] = 771896+H6[75]
            H6[72] = H6[73]+-397851
            H6[71] = H6[72]+900114
            H6[70] = {H6[69](H6[71])}
            H6[68] = {H6[66](table.unpack(H6[70]))}
            H6[66] = _U.fn25
            H6[62] = {H6[67],table.unpack(H6[68])}
            H6[68] = _U.fn29
            H6[70] = -456825+421812
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 892933-928254
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 1019880+-1054771
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _U.fn25
            H6[71] = _U.fn29
            H6[78] = 790806944- -749775
            H6[77] = H6[78]%12166092
            H6[75] = 427243-H6[77]
            H6[73] = -368582-H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[66](table.unpack(H6[72]))
            H6[66] = _U.fn25
            H6[72] = _U.fn29
            H6[77] = -166881- -167858
            H6[75] = -690324-H6[77]
            H6[74] = H6[75]- -655963
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[66](table.unpack(H6[73]))
            H6[60] = H6[47].Dropdown
            H6[66] = _F.fn_67
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[70],[H6[71]]=H6[66]}
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[69] = 466647+-1414918
            H6[67] = -1630770-H6[69]
            H6[68] = -743757- -96147
            H6[66] = H6[67]-H6[68]
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = -883756- -721893
            H6[67] = H6[68]+126511
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 193803-228646
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[66] = _U.u_H621
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -93338- -58040
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[62] = H6[66][H6[68]]
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 485605+-520496
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 945347-410297
            H6[71] = H6[72]-570056
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[66](table.unpack(H6[70]))
            H6[66] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -443387+408049
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[66](table.unpack(H6[71]))
            H6[66] = _F.fn_68
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[62],[H6[67]]=H6[68],[H6[69]]=H6[66]}
            H6[60] = H6[47].Colorpicker
            H6[60] = H6[60](H6[47],H6[61])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 692528+-727417
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[71] = 456156702%16287432
            H6[70] = H6[71]+-1080828
            H6[69] = H6[70]- -99135
            H6[67] = -908221-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 799604-834881
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -919358+884293
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 539864+-574914
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 672577+-707882
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[60] = H6[51].Paragraph
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[60](H6[51],H6[61])
            H6[60] = H6[51].Divider
            H6[60] = H6[60](H6[51])
            H6[62] = _U.fn25
            H6[64] = _U.fn29
            H6[66] = 393036-427925
            H6[65] = {H6[64](H6[66])}
            H6[63] = H6[62](table.unpack(H6[65]))
            H6[62] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -411454+376183
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[62](table.unpack(H6[66]))
            H6[62] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = -498941- -671082
            H6[68] = H6[69]+-207418
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[62](table.unpack(H6[67]))
            H6[62] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 561339-596283
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[62](table.unpack(H6[68]))
            H6[62] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 990366+-1025416
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[62](table.unpack(H6[69]))
            H6[62] = _U.fn25
            H6[69] = _U.fn29
            H6[75] = 589769+-690550
            H6[74] = H6[75]- -64885
            H6[73] = H6[74]+-463472
            H6[71] = 464532+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[62](table.unpack(H6[70]))
            H6[61] = {[H6[63]]=H6[64],[H6[65]]=H6[66],[H6[67]]=H6[68]}
            H6[60] = H6[51].Paragraph
            H6[60] = H6[60](H6[51],H6[61])
            _U.u_H661 = H6[60]
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 531300+-566189
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = -609973+-61657
            H6[68] = H6[69]- -636812
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = 14171+659068
            H6[69] = H6[70]+-708265
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = -1071701- -531578
            H6[70] = H6[71]- -504847
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 532436+-301150
            H6[71] = H6[72]-266624
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[51].Button
            H6[63] = _F.fn_69
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[51],H6[62])
            H6[60] = H6[51].Divider
            H6[60] = H6[60](H6[51])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[74] = 3721-822428
            H6[72] = -904188+H6[74]
            H6[73] = 758276+-1259577
            H6[71] = H6[72]-H6[73]
            H6[69] = 339368+H6[71]
            H6[67] = 847337+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 371628+-1113737
            H6[68] = -777003-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 564132+-599409
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[74] = 868983-423932
            H6[72] = 342571+H6[74]
            H6[70] = -822385+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 306345-341395
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -917905+882911
            H6[60] = H6[51].Paragraph
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[60](H6[51],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -602125+567236
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = -553596+369772
            H6[68] = -218834-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[73] = 927211-202108
            H6[71] = 244096-H6[73]
            H6[69] = 445981+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -568205- -533211
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[77] = -1396710- -957160
            H6[76] = H6[77]+394648
            H6[74] = 550415+H6[76]
            H6[73] = H6[74]+136706
            H6[71] = 606881-H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_70
            H6[60] = H6[51].Button
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[51],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -35309+420
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -495393+460250
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[73] = 121973+631340
            H6[71] = 401970-H6[73]
            H6[69] = -386369-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 34869+-69863
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 290126+-1514695
            H6[72] = H6[73]- -326512
            H6[60] = H6[51].Button
            H6[71] = H6[72]+862719
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_71
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[51],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -258410+223521
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 650258- -4245
            H6[68] = 619587-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 114345+-149371
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 550537-585531
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 52227+-952352
            H6[73] = -1449303- -584516
            H6[71] = H6[72]-H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[60] = H6[51].Button
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_72
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[51],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -193331-268906
            H6[67] = -497126-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -175931+140739
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 271290-306316
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = -602926- -153688
            H6[70] = 414244+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 898074+-933412
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_73
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[51].Button
            H6[60] = H6[60](H6[51],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 620683+-655572
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 244764-279798
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 752280-787306
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -925776+890782
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 900118+-935456
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_74
            H6[60] = H6[51].Button
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[51],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -855321+820432
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[71] = -643074- -12697
            H6[69] = -873684-H6[71]
            H6[68] = H6[69]+208329
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[76] = 729303401-399031
            H6[74] = 99434+H6[76]
            H6[72] = 180048827115%H6[74]
            H6[71] = H6[72]%2854485
            H6[69] = -305358+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 1029882+-1064885
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 359325-394375
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = -787085+-292515
            H6[73] = H6[74]- -388432
            H6[75] = 1936363453%10998110
            H6[74] = H6[75]+-1352465
            H6[72] = H6[73]-H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[52].Paragraph
            H6[60] = H6[60](H6[52],H6[62])
            H6[60] = H6[52].Divider
            H6[60] = H6[60](H6[52])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 448511-483400
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 843512+-878344
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[75] = 1019592+-834592
            H6[73] = -704280+H6[75]
            H6[71] = -1418220-H6[73]
            H6[69] = 863843+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = -294417+294418
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -14798-20215
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -832529+797648
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[72] = -774684+-267908
            H6[69] = -1042576-H6[72]
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = 396821+-431590
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[71] = -442266+442766
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = -484825- -449982
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[75] = _U.u_H621
            H6[76] = _U.fn25
            H6[78] = _U.fn29
            H6[80] = -715031+680168
            H6[79] = {H6[78](H6[80])}
            H6[77] = H6[76](table.unpack(H6[79]))
            H6[73] = H6[75][H6[77]]
            H6[67] = {[H6[70]]=H6[69],[H6[72]]=H6[71],[H6[74]]=H6[73]}
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -242746+207855
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = -294330+259212
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[69](table.unpack(H6[73]))
            H6[69] = _U.fn25
            H6[73] = _U.fn29
            H6[60] = H6[52].Slider
            H6[75] = 1021959+-1057297
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[69](table.unpack(H6[74]))
            H6[69] = _F.fn_75
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[63],[H6[68]]=H6[67],[H6[70]]=H6[71],[H6[72]]=H6[69]}
            H6[60] = H6[60](H6[52],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 615508+-650397
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 586406+-1018773
            H6[68] = -467262-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = 42386- -787061
            H6[69] = -864544+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[72] = -846541- -672386
            H6[70] = -1665384-H6[72]
            H6[69] = H6[70]-13388
            H6[67] = 767762+H6[69]
            H6[63] = H6[67]+736856
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -721835- -686822
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[75] = 1396690-615718
            H6[73] = 746091-H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = -889367+889417
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[77] = 413452+-712657
            H6[75] = 264436+H6[77]
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[71] = 3826303484%15183742
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = 253581-288424
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[75] = _U.u_H621
            H6[76] = _U.fn25
            H6[78] = _U.fn29
            H6[80] = -959289- -924071
            H6[79] = {H6[78](H6[80])}
            H6[77] = H6[76](table.unpack(H6[79]))
            H6[73] = H6[75][H6[77]]
            H6[67] = {[H6[70]]=H6[69],[H6[72]]=H6[71],[H6[74]]=H6[73]}
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[75] = 1728041543%9599426
            H6[73] = 109972-H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = 833537-868641
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[69](table.unpack(H6[73]))
            H6[69] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = 571127+-606465
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[69](table.unpack(H6[74]))
            H6[69] = _F.fn_76
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[63],[H6[68]]=H6[67],[H6[70]]=H6[71],[H6[72]]=H6[69]}
            H6[60] = H6[52].Slider
            H6[60] = H6[60](H6[52],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[70] = -730798- -404345
            H6[71] = -173882+649177
            H6[69] = H6[70]-H6[71]
            H6[67] = -836637-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 426404+-461360
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = 623536+1292896515
            H6[70] = H6[71]%7882495
            H6[69] = H6[70]+-825762
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 715084+-750368
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -285227+564555
            H6[71] = H6[72]-314341
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[69] = _U.u_H621
            H6[70] = _U.fn25
            H6[72] = _U.fn29
            H6[75] = -238743-463363
            H6[74] = H6[75]- -667244
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[70](table.unpack(H6[73]))
            H6[63] = H6[69][H6[71]]
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[76] = 982717+-1235384
            H6[75] = H6[76]+-15050
            H6[77] = 521439+643345
            H6[79] = 251449+699651720
            H6[78] = H6[79]%3843264
            H6[76] = H6[77]-H6[78]
            H6[74] = H6[75]-H6[76]
            H6[73] = H6[74]+968042
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _F.fn_77
            H6[60] = H6[52].Toggle
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63],[H6[70]]=H6[69]}
            H6[60] = H6[60](H6[52],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = -107409+-438312
            H6[67] = H6[68]+510832
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -217739- -182691
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = 811510+-1705313
            H6[69] = H6[70]+858912
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 867200-902171
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 657532-692545
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[69] = _U.u_H621
            H6[70] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = 104034-138902
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[70](table.unpack(H6[73]))
            H6[63] = H6[69][H6[71]]
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -1017180- -981842
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _F.fn_78
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63],[H6[70]]=H6[69]}
            H6[60] = H6[52].Toggle
            H6[60] = H6[60](H6[52],H6[62])
            H6[60] = H6[52].Divider
            H6[60] = H6[60](H6[52])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[70] = -1878201- -31707
            H6[69] = H6[70]- -1044101
            H6[68] = H6[69]+1506230
            H6[67] = H6[68]+-738726
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 800525+-835310
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 755153+-790179
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -688664- -653644
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 511810-547148
            H6[70] = {H6[69](H6[71])}
            H6[60] = H6[52].Button
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_79
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[52],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[73] = -498069-322466
            H6[72] = H6[73]+699031
            H6[74] = -555665- -1046544
            H6[75] = -301581+68283
            H6[73] = H6[74]+H6[75]
            H6[71] = H6[72]+H6[73]
            H6[69] = 251984+H6[71]
            H6[67] = 353172-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[71] = 240224543%4787274
            H6[70] = H6[71]-343121
            H6[69] = H6[70]+-1571918
            H6[68] = H6[69]- -1018854
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -54632- -19606
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = 236434-538876
            H6[70] = H6[71]- -267533
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 568803-631032
            H6[71] = 26891+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[52].Button
            H6[63] = _F.fn_80
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[52],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -85522+50633
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 137551+-172354
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[74] = 250759+-416560
            H6[72] = 694362342-H6[74]
            H6[71] = H6[72]%6876387
            H6[69] = -48082+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = -805752+590330
            H6[70] = 180635+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 653886-689224
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[52].Button
            H6[63] = _F.copyToClipboard
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[52],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -189892+155003
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 954358+-989295
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -77313+42036
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = -649563- -110391
            H6[70] = 504170+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -1035582- -1000532
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 426288-461357
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[53].Paragraph
            H6[60] = H6[60](H6[53],H6[62])
            H6[60] = H6[53].Divider
            H6[60] = H6[60](H6[53])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[72] = 923760+-755078
            H6[75] = -71916+-292965
            H6[74] = H6[75]+2488185897
            H6[78] = -500776+806756720
            H6[76] = 93518502270%H6[78]
            H6[75] = H6[76]%20212841
            H6[73] = H6[74]%H6[75]
            H6[71] = H6[72]-H6[73]
            H6[69] = -833817-H6[71]
            H6[67] = 534035+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 609750-644747
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[75] = 1371482445%15750314
            H6[73] = -304327+H6[75]
            H6[72] = H6[73]+-1130118
            H6[71] = H6[72]-790489
            H6[69] = -1054698-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[75] = 1092029- -491366
            H6[73] = -758152+H6[75]
            H6[72] = H6[73]-970839
            H6[70] = -180593-H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 543596+-1386251
            H6[71] = H6[72]- -807642
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[69] = _U.u_H621
            H6[70] = _U.fn25
            H6[72] = _U.fn29
            H6[75] = 2497993482%13571936
            H6[74] = H6[75]+-792611
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[70](table.unpack(H6[73]))
            H6[63] = H6[69][H6[71]]
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[80] = 14053145-893642
            H6[78] = 2290098347%H6[80]
            H6[76] = -58819-H6[78]
            H6[74] = -84917+H6[76]
            H6[73] = H6[74]- -453223
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _F.fn_82
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63],[H6[70]]=H6[69]}
            H6[60] = H6[53].Toggle
            H6[60] = H6[60](H6[53],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[72] = 2604566958- -42698
            H6[70] = -104008+H6[72]
            H6[69] = H6[70]%11125977
            H6[67] = 992141-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[73] = 215137918- -659143
            H6[72] = H6[73]%3840065
            H6[70] = 1479040-H6[72]
            H6[68] = 690739-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -649597+614500
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[67] = -383300-477774
            H6[63] = H6[67]- -861075
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 657765+-692778
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -185750+150869
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = 191225-191195
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[76] = -532894+111646
            H6[75] = H6[76]- -386479
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[73] = -788389- -476224
            H6[71] = H6[73]+312285
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = 163690+-198533
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[75] = _U.u_H621
            H6[76] = _U.fn25
            H6[78] = _U.fn29
            H6[80] = 442982-478040
            H6[79] = {H6[78](H6[80])}
            H6[77] = H6[76](table.unpack(H6[79]))
            H6[73] = H6[75][H6[77]]
            H6[67] = {[H6[70]]=H6[69],[H6[72]]=H6[71],[H6[74]]=H6[73]}
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -310699+275808
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _U.fn25
            H6[72] = _U.fn29
            H6[80] = 430836147%9356333
            H6[78] = -1300113-H6[80]
            H6[76] = 910509+H6[78]
            H6[74] = 799203+H6[76]
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[69](table.unpack(H6[73]))
            H6[69] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = 270748+-306086
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[69](table.unpack(H6[74]))
            H6[69] = _F.fn_83
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[63],[H6[68]]=H6[67],[H6[70]]=H6[71],[H6[72]]=H6[69]}
            H6[60] = H6[53].Slider
            H6[60] = H6[60](H6[53],H6[62])
            H6[60] = H6[53].Divider
            H6[60] = H6[60](H6[53])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -230113- -195224
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 248468+-283419
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -336704+301678
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -76126- -41217
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[74] = 223178740%2751476
            H6[76] = -1293337- -396838
            H6[77] = 594640380%10076355
            H6[75] = H6[76]+H6[77]
            H6[73] = H6[74]+H6[75]
            H6[71] = 416542+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[53].Button
            H6[63] = _F.fn_84
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[53],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 729064+-1785811
            H6[67] = 1021858+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = -763424+572831
            H6[68] = -225771-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -769903+734626
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -171569- -136616
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 247146+-282196
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = 652748-838726
            H6[72] = 150846+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[60] = H6[54].Paragraph
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[60](H6[54],H6[62])
            H6[60] = H6[54].Divider
            H6[60] = H6[60](H6[54])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 50566+-37769
            H6[67] = -22092-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[71] = 853407795%3631470
            H6[69] = -766896-H6[71]
            H6[68] = H6[69]- -744464
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = -670054+349107
            H6[69] = -355973-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -733207- -698196
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[75] = -210731+-532774
            H6[74] = H6[75]+496971
            H6[72] = 647456-H6[74]
            H6[71] = H6[72]+-929328
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[54].Button
            H6[63] = _F.fn_85
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[54],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -732923+698034
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[71] = -1394294- -722646
            H6[69] = 5118+H6[71]
            H6[68] = H6[69]+631595
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -445721- -410695
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 656241-691174
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[77] = -400164+1038328
            H6[75] = 553681-H6[77]
            H6[74] = H6[75]+1605365
            H6[73] = H6[74]-849536
            H6[71] = 636008-H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_86
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[54].Button
            H6[60] = H6[60](H6[54],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -1416866- -828614
            H6[67] = -623141-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 700869- -215207
            H6[68] = -951150+H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = 28795+-111334
            H6[69] = H6[70]+47513
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -325908- -290794
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 635661-670999
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_87
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[54].Button
            H6[60] = H6[60](H6[54],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -799838- -764949
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -846592+811293
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = 35802042%3966415
            H6[73] = -212964- -15725
            H6[71] = -336572-H6[73]
            H6[69] = H6[70]+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -753251+718263
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -93895+58557
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[54].Button
            H6[63] = _F.fn_88
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[54],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -385303- -350414
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -752678+717752
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 68840+-103866
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 126711+-161520
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[74] = 327029-698068
            H6[73] = H6[74]+-16855
            H6[71] = -423232-H6[73]
            H6[60] = H6[54].Button
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_89
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[54],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = -495153- -43280
            H6[67] = H6[68]- -416984
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -882287- -847374
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = -456874+-117926
            H6[69] = 539523+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[74] = 61408367000%254829671
            H6[72] = 455009+H6[74]
            H6[73] = 3543897764%17267412
            H6[71] = H6[72]%H6[73]
            H6[70] = H6[71]-959561
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 64004-572882
            H6[71] = 473828+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = 175676-922351
            H6[72] = -781771-H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[60] = H6[55].Paragraph
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[60](H6[55],H6[62])
            H6[60] = H6[55].Divider
            H6[60] = H6[60](H6[55])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -64475- -29586
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[76] = -3374156- -705198
            H6[74] = 515243+H6[76]
            H6[72] = 675759+H6[74]
            H6[70] = 1027899+H6[72]
            H6[69] = H6[70]- -70745
            H6[68] = H6[69]+344429
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[72] = 436412278%8576006
            H6[70] = 434142661%H6[72]
            H6[69] = H6[70]+-295119
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -590547+555742
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -362159- -327146
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 319861+-354879
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[63] = _U.fn25
            H6[71] = _U.fn29
            H6[74] = -99332-9600
            H6[73] = H6[74]- -74041
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[63](table.unpack(H6[72]))
            H6[63] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = -30819+-4541
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[63](table.unpack(H6[73]))
            H6[63] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = -1065294- -1029956
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[63](table.unpack(H6[74]))
            H6[63] = _F.fn_90
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69],[H6[70]]=H6[71],[H6[72]]=H6[63]}
            H6[60] = H6[55].Input
            H6[60] = H6[60](H6[55],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -49454+14565
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -329428- -294140
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -697052+662026
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 764369+-799525
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 563003+-598341
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_91
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[55].Button
            H6[60] = H6[60](H6[55],H6[62])
            H6[60] = H6[55].Divider
            H6[60] = H6[60](H6[55])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = -353522- -310301
            H6[67] = H6[68]- -8332
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 630999+-665785
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 104633+-139801
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -1031632- -996724
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[67] = _U.fn25
            H6[70] = _U.fn29
            H6[73] = 163620+-479386
            H6[72] = H6[73]+280724
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[67](table.unpack(H6[71]))
            H6[67] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 777551-812808
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[67](table.unpack(H6[72]))
            H6[67] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = 265394-300689
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[67](table.unpack(H6[73]))
            H6[67] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = -438680- -403570
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[67](table.unpack(H6[74]))
            H6[67] = _U.fn25
            H6[74] = _U.fn29
            H6[76] = 397663-432550
            H6[75] = {H6[74](H6[76])}
            H6[73] = H6[67](table.unpack(H6[75]))
            H6[67] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = -432810+397599
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[67](table.unpack(H6[76]))
            H6[67] = _U.fn25
            H6[76] = _U.fn29
            H6[78] = -228405+193099
            H6[77] = {H6[76](H6[78])}
            H6[75] = {H6[67](table.unpack(H6[77]))}
            H6[67] = _U.fn25
            H6[63] = {H6[68],H6[69],H6[70],H6[71],H6[72],H6[73],H6[74],table.unpack(H6[75])}
            H6[69] = _U.fn29
            H6[71] = -132282- -97269
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.u_H621
            H6[70] = _U.fn25
            H6[72] = _U.fn29
            H6[77] = 30572808- -225977
            H6[80] = 7899575-335633
            H6[78] = -49323+H6[80]
            H6[76] = H6[77]%H6[78]
            H6[74] = 705285-H6[76]
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[70](table.unpack(H6[73]))
            H6[67] = H6[69][H6[71]]
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -453797+418906
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = -972696+937925
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[69](table.unpack(H6[73]))
            H6[69] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = -409020+373682
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[69](table.unpack(H6[74]))
            H6[69] = _F.fn_92
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[63],[H6[68]]=H6[67],[H6[70]]=H6[71],[H6[72]]=H6[69]}
            H6[60] = H6[55].Dropdown
            H6[60] = H6[60](H6[55],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 296055-840020
            H6[67] = -578854-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -289675+254574
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[72] = 376210187084%2113582439
            H6[71] = H6[72]%14720810
            H6[70] = H6[71]+-1982921
            H6[72] = 5418094802%90575250
            H6[71] = H6[72]%3854041
            H6[69] = H6[70]+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[68] = -1031091.5- -16761
            H6[63] = 1014331+H6[68]
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -914435+879422
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -635919+601038
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = 873934+-873933
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[79] = 899458227%13418110
            H6[78] = H6[79]-788481
            H6[77] = H6[78]+-436922
            H6[75] = -815315-H6[77]
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[71] = 470356251%11198958
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = -922636+887793
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[75] = _U.u_H621
            H6[76] = _U.fn25
            H6[78] = _U.fn29
            H6[80] = -464467+429508
            H6[79] = {H6[78](H6[80])}
            H6[77] = H6[76](table.unpack(H6[79]))
            H6[73] = H6[75][H6[77]]
            H6[67] = {[H6[70]]=H6[69],[H6[72]]=H6[71],[H6[74]]=H6[73]}
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[74] = -399972-570783
            H6[73] = H6[74]+935864
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = 285120+-320094
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[69](table.unpack(H6[73]))
            H6[69] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = 609976+-645314
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[69](table.unpack(H6[74]))
            H6[69] = _F.fn_93
            H6[60] = H6[55].Slider
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[63],[H6[68]]=H6[67],[H6[70]]=H6[71],[H6[72]]=H6[69]}
            H6[60] = H6[60](H6[55],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[72] = 821942+518444601
            H6[71] = H6[72]%13298531
            H6[69] = 329729+H6[71]
            H6[67] = -988452+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = -421010+-388166
            H6[68] = 774137+H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 788209+-823100
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = -552812+834279
            H6[70] = -316633+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -201466+166453
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[69] = _U.u_H621
            H6[70] = _U.fn25
            H6[72] = _U.fn29
            H6[75] = 1986533-1032660
            H6[74] = H6[75]-988785
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[70](table.unpack(H6[73]))
            H6[63] = H6[69][H6[71]]
            H6[69] = _U.fn25
            H6[71] = _U.fn29
            H6[75] = 25063624%12398202
            H6[73] = -302558+H6[75]
            H6[72] = {H6[71](H6[73])}
            H6[60] = H6[55].Toggle
            H6[70] = H6[69](table.unpack(H6[72]))
            H6[69] = _F.fn_94
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63],[H6[70]]=H6[69]}
            H6[60] = H6[60](H6[55],H6[62])
            H6[60] = H6[55].Divider
            H6[60] = H6[60](H6[55])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 1429566-428960
            H6[67] = 965717-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 1723916-909250
            H6[68] = -849993+H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[72] = -662498+700010
            H6[71] = H6[72]-339633
            H6[70] = H6[71]+32685
            H6[71] = -678132- -912542
            H6[69] = H6[70]+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = 809227+-1556247
            H6[70] = H6[71]+712196
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = 655714+-1134223
            H6[71] = H6[72]+443171
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_95
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[55].Button
            H6[60] = H6[60](H6[55],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -856928+-109192
            H6[67] = -1001009-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -1040504- -1005586
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 492232-527258
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[74] = 26960295074%309957784
            H6[72] = -618599+H6[74]
            H6[71] = H6[72]%6183740
            H6[70] = H6[71]+-338929
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -571361- -536023
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_96
            H6[60] = H6[55].Button
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[55],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -381662+346773
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -649469- -614571
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[74] = 322923+-977657
            H6[73] = H6[74]+1244636
            H6[75] = 532492+445862
            H6[76] = -411151+-1645185
            H6[74] = H6[75]+H6[76]
            H6[72] = H6[73]+H6[74]
            H6[71] = H6[72]+34881
            H6[69] = 417922+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 462069+-497023
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -368466+-217602
            H6[73] = 361570+-912588
            H6[71] = H6[72]-H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[74] = -842136+717573
            H6[72] = 89659+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[60] = H6[56].Paragraph
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[60](H6[56],H6[62])
            H6[60] = H6[56].Divider
            H6[60] = H6[60](H6[56])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[72] = 1745962877-51425
            H6[75] = -804970+16613451
            H6[77] = -816188+1504687072
            H6[76] = H6[77]%12125579
            H6[74] = H6[75]-H6[76]
            H6[76] = -421629+-1101053
            H6[80] = -271710+198385325
            H6[79] = H6[80]%3035500
            H6[77] = 191363-H6[79]
            H6[75] = H6[76]-H6[77]
            H6[73] = H6[74]-H6[75]
            H6[71] = H6[72]%H6[73]
            H6[69] = 79492148%H6[71]
            H6[68] = H6[69]-915709
            H6[73] = 388013+-1735558
            H6[71] = 889254+H6[73]
            H6[69] = -383377+H6[71]
            H6[67] = H6[68]-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 282686+-317610
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = 448277-400516
            H6[69] = 12735-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 130667-165716
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -694971- -659633
            H6[60] = H6[56].Button
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_97
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[56],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 154407-189296
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[72] = -277109-398967
            H6[70] = -1540987-H6[72]
            H6[68] = -899675-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[71] = 452913-86645
            H6[69] = -401294+H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[72] = 1079864-644894
            H6[70] = -469860+H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 441315+-1154614
            H6[71] = 677961+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_98
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[56].Button
            H6[60] = H6[60](H6[56],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 1005697+-1040586
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -590826- -555865
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[72] = -398702-855792
            H6[71] = H6[72]- -645251
            H6[69] = -644269-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = 803733+-1195324
            H6[70] = H6[71]+356768
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -475963+440625
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_99
            H6[60] = H6[56].Button
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[56],H6[62])
            H6[60] = H6[56].Divider
            H6[60] = H6[60](H6[56])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -885872+850983
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = 303755- -60007
            H6[68] = H6[69]-399024
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -1034472- -999446
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 342394-377393
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -748256- -712918
            H6[70] = {H6[69](H6[71])}
            H6[60] = H6[56].Button
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_100
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[56],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 79573+-114462
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 4894-40164
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 403969-438995
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -659866+624834
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 818308+54827
            H6[71] = -908473+H6[73]
            H6[60] = H6[56].Button
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_101
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[56],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[72] = 1044413965%5115939
            H6[70] = 264577-H6[72]
            H6[69] = H6[70]+-92131
            H6[67] = -624852-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = -818506+-158691
            H6[69] = H6[70]- -232388
            H6[70] = -329731-379950
            H6[68] = H6[69]-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 167009+-202035
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = -1403048- -881351
            H6[70] = H6[71]+486788
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 595412-630750
            H6[70] = {H6[69](H6[71])}
            H6[60] = H6[56].Button
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.fn_102
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[56],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -1182133- -350112
            H6[67] = -866910-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 488805-523656
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 166567-201844
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[73] = 330505-556437
            H6[71] = -82740+H6[73]
            H6[72] = 675691-949300
            H6[70] = H6[71]-H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 954759+-989809
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 686403-721601
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[57].Paragraph
            H6[60] = H6[60](H6[57],H6[62])
            H6[60] = H6[57].Divider
            H6[60] = H6[60](H6[57])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -535914- -501025
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[74] = 62617-1023036
            H6[73] = H6[74]+-16051
            H6[71] = 944745-H6[73]
            H6[69] = -1043657+H6[71]
            H6[70] = -407305-505172
            H6[68] = H6[69]+H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -827893- -792616
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 29807+-64966
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[74] = -686091+482893
            H6[72] = 745398+H6[74]
            H6[73] = -891107+314016
            H6[71] = H6[72]+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[76] = -868191+1751902
            H6[75] = H6[76]-940779
            H6[74] = H6[75]+765142
            H6[72] = -743150+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[63] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 597203+-632216
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[63](table.unpack(H6[72]))
            H6[71] = _U.u_H621
            H6[72] = _U.fn25
            H6[74] = _U.fn29
            H6[81] = 286731+-409728
            H6[84] = -364419+531653787
            H6[83] = H6[84]%2479339
            H6[82] = H6[83]+-61474
            H6[80] = H6[81]+H6[82]
            H6[79] = H6[80]+413769963
            H6[78] = H6[79]%8800243
            H6[76] = 649885-H6[78]
            H6[75] = {H6[74](H6[76])}
            H6[73] = H6[72](table.unpack(H6[75]))
            H6[63] = H6[71][H6[73]]
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = -303865+268527
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[71] = _F.fn_103
            H6[60] = H6[57].Toggle
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69],[H6[70]]=H6[63],[H6[72]]=H6[71]}
            H6[60] = H6[60](H6[57],H6[62])
            H6[60] = H6[57].Divider
            H6[60] = H6[60](H6[57])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = -892105- -857216
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 1000698-1035901
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = -640032+1347419
            H6[69] = H6[70]+-742413
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[73] = 1796624-859234
            H6[71] = -68368-H6[73]
            H6[70] = H6[71]- -970523
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -267852- -232514
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[57].Button
            H6[63] = _F.fn_104
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[57],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 310314-345203
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 251249-286211
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -76667- -41390
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -613990- -579199
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 419349-629710
            H6[71] = -245387-H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 322813+-358089
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[63] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 853740+-889078
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[63](table.unpack(H6[72]))
            H6[63] = _F.fn_105
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69],[H6[70]]=H6[63]}
            H6[60] = H6[57].Button
            H6[60] = H6[60](H6[57],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -684257-148857
            H6[67] = 798225+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[71] = 6163-937896
            H6[70] = H6[71]+191880
            H6[68] = 704634+H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 688080+-723106
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 419814-455090
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 592230+-627568
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[58].Button
            H6[63] = _F.fn_106
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[58],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = 31092181%4323265
            H6[67] = H6[68]-864215
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 181900-216800
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 950189-985215
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 477078+-512354
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -923610- -888272
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.serverHop
            H6[60] = H6[58].Button
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[58],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = 392420+-1217932
            H6[69] = -574584+-216039
            H6[67] = H6[68]-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[72] = 834997-307658
            H6[70] = -23615-H6[72]
            H6[68] = -586186-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 59608-94634
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 331245-366235
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[72] = -1478813- -847980
            H6[73] = 464019+131476
            H6[71] = H6[72]+H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[60] = H6[58].Button
            H6[63] = _F.fn_108
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[58],H6[62])
            H6[60] = H6[58].Divider
            H6[60] = H6[60](H6[58])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -1235825- -417746
            H6[67] = -852968-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 481404-516593
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[70] = 91498+-521774
            H6[69] = H6[70]- -395250
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -615539+580752
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -246848+211510
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.copyToClipboard_2
            H6[60] = H6[58].Button
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[60](H6[58],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = 557886+-490468
            H6[67] = 32529-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -328741- -293727
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = 315197+-350223
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[71] = -741265+378278
            H6[70] = H6[71]- -328200
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 462372-497710
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _F.copyToClipboard_3
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[63]}
            H6[60] = H6[58].Button
            H6[60] = H6[60](H6[58],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[69] = -343768-441165
            H6[67] = 750044+H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -158090+122866
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[73] = 679593+-986499
            H6[71] = 184165+H6[73]
            H6[69] = -158018-H6[71]
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[73] = 117592+-616858
            H6[71] = -534598-H6[73]
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[73] = _U.fn25
            H6[75] = _U.fn29
            H6[77] = -471171+436256
            H6[76] = {H6[75](H6[77])}
            H6[74] = H6[73](table.unpack(H6[76]))
            H6[71] = game[H6[74]]
            H6[70] = tostring(H6[71])
            H6[71] = _U.fn25
            H6[73] = _U.fn29
            H6[75] = -534707+499958
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[71](table.unpack(H6[74]))
            H6[73] = P
            H6[79] = _U.fn25
            H6[75] = P
            H6[81] = _U.fn29
            H6[85] = 802909- -10755
            H6[83] = -848767+H6[85]
            H6[82] = {H6[81](H6[83])}
            H6[80] = H6[79](table.unpack(H6[82]))
            H6[77] = game[H6[80]]
            H6[78] = _U.fn25
            H6[80] = _U.fn29
            H6[82] = 28746-63764
            H6[81] = {H6[80](H6[82])}
            H6[79] = H6[78](table.unpack(H6[81]))
            H6[76] = H6[77]~=H6[79]
            H6[74] = H6[76]
            if H6[76] then
                H6[74] = (game[(_U.fn25(_U.fn29(-35103)))]):sub(1,12)
            end
            if not (H6[74]) then
                H6[71] = (_U.fn25(_U.fn29(-34977)))
            end
            P = H6[73]
            H6[58]:Paragraph({[H6[64]]=H6[65],[H6[66]]=(H6[68]..H6[67]),[(_U.fn25(_U.fn29(-35050)))]=_U.fn25(_U.fn29(-34780))})
            H6[59]:Paragraph({[(_U.fn25(_U.fn29(-34889)))]=(_U.fn25(_U.fn29(-35084))),[(_U.fn25(_U.fn29(-35277)))]=(_U.fn25(_U.fn29(-34987))),[(_U.fn25(_U.fn29(-35050)))]=(_U.fn25(_U.fn29(-35255)))})
            H6[59]:Divider()
            H6[62] = {[(_U.fn25(_U.fn29(-34889)))]=(_U.fn25(_U.fn29(-34882))),[(_U.fn25(_U.fn29(-35277)))]=(_U.fn25(_U.fn29(-34947))),[(_U.fn25(_U.fn29(-35050)))]=(_U.fn25(_U.fn29(-34748)))}
            H6[59]:Paragraph(H6[62])
            H6[64] = _U.fn25(_U.fn29(-34889))
            H6[65] = _U.fn25(_U.fn29(-34864))
            H6[63] = _U.fn25
            H6[68] = {_U.fn29(-35277)}
            H6[67] = P
            H6[69] = P
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[70] = (game[(_U.fn25(_U.fn29(-35103)))])~=(_U.fn25(_U.fn29(-35018)))
            H6[68] = H6[70]
            if H6[70] then
                H6[68] = (game[(_U.fn25(_U.fn29(-35103)))])
            end
            H6[63] = H6[68]
            if not (H6[68]) then
                H6[63] = (_U.fn25(_U.fn29(-34835)))
            end
            P = H6[67]
            H6[67] = _U.fn25
            H6[69] = _U.fn29
            H6[74] = 526533-461767
            H6[72] = 82851+H6[74]
            H6[71] = H6[72]+-182667
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[67](table.unpack(H6[70]))
            H6[67] = _U.fn25
            H6[70] = _U.fn29
            H6[75] = -470243-383160
            H6[74] = H6[75]+1721837
            H6[72] = -903214+H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[67](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[63],[H6[68]]=H6[69]}
            H6[60] = H6[59].Paragraph
            H6[60] = H6[60](H6[59],H6[62])
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 405570+-440459
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _U.fn25
            H6[66] = _U.fn29
            H6[74] = 513448+736587
            H6[72] = -231211+H6[74]
            H6[70] = 1614887-H6[72]
            H6[68] = 560790-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[63](table.unpack(H6[67]))
            H6[63] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -55308- -20031
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[63](table.unpack(H6[68]))
            H6[63] = _U.fn25
            H6[68] = _U.fn29
            H6[73] = 419266664%12703880
            H6[72] = H6[73]+672068
            H6[70] = 675502-H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[63](table.unpack(H6[69]))
            H6[63] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -694277+659227
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[63](table.unpack(H6[70]))
            H6[63] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = 563015+-598334
            H6[71] = {H6[70](H6[72])}
            H6[60] = H6[59].Paragraph
            H6[69] = H6[63](table.unpack(H6[71]))
            H6[62] = {[H6[64]]=H6[65],[H6[66]]=H6[67],[H6[68]]=H6[69]}
            H6[60] = H6[60](H6[59],H6[62])
            H6[60] = _U.WindUI
            H6[63] = _U.u_H646
            H6[65] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -1044056- -1009294
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[65](table.unpack(H6[68]))
            H6[65] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = 657815-692704
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[65](table.unpack(H6[69]))
            H6[65] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = -180535- -145271
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[65](table.unpack(H6[70]))
            H6[65] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -426723+391697
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[65](table.unpack(H6[71]))
            H6[65] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = 922103+-957188
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[65](table.unpack(H6[72]))
            H6[65] = _U.fn25
            H6[72] = _U.fn29
            H6[84] = -853216- -222848
            H6[83] = H6[84]+298956
            H6[81] = -1293842-H6[83]
            H6[79] = -1907655-H6[81]
            H6[78] = H6[79]+4049825455
            H6[77] = H6[78]%17300029
            H6[76] = H6[77]+-1717172
            H6[74] = 1008711+H6[76]
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[65](table.unpack(H6[73]))
            H6[65] = _U.fn25
            H6[73] = _U.fn29
            H6[81] = 1541115431%18769298
            H6[79] = -481411+H6[81]
            H6[80] = 157392- -488377
            H6[78] = H6[79]-H6[80]
            H6[76] = -96949+H6[78]
            H6[75] = H6[76]+-843681
            H6[74] = {H6[73](H6[75])}
            H6[72] = H6[65](table.unpack(H6[74]))
            H6[65] = _U.fn25
            H6[74] = _U.fn29
            H6[76] = -155233- -120100
            H6[75] = {H6[74](H6[76])}
            H6[73] = H6[65](table.unpack(H6[75]))
            H6[76] = _U.fn25
            H6[78] = _U.fn29
            H6[83] = -483965+751440
            H6[89] = -908825+1496809
            H6[87] = 301818-H6[89]
            H6[86] = H6[87]-134409
            H6[84] = -735533-H6[86]
            H6[82] = H6[83]-H6[84]
            H6[80] = 547245-H6[82]
            H6[79] = {H6[78](H6[80])}
            H6[77] = H6[76](table.unpack(H6[79]))
            H6[74] = Enum[H6[77]]
            H6[75] = _U.fn25
            H6[77] = _U.fn29
            H6[80] = 697011649%16194585
            H6[79] = H6[80]+-679613
            H6[78] = {H6[77](H6[79])}
            H6[76] = H6[75](table.unpack(H6[78]))
            H6[65] = H6[74][H6[76]]
            H6[74] = _U.fn25
            H6[76] = _U.fn29
            H6[78] = -595343+560535
            H6[77] = {H6[76](H6[78])}
            H6[75] = H6[74](table.unpack(H6[77]))
            H6[64] = {[H6[66]]=H6[50],[H6[67]]=H6[68],[H6[69]]=H6[70],[H6[71]]=H6[72],[H6[73]]=H6[65],[H6[75]]=false}
            H6[62] = H6[60].CreateSettingsTab
            H6[62] = H6[62](H6[60],H6[63],H6[64])
            H6[60] = _U.WindUI
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[69] = 228144- -2208
            H6[68] = H6[69]+-265241
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[64] = _U.fn25
            H6[67] = _U.fn29
            H6[69] = -688547- -653438
            H6[68] = {H6[67](H6[69])}
            H6[66] = H6[64](table.unpack(H6[68]))
            H6[64] = _U.fn25
            H6[68] = _U.fn29
            H6[73] = 58719-212775
            H6[72] = H6[73]-101053
            H6[70] = -289863-H6[72]
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[64](table.unpack(H6[69]))
            H6[64] = _U.fn25
            H6[69] = _U.fn29
            H6[71] = 936769+-971545
            H6[70] = {H6[69](H6[71])}
            H6[68] = H6[64](table.unpack(H6[70]))
            H6[64] = _U.fn25
            H6[70] = _U.fn29
            H6[75] = 996443+-2527725
            H6[74] = H6[75]- -912174
            H6[73] = H6[74]- -624629
            H6[74] = 651406614%3483241
            H6[72] = H6[73]-H6[74]
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[64](table.unpack(H6[71]))
            H6[64] = _U.fn25
            H6[71] = _U.fn29
            H6[73] = -737578+702558
            H6[72] = {H6[71](H6[73])}
            H6[70] = H6[64](table.unpack(H6[72]))
            H6[64] = _U.fn25
            H6[72] = _U.fn29
            H6[74] = -765828+730784
            H6[73] = {H6[72](H6[74])}
            H6[71] = H6[64](table.unpack(H6[73]))
            H6[64] = 49152+-49148
            H6[63] = {[H6[65]]=H6[66],[H6[67]]=H6[68],[H6[69]]=H6[70],[H6[71]]=H6[64]}
            H6[62] = H6[60].Notify
            H6[62] = H6[62](H6[60],H6[63])
            H6[62] = _U.u_H69
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[68] = 3540362888%14506888
            H6[70] = -164085-311052
            H6[69] = H6[70]+1192584
            H6[67] = H6[68]-H6[69]
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[63] = _F.fn_124
            H6[60] = H6[62][H6[64]]
            H6[62] = H6[60].Connect
            H6[62] = H6[62](H6[60],H6[63])
            _U.u_H660 = H6[62]
            H6[63] = _U.fn25
            H6[65] = _U.fn29
            H6[67] = 36645-71666
            H6[66] = {H6[65](H6[67])}
            H6[64] = H6[63](table.unpack(H6[66]))
            H6[62] = H6[11][H6[64]]
            H6[63] = H6[62].Connect
            H6[64] = _F.fn_125
            H6[63] = H6[63](H6[62],H6[64])
            H6[63] = _U.u_H67
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = 200297-78361
            H6[68] = 87082-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[62] = H6[63][H6[65]]
            H6[64] = _F.fn_126
            H6[63] = H6[62].Connect
            H6[63] = H6[63](H6[62],H6[64])
            H6[63] = _U.u_H67
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[70] = -818595+1263193
            H6[68] = 409638-H6[70]
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[64] = _F.fn_127
            H6[62] = H6[63][H6[65]]
            H6[63] = H6[62].Connect
            H6[63] = H6[63](H6[62],H6[64])
            H6[63] = _U.u_H619
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 510115+-545438
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[62] = H6[63][H6[65]]
            H6[63] = H6[62].Connect
            H6[64] = _F.fn_128
            H6[63] = H6[63](H6[62],H6[64])
            H6[63] = _U.u_H619
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 186578+-221451
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[64] = _F.antiAfk
            H6[62] = H6[63][H6[65]]
            H6[63] = H6[62].Connect
            H6[63] = H6[63](H6[62],H6[64])
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = 321414-356467
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[62] = task[H6[65]]
            H6[64] = _F.fn_130
            H6[63] = H6[62](H6[64])
            H6[62] = _F.fn_131
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -970370- -935333
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[64] = H6[62]
            H6[63][H6[65]] = H6[64]
            H6[64] = _U.fn25
            H6[66] = _U.fn29
            H6[68] = -352479- -317394
            H6[67] = {H6[66](H6[68])}
            H6[65] = H6[64](table.unpack(H6[67]))
            H6[64] = _U.u_H621
            H6[66] = _U.fn25
            H6[68] = _U.fn29
            H6[70] = -902763+867781
            H6[69] = {H6[68](H6[70])}
            H6[67] = H6[66](table.unpack(H6[69]))
            H6[66] = _U.u_H623
            H6[68] = _U.fn25
            H6[70] = _U.fn29
            H6[72] = -265959- -231144
            H6[71] = {H6[70](H6[72])}
            H6[69] = H6[68](table.unpack(H6[71]))
            H6[68] = _U.u_H634
            H6[63] = {[H6[65]]=H6[64],[H6[67]]=H6[66],[H6[69]]=H6[68]}
            return H6[63]
        end
    else
        return
    end
end
