-- ****************************************************************************
-- *
-- *  PROJECT:     MEKA CITY
-- *  FILE:        client/classes/GUIForms/JobGUI.lua
-- *  PURPOSE:     Brazilian Portuguese job information window
-- *
-- ****************************************************************************
JobGUI = inherit(GUIForm)
inherit(Singleton, JobGUI)

function JobGUI:constructor()
	GUIForm.constructor(self, screenWidth/2-300, screenHeight/2-230, 600, 460)

	self.m_Window = GUIWindow:new(0, 0, self.m_Width, self.m_Height, "MEKA CITY | CENTRAL DE EMPREGOS", true, true, self)
	self.m_Header = GUIImage:new(30, 45, 540, 120, "files/images/Jobs/HeaderTrashman.png", self)

	self.m_SectionLabel = GUILabel:new(30, 177, 540, 20, "OPORTUNIDADE DE TRABALHO", self)
	self.m_SectionLabel:setFont(VRPFont(16))
	self.m_SectionLabel:setColor(Color.Accent)

	self.m_JobTitle = GUILabel:new(30, 198, 540, 34, "VAGA DISPONÍVEL", self)
	self.m_JobTitle:setFont(VRPFont(28))
	self.m_JobTitle:setColor(Color.White)

	self.m_InfoLabel = GUILabel:new(30, 240, 540, 135, "Consulte os detalhes desta profissão antes de aceitar.", self)
	self.m_InfoLabel:setFont(VRPFont(18))
	self.m_InfoLabel:setColor(Color.LightGrey)

	self.m_AcceptButton = GUIButton:new(30, 400, 170, 35, "CONTRATAR", self)
	self.m_AcceptButton:setBackgroundColor(Color.Accent):setFont(VRPFont(22)):setFontSize(1)
	self.m_AcceptButton.onLeftClick = bind(self.AcceptButton_Click, self)

	self.m_InfoButton = GUIButton:new(215, 400, 170, 35, "DETALHES", self)
	self.m_InfoButton:setBackgroundColor(Color.Primary):setFont(VRPFont(22)):setFontSize(1)
	self.m_InfoButton.onLeftClick = bind(self.InfoButton_Click, self)

	self.m_DeclineButton = GUIButton:new(400, 400, 170, 35, "SAIR / CANCELAR", self)
	self.m_DeclineButton:setBackgroundColor(Color.Primary):setFont(VRPFont(20)):setFontSize(1)
	self.m_DeclineButton.onLeftClick = bind(self.DeclineButton_Click, self)
end

function JobGUI:setJobName(name)
	self.m_JobTitle:setText(name or "VAGA DISPONÍVEL")
end

function JobGUI:setDescription(text)
	self.m_InfoLabel:setText(text or "Sem descrição disponível.")
end

function JobGUI:setHeaderImage(imgPath)
	if imgPath then
		self.m_Header:setImage(imgPath)
	end
end

function JobGUI:setAcceptCallback(func)
	self.m_AcceptCallback = func
end

function JobGUI:setDeclineCallback(func)
	self.m_DeclineCallback = func
end

function JobGUI:setInfoCallback(func)
	self.m_InfoCallback = func
end

function JobGUI:AcceptButton_Click()
	if self.m_AcceptCallback then
		self.m_AcceptCallback()
	end
	self:close()
end

function JobGUI:DeclineButton_Click()
	if self.m_DeclineCallback then
		self.m_DeclineCallback()
	end
	self:close()
end

function JobGUI:InfoButton_Click()
	if self.m_InfoCallback then
		self.m_InfoCallback()
	end
	self:close()
end
