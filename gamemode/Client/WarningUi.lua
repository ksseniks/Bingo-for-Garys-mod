---------------------------------CHECKING FOR AUTISM---------------------------------
if (CLIENT) then
	---------------------------------WARNING MESSAGE--------------------------------
	local colorText = Color( 255, 75, 75)
	local defaultCoordinatesX = ScrW() * 0.25
	local defaultCoordinatesY = ScrH() * 0.1
	local coordinatesX = defaultCoordinatesX
	local coordinatesY = defaultCoordinatesY
	function drawWarningMsg()
		draw.Text( {
			text = "WARNING!",
			font = CreateFont("SexyFontVeryBig", "Bahnschrift", ScrW() * 0.1),
			pos = { coordinatesX, coordinatesY},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "WARNING!",
			font = CreateFont("SexyFontVeryBig", "Bahnschrift", ScrW() * 0.1),
			pos = { coordinatesX - 5, coordinatesY - 5},
			color = colorText
		} )
	end
	---------------------------------END WARNING MESSAGE--------------------------------
	--==========================================================================================================--
	---------------------------------DEFAULT TEXT---------------------------------
	function defaultPositionText()
		colorText = Color(255, 75, 75)
		coordinatesX = ScrW() * 0.3
		coordinatesY = ScrW() * 0.1

		GlitchEffectText(Color(48, 213, 200), 6, 0, defaultCoordinatesX, defaultCoordinatesY)
	end
	---------------------------------END DEFAULT TEXT---------------------------------
	--==========================================================================================================--
	---------------------------------GLITCH EFFECT TEXT---------------------------------
	function GlitchEffectText(colorGlitch, time, responseCounter, x, y)
		colorText = colorGlitch
		timer.Simple(time, function()

			coordinatesX = math.random(x - 50, x + 50)
			coordinatesY = math.random(y - 50 , y + 50)

			if (responseCounter < 10) then
				timer.Simple(0.05, function()
					GlitchEffectText(colorGlitch, time, responseCounter + 1)
				end)
			else
				defaultPositionText()
			end
		end)
	end
	---------------------------------GLITCH EFFECT TEXT---------------------------------
	--==========================================================================================================--	
	---------------------------------THIS IS A SINGLE PLAYER GAME--------------------------------
	local CoordinatesXmsg = ScrW()
	local CoordinatesYmsg = ScrH()
	net.Receive("This is a Single Player game.", function()
		warningSinglPlayer = true
		timer.Simple(1, function()
			hook.Add("HUDPaint", "drawWarningMsg", drawWarningMsg)
			hook.Add("HUDPaint", "drawWarningMsgDescSinglePlayer", drawWarningMsgDescSinglePlayer)
			defaultPositionText()
		end)
	end)

	function drawWarningMsgDescSinglePlayer()
		draw.RoundedBox( 4, 0, 0, ScrW(), ScrH(), Color(0,0,0, 240))
		--Phrase: Dude, don't you have any friends?
		draw.Text( {
			text = "Dude, don't you have any friends?",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.19, CoordinatesYmsg * 0.35},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "Dude, don't you have any friends?",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.19 - 5, CoordinatesYmsg * 0.35 - 5},
			color = Color(255, 255, 255, 255)
		} )

		--Phrase: Go play in multiplayer mode!
		draw.Text( {
			text = "Go play in multiplayer mode!",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.23, CoordinatesYmsg * 0.45},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "Go play in multiplayer mode!",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.23 - 5, CoordinatesYmsg * 0.45 - 5},
			color = Color( 255, 255, 255, 255 )
		} )
	end
	---------------------------------END THIS IS A SINGLE PLAYER GAME--------------------------------
	--==========================================================================================================--
	---------------------------------NOT ENOUGH ENTITIES---------------------------------
	net.Receive("Not enough entities.", function()
		warningNotEnoughEnt = true
		timer.Simple(1, function()
			if (!game.SinglePlayer()) then
				hook.Add( "HUDPaint", "drawWarningMsg", drawWarningMsg)
				hook.Add( "HUDPaint", "drawWarningMsgDescEntity", drawWarningMsgDescEntity)
				defaultPositionText()
			end
		end)
	end)

	function drawWarningMsgDescEntity()
		draw.RoundedBox( 4, 0, 0, ScrW(), ScrH(), Color(0,0,0, 240))
		--Phrase: There are too few entities on this map,
		draw.Text( {
			text = "There are too few entities on this map,",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.15, CoordinatesYmsg * 0.35},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "There are too few entities on this map,",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.15 - 5, CoordinatesYmsg * 0.35 - 5},
			color = Color( 255, 255, 255, 255 )
		} )

		--Phrase: please select another map. Suitable maps 
		draw.Text( {
			text = "please select another map. Suitable maps",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.115, CoordinatesYmsg * 0.45},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "please select another map. Suitable maps",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.115 - 5, CoordinatesYmsg * 0.45 - 5},
			color = Color( 255, 255, 255, 255 )
		} )

		--Phrase:for Bingo can be found in the gmod console
		draw.Text( {
			text = "for Bingo can be found in the gmod console",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.1, CoordinatesYmsg * 0.55},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "for Bingo can be found in the gmod console",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.1 - 5, CoordinatesYmsg * 0.55 - 5},
			color = Color( 255, 255, 255, 255 )
		} )

		--Phrase: or in the description of this mode
		draw.Text( {
			text = "or in the description of this mode",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.18, CoordinatesYmsg * 0.65},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "or in the description of this mode",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.18 - 5, CoordinatesYmsg * 0.65 - 5},
			color = Color( 255, 255, 255, 255 )
		} )

		--Phrase: in the steam workshop.
		draw.Text( {
			text = " in the steam workshop.",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.25, CoordinatesYmsg * 0.75},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = " in the steam workshop.",
			font = CreateFont("SexyFontLittle", "Bahnschrift", ScrW() * 0.05),
			pos = { CoordinatesXmsg * 0.25 - 5, CoordinatesYmsg * 0.75 - 5},
			color = Color( 255, 255, 255, 255 )
		} )
	end
	---------------------------------END NOT ENOUGH ENTITIES---------------------------------
end
---------------------------------END CHECKING FOR AUTISM---------------------------------