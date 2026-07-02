local speaker = game:GetService("Players").LocalPlayer
local chr = speaker.Character
local hum = chr and chr:FindFirstChildOfClass("Humanoid")
if not hum then return end

-- Настройки полета
local speed = 50 -- Скорость перемещения
local keys = {w = false, a = false, s = false, d = false, e = false, q = false} -- Управление
local flyKeyDown = nil
local flyKeyUp = nil

-- Создание физики полета
local T = chr.Torso or chr.UpperTorso
local FLYING = false
local bg = Instance.new("BodyGyro", T)
bg.P = 9000
bg.maxTorque = Vector3.new(9000, 9000, 9000)
bg.cframe = T.CFrame
local bv = Instance.new("BodyVelocity", T)
bv.velocity = Vector3.new(0, 0, 0)
bv.maxForce = Vector3.new(9000, 9000, 9000)

-- Функция управления
local function Fly()
	FLYING = true
	hum.PlatformStand = true
	while FLYING and chr and chr.Parent do
		if not hum or hum.Health <= 0 then break end
		
		local control = workspace.CurrentCamera.CFrame.lookVector
		local moveVec = Vector3.new()
		
		-- W и S (вперед/назад)
		if keys.w then moveVec = moveVec + control end
		if keys.s then moveVec = moveVec - control end
		-- A и D (влево/вправо)
		if keys.a then moveVec = moveVec - workspace.CurrentCamera.CFrame.rightVector end
		if keys.d then moveVec = moveVec + workspace.CurrentCamera.CFrame.rightVector end
		-- E (вверх) и Q (вниз)
		if keys.e then moveVec = moveVec + Vector3.new(0, 1, 0) end
		if keys.q then moveVec = moveVec - Vector3.new(0, 1, 0) end
		
		if moveVec.Magnitude > 0 then
			moveVec = moveVec.Unit
		end
		
		bv.velocity = moveVec * speed
		bg.cframe = workspace.CurrentCamera.CFrame
		wait()
	end
	
	-- Возврат в обычное состояние
	FLYING = false
	if hum then hum.PlatformStand = false end
	if bv then bv:Destroy() end
	if bg then bg:Destroy() end
end

-- Включение/Выключение на кнопку 'F'
flyKeyDown = game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.F then
		if FLYING then
			FLYING = false
		else
			Fly()
		end
	elseif input.KeyCode == Enum.KeyCode.W then keys.w = true
	elseif input.KeyCode == Enum.KeyCode.S then keys.s = true
	elseif input.KeyCode == Enum.KeyCode.A then keys.a = true
	elseif input.KeyCode == Enum.KeyCode.D then keys.d = true
	elseif input.KeyCode == Enum.KeyCode.E then keys.e = true
	elseif input.KeyCode == Enum.KeyCode.Q then keys.q = true
	end
end)

flyKeyUp = game:GetService("UserInputService").InputEnded:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.W then keys.w = false
	elseif input.KeyCode == Enum.KeyCode.S then keys.s = false
	elseif input.KeyCode == Enum.KeyCode.A then keys.a = false
	elseif input.KeyCode == Enum.KeyCode.D then keys.d = false
	elseif input.KeyCode == Enum.KeyCode.E then keys.e = false
	elseif input.KeyCode == Enum.KeyCode.Q then keys.q = false
	end
end)
