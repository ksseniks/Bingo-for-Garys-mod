---------------------------------CHECKING FOR AUTISM---------------------------------
if (CLIENT) then
	---------------------------------BINGO START HUD---------------------------------	
	startBingo = false
	local Countdown = 6
	local counter = 1
	function BingoStartHUD()

		for i = 1, 20 do -- Clearing the chat
			chat.AddText("")
		end	

		if (counter <= 5) then
			timer.Simple(1.2, function() 
				BingoStartHUD()
			end)
			Countdown = Countdown - 1
			counter = counter + 1
		else
			hook.Remove("HUDPaint", "counterBingoStart")
			hook.Add( "HUDPaint", "BingoStartGo", BingoStartGo)
			timer.Simple(1, function() 
				TimerUI() --Starting the bingo countdown timer
				hook.Remove( "HUDPaint","BingoStartGo")
			end)
			Countdown = 6
			counter = 1
			paintBingoList()
			startBingo = true
		end
	end

	function BingoStartGo()	
		draw.RoundedBox( 4, 0, 0, ScrW(), ScrH(), Color(0,0,0, 100))
		--Phrase: Go!
		draw.Text( {
			text = "Go!",
			font = CreateFont("SexyFontVeryBig", "Bahnschrift", ScrW() * 0.1),
			pos = { CoordinatesXmsg * 0.45, CoordinatesYmsg * 0.41},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = "Go!",
			font = CreateFont("SexyFontVeryBig", "Bahnschrift", ScrW() * 0.1),
			pos = { CoordinatesXmsg * 0.45 - 5, CoordinatesYmsg * 0.41 - 5},
			color = Color( 255, 75, 75)
		} )
	end

	function counterBingoStart()	
		draw.RoundedBox( 4, 0, 0, ScrW(), ScrH(), Color(0,0,0, 150))
		--Phrase: Countdown
		draw.Text( {
			text = Countdown,
			font = CreateFont("SexyFontVeryBig", "Bahnschrift", ScrW() * 0.1),
			pos = { CoordinatesXmsg * 0.487, CoordinatesYmsg * 0.41},
			color = Color( 0, 0, 0, 255 )
		} )
		draw.Text( {
			text = Countdown,
			font = CreateFont("SexyFontVeryBig", "Bahnschrift", ScrW() * 0.1),
			pos = { CoordinatesXmsg * 0.487 - 5, CoordinatesYmsg * 0.41 - 5},
			color = Color( 48,213,200)
		} )
	end
	---------------------------------END BINGO START HUD---------------------------------	
	--==========================================================================================================--	
	---------------------------------GETTING BINGO THROUGH NET--------------------------------
	local bingoTableEnt = {}
	net.Receive("The bingo list is ready.", function()
    	bingoTableEnt = net.ReadTable()
	    for i = 1, #bingoTableEnt do
	    	print(bingoTableEnt[i])
	    end
	    hook.Add( "HUDPaint", "counterBingoStart", counterBingoStart)
	    RenderBingoImage() --it is necessary to draw all the pictures in bingo
	    BingoStartHUD()
	end)
	---------------------------------END GETTING BINGO THROUGH NET--------------------------------
	--==========================================================================================================--	
	---------------------------------RENDER BINGO IMAGE--------------------------------	
	local bingoImage = {}
	function RenderBingoImage()
		bingoImage = vgui.Create("DFrame")
		bingoImage:SetSize(1, 1)
		bingoImage:AlignLeft()
		bingoImage:AlignBottom()
		bingoImage:SetVisible(true)

		for i = 1, #bingoTableEnt do
			spawnmenu.CreateContentIcon("model", bingoImage, { model = bingoTableEnt[i]} )
		end
		timer.Simple(1, function() 
			bingoImage:Remove()
		end)
	end
	---------------------------------END RENDER BINGO IMAGE--------------------------------
	--==========================================================================================================--
	-------------------------------BINGO LIST CLOSE BIND--------------------------------		
	CreateClientConVar("ks_bingoList_close_bind", "c")
	local keyButton = GetConVar("ks_bingoList_close_bind")
	local bind = input.GetKeyCode(keyButton:GetString())
	local bingoListClose = true
	local bingoList = {}

	hook.Add("PlayerButtonDown", "CheckBingoListCloseButton", function(player, button)
		bind = input.GetKeyCode(keyButton:GetString())
		if (startBingo) then
			if (bind== button) then
				if (bingoListClose) then
					timer.Simple(0.1, function()
						bingoListClose = false
						bingoList:SetVisible(false)
					end)
				else
					timer.Simple(0.1, function()
						bingoListClose = true
						bingoList:SetVisible(true)
					end)
				end
			end
		end
	end)
	-------------------------------END BINGO LIST CLOSE BIND--------------------------------		
	--==========================================================================================================--	
	---------------------------------SIZE BINGO BIND--------------------------------
	CreateClientConVar("ks_sizeBingoPercentage", 60)

	local previousSize = GetConVar("ks_sizeBingoPercentage"):GetInt()
	local size
	hook.Add( "Think", "Check size bingo", function() 
		size = GetConVar("ks_sizeBingoPercentage"):GetInt()
		if (size != previousSize) then
			if (GetConVar("ks_sizeBingoPercentage"):GetInt() < 30) then
				GetConVar("ks_sizeBingoPercentage"):SetInt(30)
			end
			if (GetConVar("ks_sizeBingoPercentage"):GetInt() > 100) then
				GetConVar("ks_sizeBingoPercentage"):SetInt(100)
			end
			ReloudBingo()
			previousSize = GetConVar("ks_sizeBingoPercentage"):GetInt()
		end
	end)
	---------------------------------END SIZE BINGO BIND--------------------------------
	--==========================================================================================================--
	---------------------------------CHECKING ENTITY CLIENT--------------------------------
	local sizeBingo
	local sizeBingoCell
	local offsetLeft = 0
	local offsetBottom = 0

	local bingoCellBool = {}
	local bingoEntExc = {}
	function DeleteEntityFromBingoList(entity)
		for _, entExc in pairs (bingoEntExc) do
			if (entity:GetModel() == entExc) then
				return false
			end
		end
		
		for i = 1, #bingoTableEnt do
			if (entity:GetModel() == bingoTableEnt[i]) then
				bingoEntExc[#bingoEntExc + 1] = bingoTableEnt[i]
				offsetLeft = 0
				offsetBottom = 0
				for k = 0, i - 2 do
					offsetLeft = offsetLeft + sizeBingoCell
					if (offsetLeft == sizeBingo) then
						offsetLeft = 0
						offsetBottom = offsetBottom + sizeBingoCell
					end
				end
				paintCross(offsetLeft, offsetBottom)
				LocalPlayer():ScreenFade( SCREENFADE.IN, Color( 0, 255, 0, 10), 0.6, 0 )
				bingoCellBool[i] = true
				victoryCheck()
				return true
			end
		end
	end
	---------------------------------END CHECKING ENTITY CLIENT--------------------------------
	--==========================================================================================================--
	---------------------------------GET BINGO CLIENT--------------------------------
	hook.Add( "GetBingoClient", "Get Bingo Client", function()
		return bingoTableEnt
	end)
	---------------------------------END GET BINGO CLIENT--------------------------------
	--==========================================================================================================--	
	---------------------------------PAINT BINGO LIST--------------------------------	
	local bingoCell = {}
	function paintBingoList()
		sizeBingo = GetConVar("ks_sizeBingoPercentage"):GetInt() * 7
		sizeBingoCell = sizeBingo * 0.2

		bingoList = vgui.Create("DFrame")
		bingoList:SetSize(sizeBingo, sizeBingo + 25)
		bingoList:SetTitle("Press c to close the window")
		bingoList:AlignLeft()
		bingoList:AlignBottom()
		bingoList:SetVisible(true)
		bingoList:AlphaTo( 220, 1)

		bingoList.Paint = function(self, w, h)
			draw.RoundedBox(2, 0, 0, w, h, Color(0, 0, 0, 255))
		end
		paintBingoCell()
	end
	---------------------------------END PAINT BINGO LIST--------------------------------
	--==========================================================================================================--
	---------------------------------PAINT BINGO CELL--------------------------------
	local foldingTable = {"spawnicons/", "loli/top.png"}
	function paintBingoCell()
		for i = 1, #bingoTableEnt do
			foldingTable[2] = string.gsub(bingoTableEnt[i], ".mdl", ".png")

			registerBingoCell(offsetLeft, offsetBottom, bingoTableEnt[i])

			offsetLeft = offsetLeft + sizeBingoCell
			if (offsetLeft == sizeBingo) then
				offsetLeft = 0
				offsetBottom = offsetBottom + sizeBingoCell
			end
		end
	end
	---------------------------------END PAINT BINGO CELL--------------------------------	
	--==========================================================================================================--	
	---------------------------------REGISTER BINGO CELL--------------------------------
	function registerBingoCell(offsetLeft, offsetBottom, nameBingoCell)
		function bingoCell:Init()
			self:SetSize(sizeBingoCell, sizeBingoCell)
			self:AlignLeft(offsetLeft)
			self:AlignBottom(offsetBottom)
			self:SetImage(table.concat(foldingTable), "vgui/avatar_default")
		end
		vgui.Register(nameBingoCell, bingoCell, "DImage")
		bingoList:Add(nameBingoCell)
	end
	-------------------------------END REGISTER BINGO CELL--------------------------------		
	--==========================================================================================================--
	-------------------------------PAINT CROSS--------------------------------	
	local cross = {}
	function paintCross(offsetLeft, offsetBottom)
		function cross:Init()
			self:SetSize(sizeBingoCell, sizeBingoCell)
			self:AlignLeft(offsetLeft)
			self:AlphaTo(150, 1)
			self:AlignBottom(offsetBottom)
			self:SetImage("icon16/cross.png", "icon16/avatar_default")
		end
		vgui.Register("Cross", cross, "DImage")
		bingoList:Add("Cross")
	end
	-------------------------------END PAINT CROSS--------------------------------		
	--==========================================================================================================--	
	-------------------------------VICTORY CHECK--------------------------------	
	function victoryCheck()
		--horizontally:
		if(bingoCellBool[1] == true && bingoCellBool[2] == true && bingoCellBool[3] == true && bingoCellBool[4] == true && bingoCellBool[5] == true) then
			WinBingo()	
		end
		if(bingoCellBool[6] == true && bingoCellBool[7] == true && bingoCellBool[8] == true && bingoCellBool[9] == true && bingoCellBool[10] == true) then
			WinBingo()	
		end
		if(bingoCellBool[11] == true && bingoCellBool[12] == true && bingoCellBool[13] == true && bingoCellBool[14] == true && bingoCellBool[15] == true) then
			WinBingo()	
		end
		if(bingoCellBool[16] == true && bingoCellBool[17] == true && bingoCellBool[18] == true && bingoCellBool[19] == true && bingoCellBool[20] == true) then
			WinBingo()	
		end
		if(bingoCellBool[21] == true && bingoCellBool[22] == true && bingoCellBool[23] == true && bingoCellBool[24] == true && bingoCellBool[25] == true) then
			WinBingo()	
		end

		--verticals:
		if(bingoCellBool[1] == true && bingoCellBool[6] == true && bingoCellBool[11] == true && bingoCellBool[16] == true && bingoCellBool[21] == true) then
			WinBingo()	
		end
		if(bingoCellBool[2] == true && bingoCellBool[7] == true && bingoCellBool[12] == true && bingoCellBool[17] == true && bingoCellBool[22] == true) then
			WinBingo()	
		end
		if(bingoCellBool[3] == true && bingoCellBool[8] == true && bingoCellBool[13] == true && bingoCellBool[18] == true && bingoCellBool[23] == true) then
			WinBingo()
		end
		if(bingoCellBool[4] == true && bingoCellBool[9] == true && bingoCellBool[14] == true && bingoCellBool[19] == true && bingoCellBool[24] == true) then
			WinBingo()	
		end
		if(bingoCellBool[5] == true && bingoCellBool[10] == true && bingoCellBool[15] == true && bingoCellBool[20] == true && bingoCellBool[25] == true) then
			WinBingo()	
		end

		--diagonally:
		if(bingoCellBool[1] == true && bingoCellBool[7] == true && bingoCellBool[13] == true && bingoCellBool[19] == true && bingoCellBool[25] == true) then
			WinBingo()
		end
		if(bingoCellBool[5] == true && bingoCellBool[9] == true && bingoCellBool[13] == true && bingoCellBool[17] == true && bingoCellBool[21] == true) then
			WinBingo()
		end
	end
	-------------------------------END VICTORY CHECK--------------------------------	
	--==========================================================================================================--
	------------------------------WIN BINGO--------------------------------
	function WinBingo()
		if (GetConVar("ks_numberRoundsInMap"):GetInt() - 1 == GetConVar("ks_counterRoundsInMap"):GetInt()) then
			
			ResetBingoList()
			hook.Remove("HUDPaint", "DrawMainUI")

			net.Start("Launch the winner UI for Server!")
			net.SendToServer()
		else
			local time = GetTimeFromTimerUI()
			if (LocalPlayer().bestTimeBingo[2] == 0) then
				LocalPlayer().bestTimeBingo = time
			elseif (time[1] <= LocalPlayer().bestTimeBingo[1] && time[2] <= LocalPlayer().bestTimeBingo[2]) then
				LocalPlayer().bestTimeBingo = time
			end

			ResetBingoList()

			net.Start("The player won the round!")
			net.WriteEntity(LocalPlayer())
			net.WriteTable(time)
			net.SendToServer()
		end
	end
	------------------------------END WIN BINGO--------------------------------
	--==========================================================================================================--	
	-------------------------------RELOUD BINGO--------------------------------	
	function ReloudBingo()
		bingoList:Remove()
		offsetLeft = 0
		offsetBottom = 0
		for CellBool in pairs (bingoCellBool) do
    		bingoCellBool[CellBool] = nil
		end
		paintBingoList()

		for i = 1, #bingoTableEnt do
			for _, entExc in pairs (bingoEntExc) do
				if (entExc == bingoTableEnt[i]) then
					offsetLeft = 0
					offsetBottom = 0
					for k = 0, i - 2 do
						offsetLeft = offsetLeft + sizeBingoCell
						if (offsetLeft == sizeBingo) then
							offsetLeft = 0
							offsetBottom = offsetBottom + sizeBingoCell
						end
					end
					paintCross(offsetLeft, offsetBottom)
					break
				end
			end
		end
	end
	-------------------------------END RELOUD BINGO--------------------------------	
	--==========================================================================================================--
	-------------------------------RESET BINGO LIST-------------------------------	
function ResetBingoList()
	if (!istable(bingoList)) then
		ClearBingoList()
		TimerUI(true)
		bingoList:Remove()
		startBingo = false
	end
end
	-------------------------------END RESET BINGO LIST-------------------------------	
	--==========================================================================================================--
	-------------------------------CLEAR BINGO LIST--------------------------------		
	net.Receive("Reset bingo list.", function()
		ResetBingoList()
	end)

	function ClearBingoList()
		offsetLeft = 0
		offsetBottom = 0
		for entExc in pairs (bingoEntExc) do
    		bingoEntExc[entExc] = nil
		end
		for cellBool in pairs (bingoCellBool) do
    		bingoCellBool[cellBool] = nil
		end
	end
	-------------------------------END CLEAR BINGO LIST--------------------------------	
end
---------------------------------END CHECKING FOR AUTISM---------------------------------