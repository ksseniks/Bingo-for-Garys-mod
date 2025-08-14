---------------------------------CHECKING FOR AUTISM---------------------------------
if (CLIENT) then
	---------------------------------CREATE FONT---------------------------------
	function CreateFont(fontName, fontBase, size)
		local weidth, height = surface.GetTextSize("LoliTop", fontName)
		if (weidth != nil) then
            if (weidth > 0 || height > 0) then
                return fontName
            end
		end

        surface.CreateFont(fontName,{
            font = fontBase,
            size = size,
            antialias = true,
            extended = true,
        })

		return fontName
	end
	--------------------------------END CREATE FONT---------------------------------
	--==========================================================================================================--
    ---------------------------------GETTING SIZE STRING---------------------------------
    function GetSizeString(string, font)
        surface.SetFont(font)
        return surface.GetTextSize(string) + 8
    end
    ---------------------------------END GETTING SIZE STRING---------------------------------
    --==========================================================================================================--
	---------------------------------DRAW DYNAMIC BAR---------------------------------
    local color = 0
    local direction = 0
    function DrawDynamicBar(x, y, width, height, cornerRadius, changeColor, max, min)
        color = color + direction

        if (color >= max) then
            color = max
            direction = -0.2
        elseif (color <= min) then
            color = min
            direction = 0.2
        end

        if (type(changeColor) == "table") then
            for i = 1, #changeColor do
                if (changeColor[i] == nil) then
                    changeColor[i] = color
                    break
                end
            end
        end

        draw.RoundedBox(cornerRadius, x, y, width, height, Color(changeColor[1], changeColor[2], changeColor[3]))
    end
    ---------------------------------END DRAW DYNAMIC BAR---------------------------------
    --==========================================================================================================--
	---------------------------------TIMER UI---------------------------------
	local counterTime = 0
	function TimerUI(reset)
		if (reset) then
			counterTime = 0
			timer.Destroy("TimerUI")
		else
			timer.Create("TimerUI", 0.01, 0, function() 
				counterTime = counterTime + 15
				TimerUI()
			end)
		end
	end
	---------------------------------END TIMER UI---------------------------------
	--==========================================================================================================--
	---------------------------------GET TIME FROM TIMER UI---------------------------------
	function GetTimeFromTimerUI()
		local minute = math.floor(counterTime / 60000)
		local second =  math.floor((counterTime / 60000 - math.floor(counterTime / 60000)) * 60)

		return {minute, second}
	end
	---------------------------------END GET TIME FROM TIMER UI--------------------------------
	--==========================================================================================================--
    ---------------------------------SHOW NOTIFICATION---------------------------------
    function ShowNotification(message, timeLive)
        notification.AddLegacy(message , NOTIFY_GENERIC, timeLive)
        surface.PlaySound("buttons/button15.wav")
        Msg(message) 
    end  

    net.Receive("Send Notification!", function(len) 
        local message = net.ReadString()
		local timeLive = net.ReadInt(32)
        ShowNotification(message, timeLive)
    end)
    ---------------------------------END SHOW NOTIFICATION---------------------------------		
	--==========================================================================================================--
	---------------------------------PRINT CHAT MESSAGE---------------------------------
	net.Receive("Print chat message!", function()
        local player = net.ReadEntity()
        local text = net.ReadString()
        if (player:IsValid()) then
            chat.AddText(Color(255,255,255), player:Nick(), Color(255,255,0), ": " .. text)
        end
    end)
	---------------------------------END PRINT CHAT MESSAGE---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------