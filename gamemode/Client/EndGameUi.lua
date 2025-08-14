---------------------------------CHECKING FOR AUTISM---------------------------------
if (CLIENT) then
    ---------------------------------DRAW END GAME UI---------------------------------
    local height = 10
    net.Receive("Launch the winner UI for Client!", function()

        RemoveBingoList()

        local winner = net.ReadEntity()
        local bestTime = net.ReadTable()
        local drawFinalStats = false
        local alfa = 0
        
        hook.Add("HUDPaint", "DrawEndGameUi", function()
            draw.RoundedBox(0, 0, 0, ScrW(), ScrH(), Color(0, 0, 0, alfa))
            if (drawFinalStats) then
                
                local statsInfo = "Winner of " ..  winner:Nick() .. "!"
                local widthInfo = GetSizeString(statsInfo, CreateFont("SexyFontBig", 'Bahnschrift', ScrW() * 0.03))

                local xInfo = ScrW()/2 - widthInfo/2
                local yInfo = ScrH()/3.5

                draw.SimpleText(statsInfo, CreateFont("SexyFontBig", 'Bahnschrift', ScrW() * 0.03),  xInfo, yInfo + height, Color(0, 0, 0), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText(statsInfo, CreateFont("SexyFontBig", 'Bahnschrift', ScrW() * 0.03),  xInfo + 5, yInfo + height + 5,  Color(255, 75, 75), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                DrawDynamicBar(xInfo, yInfo + height + 75, widthInfo + 8, 5, 100, {nil, 213, 200}, 48, 0)

                local statsInfo = "The best time: " .. bestTime[1] .. "m " .. bestTime[2] .. "s"
                local widthInfo = GetSizeString(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025))

                local xInfo = ScrW()/2 - widthInfo/2
                local yInfo = ScrH() * 0.8

                draw.SimpleText(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025),  xInfo, yInfo + height, Color(0, 0, 0), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025),  xInfo + 5, yInfo + height + 2, Color(48, 213, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                alfa = alfa + 0.1
            end
        end)

        --SPAWN MODEL EFFECT
        timer.Simple(1.7, function()
            sound.Play("garrysmod/balloon_pop_cute.wav", LocalPlayer():GetPos(), 75, 60, 0.3)
            -- local effect = EffectData()
            -- effect:SetOrigin(LocalPlayer():EyePos())
            -- effect:SetStart(Vector(255, 0, 0))
            -- effect:SetScale(1)
            -- util.Effect("removehallowenentity", effect)
        end)

        --SPAWN MODEL
        timer.Simple(2, function()
            xInfo = ScrW()/2 - 250
            yInfo = ScrH()/3.5

            drawFinalStats = true
            local modelFinal = vgui.Create("DModelPanel")

            modelFinal:SetPos(xInfo, yInfo)
            modelFinal:SetSize(500, 600)
            modelFinal:SetCamPos(Vector(42, 0, 52))
            
            modelFinal:SetFOV(83)
            modelFinal:SetModel(winner:GetModel())
            modelFinal:SetCamPos(Vector(0, 60, 36))

            local yaw = 0
            function modelFinal:LayoutEntity(ent)
                ent:SetAngles(Angle(0, math.random(0, 90),  0))
                local lookAng = (self.vLookatPos-self.vCamPos):Angle()
                lookAng:RotateAroundAxis(Vector(0, 1, 0), yaw)
                self:SetLookAng(lookAng)
                ent:SetAngles(Angle(0, RealTime()*30,  0))
                
                yaw = yaw + 0.1
            end
        end)
    end)
    ---------------------------------END DRAW END GAME UI---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------