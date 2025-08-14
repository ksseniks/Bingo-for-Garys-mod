---------------------------------CHECKING FOR AUTISM---------------------------------
if (CLIENT) then
    ---------------------------------DRAW MAIN UI---------------------------------
    local height = 10
    hook.Add("HUDPaint", "DrawMainUI", function()
        if (LocalPlayer().bestTimeBingo == nil) then
            LocalPlayer().bestTimeBingo = {0, 0}
        end

        --------------------------------BEST TIME---------------------------------
        local statsInfo = "The best time: " .. LocalPlayer().bestTimeBingo[1] .. "m " .. LocalPlayer().bestTimeBingo[2] .. "s"
        local widthInfo = GetSizeString(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025))

        local xInfo = ScrW() * 0.995 - widthInfo
        local yInfo = ScrH() * 0.01

        draw.RoundedBox(10, xInfo, yInfo - ScrH() * 0.006, widthInfo, height * 5, Color(0, 0, 0 , 220))
        draw.SimpleText(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025),  xInfo + 5, yInfo + height, Color(48, 213, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        DrawDynamicBar(xInfo + 5, yInfo + height * 3, widthInfo * 0.65, 4, 100, {48, 213, 200}, 48, 0)

        --------------------------------ROUND TIME---------------------------------
        if (startBingo) then
            local time = GetTimeFromTimerUI()

            local statsInfo = "Round time: " .. time[1] .. "m " .. time[2] .. "s"
            local widthInfo = GetSizeString(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025))

            local xInfo = ScrW() * 0.8
            local yInfo = ScrH() * 0.06

            draw.RoundedBox(10, xInfo, yInfo - ScrH() * 0.006, widthInfo, height * 5, Color(0, 0, 0 , 220))
            draw.SimpleText(statsInfo, CreateFont("SexyFontMiddle", "Bahnschrift", ScrW() * 0.025),  xInfo + 5, yInfo + height, Color(255, 75, 75), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            DrawDynamicBar(xInfo + 5, yInfo + height * 3, ScrW() * 0.11 , 4, 100, {nil, 75, 75}, 255, 230)
        end
    end)
    ---------------------------------END DRAW MAIN UI---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------