-- ============================================
-- 🌟 SURVIVAL HUB PRO - GITHUB VERSION
-- ============================================
-- Cargar con: loadstring(game:HttpGet("TU_LINK_GITHUB"))()
-- ============================================

-- Esperar a que cargue el juego
if not game:IsLoaded() then
    game.Loaded:Wait()
end

wait(1)

-- ==================== CONFIGURACIÓN INICIAL ====================
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- ==================== NOTIFICACIÓN ====================
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🌟 SURVIVAL HUB PRO",
    Text = "Cargado exitosamente!\nPresiona INSERT para abrir",
    Duration = 5
})

-- ==================== ESTADOS ====================
local Estados = {
    MenuAbierto = false,
    Volar = false,
    Velocidad = false,
    Noclip = false,
    ESP = false,
    Aimbot = false,
    AutoFarm = false,
    Fullbright = false,
    GodMode = false,
    InfJump = false,
    XRay = false,
    AutoRecolectar = false,
    AutoComer = false,
    AutoBeber = false,
    InfStamina = false,
    NoFall = false,
    FastAttack = false,
    NoCooldown = false,
    InstaMine = false,
    InstaChop = false,
    TeleportRecursos = false,
    VerJugadores = false,
    VerItems = false,
    AutoCurar = false
}

-- ==================== FUNCIONES PRINCIPALES ====================
local Conexiones = {}

local function ActivarVolar(activado)
    if activado then
        local conexion = RunService.Heartbeat:Connect(function()
            if not Estados.Volar then
                conexion:Disconnect()
                return
            end
            
            if Player.Character then
                local raiz = Player.Character:FindFirstChild("HumanoidRootPart")
                if raiz then
                    raiz.Velocity = Vector3.new(0, raiz.Velocity.Y, 0)
                    
                    local mover = Vector3.new(0, 0, 0)
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then mover = mover + Camera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then mover = mover - Camera.CFrame.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then mover = mover - Camera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then mover = mover + Camera.CFrame.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then mover = mover + Vector3.new(0, 1, 0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then mover = mover - Vector3.new(0, 1, 0) end
                    
                    if mover.Magnitude > 0 then
                        raiz.Velocity = mover.Unit * 50
                    end
                end
            end
        end)
        table.insert(Conexiones, conexion)
    end
end

local function ActivarESP(activado)
    if activado then
        local conexion = RunService.RenderStepped:Connect(function()
            if not Estados.ESP then
                conexion:Disconnect()
                return
            end
            
            for _, jugador in pairs(Players:GetPlayers()) do
                if jugador ~= Player and jugador.Character then
                    local highlight = jugador.Character:FindFirstChild("SurvivalESP")
                    if not highlight then
                        highlight = Instance.new("Highlight")
                        highlight.Name = "SurvivalESP"
                        highlight.FillColor = Color3.fromRGB(255, 50, 50)
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.FillTransparency = 0.5
                        highlight.Parent = jugador.Character
                    end
                end
            end
        end)
        table.insert(Conexiones, conexion)
    else
        for _, jugador in pairs(Players:GetPlayers()) do
            if jugador.Character then
                local highlight = jugador.Character:FindFirstChild("SurvivalESP")
                if highlight then highlight:Destroy() end
            end
        end
    end
end

-- ==================== INTERFAZ PRINCIPAL ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SurvivalHubPro"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 450, 0, 500)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BackgroundTransparency = 0.05
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = MainFrame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(0, 150, 255)
Stroke.Thickness = 2
Stroke.Parent = MainFrame

-- Encabezado
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10, 0, 0)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Text = "🌟 SURVIVAL HUB PRO"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.BackgroundTransparency = 1
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -17.5)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    Estados.MenuAbierto = false
end)

-- Pestañas
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.new(1, -20, 0, 40)
TabsFrame.Position = UDim2.new(0, 10, 0, 60)
TabsFrame.BackgroundTransparency = 1
TabsFrame.Parent = MainFrame

local Tabs = {"👤 JUGADOR", "👁️ VISUAL", "⚔️ COMBATE", "🤖 AUTO"}
local TabButtons = {}
local CurrentTab = 1

for i, tabName in ipairs(Tabs) do
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(0.24, -5, 1, 0)
    TabBtn.Position = UDim2.new((i-1)*0.25, 0, 0, 0)
    TabBtn.Text = tabName
    TabBtn.TextColor3 = Color3.new(1, 1, 1)
    TabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.TextSize = 13
    TabBtn.AutoButtonColor = false
    TabBtn.Parent = TabsFrame
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 6)
    TabCorner.Parent = TabBtn
    
    TabBtn.MouseButton1Click:Connect(function()
        CurrentTab = i
        ActualizarContenido()
        for _, btn in pairs(TabButtons) do
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        end
        TabBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    end)
    
    TabButtons[i] = TabBtn
end

-- Contenido
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -20, 1, -130)
ContentFrame.Position = UDim2.new(0, 10, 0, 110)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 4
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentFrame.Parent = MainFrame

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 10)
ContentLayout.Parent = ContentFrame

-- ==================== SISTEMA DE OPCIONES ====================
local BotonesOpciones = {}

local function CrearOpcion(texto, descripcion, estadoClave, callback, icono)
    local OpcionFrame = Instance.new("Frame")
    OpcionFrame.Size = UDim2.new(1, 0, 0, 60)
    OpcionFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    OpcionFrame.BackgroundTransparency = 0.1
    OpcionFrame.Parent = ContentFrame
    
    local OpcionCorner = Instance.new("UICorner")
    OpcionCorner.CornerRadius = UDim.new(0, 8)
    OpcionCorner.Parent = OpcionFrame
    
    local OpcionStroke = Instance.new("UIStroke")
    OpcionStroke.Color = Color3.fromRGB(60, 60, 70)
    OpcionStroke.Thickness = 1
    OpcionStroke.Parent = OpcionFrame
    
    -- Icono
    local IconoLabel = Instance.new("TextLabel")
    IconoLabel.Size = UDim2.new(0, 40, 1, 0)
    IconoLabel.Position = UDim2.new(0, 10, 0, 0)
    IconoLabel.Text = icono or "⚙️"
    IconoLabel.TextColor3 = Color3.new(1, 1, 1)
    IconoLabel.Font = Enum.Font.GothamBold
    IconoLabel.TextSize = 22
    IconoLabel.BackgroundTransparency = 1
    IconoLabel.Parent = OpcionFrame
    
    -- Texto
    local TextoLabel = Instance.new("TextLabel")
    TextoLabel.Size = UDim2.new(0.6, -50, 0, 30)
    TextoLabel.Position = UDim2.new(0, 60, 0, 5)
    TextoLabel.Text = texto
    TextoLabel.TextColor3 = Color3.new(1, 1, 1)
    TextoLabel.Font = Enum.Font.GothamSemibold
    TextoLabel.TextSize = 16
    TextoLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextoLabel.BackgroundTransparency = 1
    TextoLabel.Parent = OpcionFrame
    
    local DescLabel = Instance.new("TextLabel")
    DescLabel.Size = UDim2.new(0.6, -50, 0, 20)
    DescLabel.Position = UDim2.new(0, 60, 0, 35)
    DescLabel.Text = descripcion
    DescLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    DescLabel.Font = Enum.Font.Gotham
    DescLabel.TextSize = 12
    DescLabel.TextXAlignment = Enum.TextXAlignment.Left
    DescLabel.BackgroundTransparency = 1
    DescLabel.Parent = OpcionFrame
    
    -- Botón
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 80, 0, 35)
    ToggleBtn.Position = UDim2.new(1, -90, 0.5, -17.5)
    ToggleBtn.Text = Estados[estadoClave] and "✅ ON" or "❌ OFF"
    ToggleBtn.TextColor3 = Estados[estadoClave] and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 100, 100)
    ToggleBtn.BackgroundColor3 = Estados[estadoClave] and Color3.fromRGB(0, 60, 0) or Color3.fromRGB(60, 0, 0)
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.TextSize = 14
    ToggleBtn.AutoButtonColor = false
    ToggleBtn.Parent = OpcionFrame
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = ToggleBtn
    
    ToggleBtn.MouseButton1Click:Connect(function()
        Estados[estadoClave] = not Estados[estadoClave]
        
        if Estados[estadoClave] then
            ToggleBtn.Text = "✅ ON"
            ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 0)
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 60, 0)
        else
            ToggleBtn.Text = "❌ OFF"
            ToggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
        end
        
        if callback then
            callback(Estados[estadoClave])
        end
    end)
    
    BotonesOpciones[estadoClave] = ToggleBtn
    return OpcionFrame
end

-- ==================== ACTUALIZAR CONTENIDO ====================
local function ActualizarContenido()
    for _, child in pairs(ContentFrame:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    if CurrentTab == 1 then -- JUGADOR
        CrearOpcion("✈️ VOLAR", "Vuela por el mapa", "Volar", ActivarVolar, "✈️")
        CrearOpcion("🚶‍♂️ VELOCIDAD", "Corre más rápido", "Velocidad", function(activo)
            if Player.Character then
                local humano = Player.Character:FindFirstChild("Humanoid")
                if humano then humano.WalkSpeed = activo and 50 or 16 end
            end
        end, "🚶‍♂️")
        CrearOpcion("👻 NOCLIP", "Atraviesa paredes", "Noclip", function(activo)
            if activo then
                local conexion = RunService.Stepped:Connect(function()
                    if not Estados.Noclip then conexion:Disconnect() return end
                    if Player.Character then
                        for _, parte in pairs(Player.Character:GetDescendants()) do
                            if parte:IsA("BasePart") then parte.CanCollide = false end
                        end
                    end
                end)
                table.insert(Conexiones, conexion)
            end
        end, "👻")
        CrearOpcion("🛡️ GOD MODE", "Invencible", "GodMode", function(activo)
            if Player.Character then
                local humano = Player.Character:FindFirstChild("Humanoid")
                if humano then
                    if activo then
                        humano.MaxHealth = math.huge
                        humano.Health = math.huge
                    else
                        humano.MaxHealth = 100
                        humano.Health = 100
                    end
                end
            end
        end, "🛡️")
        CrearOpcion("💪 INF STAMINA", "Sin cansancio", "InfStamina", nil, "💪")
        CrearOpcion("🛡️ NO FALL", "Sin daño por caída", "NoFall", nil, "🛡️")
        CrearOpcion("🦘 INF JUMP", "Salto infinito", "InfJump", nil, "🦘")
        
    elseif CurrentTab == 2 then -- VISUAL
        CrearOpcion("👁️ ESP", "Ver jugadores", "ESP", ActivarESP, "👁️")
        CrearOpcion("☀️ FULLBRIGHT", "Máxima iluminación", "Fullbright", function(activo)
            if activo then
                Lighting.Brightness = 2
                Lighting.GlobalShadows = false
            else
                Lighting.Brightness = 1
                Lighting.GlobalShadows = true
            end
        end, "☀️")
        CrearOpcion("🔦 X-RAY", "Ver a través de paredes", "XRay", function(activo)
            if activo then
                for _, parte in pairs(Workspace:GetDescendants()) do
                    if parte:IsA("BasePart") then parte.LocalTransparencyModifier = 0.5 end
                end
            else
                for _, parte in pairs(Workspace:GetDescendants()) do
                    if parte:IsA("BasePart") then parte.LocalTransparencyModifier = 0 end
                end
            end
        end, "🔦")
        CrearOpcion("👤 VER JUGADORES", "Nombres sobre jugadores", "VerJugadores", nil, "👤")
        CrearOpcion("📦 VER ITEMS", "Ver objetos en el suelo", "VerItems", nil, "📦")
        
    elseif CurrentTab == 3 then -- COMBATE
        CrearOpcion("🎯 AIMBOT", "Apunta automáticamente", "Aimbot", function(activo)
            if activo then
                local conexion = RunService.RenderStepped:Connect(function()
                    if not Estados.Aimbot then conexion:Disconnect() return end
                    if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                        local objetivo, distancia = nil, math.huge
                        local mousePos = UserInputService:GetMouseLocation()
                        
                        for _, jugador in pairs(Players:GetPlayers()) do
                            if jugador ~= Player and jugador.Character then
                                local cabeza = jugador.Character:FindFirstChild("Head")
                                if cabeza then
                                    local pos, visible = Camera:WorldToViewportPoint(cabeza.Position)
                                    if visible then
                                        local distMouse = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                                        if distMouse < distancia then
                                            distancia = distMouse
                                            objetivo = jugador
                                        end
                                    end
                                end
                            end
                        end
                        
                        if objetivo and objetivo.Character then
                            local cabeza = objetivo.Character:FindFirstChild("Head")
                            if cabeza then Camera.CFrame = CFrame.new(Camera.CFrame.Position, cabeza.Position) end
                        end
                    end
                end)
                table.insert(Conexiones, conexion)
            end
        end, "🎯")
        CrearOpcion("⚡ ATAQUE RÁPIDO", "Ataca más rápido", "FastAttack", nil, "⚡")
        CrearOpcion("⏱️ SIN COOLDOWN", "Sin espera entre acciones", "NoCooldown", nil, "⏱️")
        CrearOpcion("⛏️ INSTA MINE", "Mina instantáneo", "InstaMine", nil, "⛏️")
        CrearOpcion("🪓 INSTA CHOP", "Talar instantáneo", "InstaChop", nil, "🪓")
        
    elseif CurrentTab == 4 then -- AUTO
        CrearOpcion("🤖 AUTO FARM", "Farmea recursos", "AutoFarm", function(activo)
            if activo then
                local conexion = RunService.Heartbeat:Connect(function()
                    if not Estados.AutoFarm then conexion:Disconnect() return end
                    if Player.Character then
                        local raiz = Player.Character:FindFirstChild("HumanoidRootPart")
                        if raiz then
                            for _, obj in pairs(Workspace:GetChildren()) do
                                if obj.Name:find("Tree") or obj.Name:find("Rock") or obj.Name:find("Ore") then
                                    local dist = (obj.Position - raiz.Position).Magnitude
                                    if dist > 5 then
                                        raiz.CFrame = CFrame.new(obj.Position + Vector3.new(0, 3, 0))
                                        wait(0.3)
                                        break
                                    end
                                end
                            end
                        end
                    end
                end)
                table.insert(Conexiones, conexion)
            end
        end, "🤖")
        CrearOpcion("🔄 AUTO RECOLECTAR", "Recoge items", "AutoRecolectar", nil, "🔄")
        CrearOpcion("🍖 AUTO COMER", "Come automáticamente", "AutoComer", nil, "🍖")
        CrearOpcion("💧 AUTO BEBER", "Bebe automáticamente", "AutoBeber", nil, "💧")
        CrearOpcion("❤️ AUTO CURAR", "Cúrate automáticamente", "AutoCurar", nil, "❤️")
        CrearOpcion("📡 TELEPORT RECURSOS", "TP a recursos cercanos", "TeleportRecursos", nil, "📡")
    end
    
    wait(0.1)
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 20)
end

-- ==================== BOTONES INFERIORES ====================
local BottomFrame = Instance.new("Frame")
BottomFrame.Size = UDim2.new(1, -20, 0, 50)
BottomFrame.Position = UDim2.new(0, 10, 1, -60)
BottomFrame.BackgroundTransparency = 1
BottomFrame.Parent = MainFrame

local function CrearBotonInferior(texto, color, callback, xPos)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.3, 0, 1, 0)
    Btn.Position = UDim2.new(xPos, 0, 0, 0)
    Btn.Text = texto
    Btn.TextColor3 = Color3.new(1, 1, 1)
    Btn.BackgroundColor3 = color
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14
    Btn.AutoButtonColor = false
    Btn.Parent = BottomFrame
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = Btn
    
    Btn.MouseButton1Click:Connect(callback)
end

CrearBotonInferior("🚨 PANICO", Color3.fromRGB(255, 50, 50), function()
    for key, _ in pairs(Estados) do
        if type(Estados[key]) == "boolean" then
            Estados[key] = false
        end
    end
    
    for _, btn in pairs(BotonesOpciones) do
        if btn and btn:IsA("TextButton") then
            btn.Text = "❌ OFF"
            btn.TextColor3 = Color3.fromRGB(255, 100, 100)
            btn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
        end
    end
    
    for _, conexion in pairs(Conexiones) do
        if conexion then conexion:Disconnect() end
    end
    Conexiones = {}
    
    if Player.Character then
        local humano = Player.Character:FindFirstChild("Humanoid")
        if humano then
            humano.WalkSpeed = 16
            humano.JumpPower = 50
            humano.MaxHealth = 100
            humano.Health = 100
        end
    end
    
    for _, jugador in pairs(Players:GetPlayers()) do
        if jugador.Character then
            local highlight = jugador.Character:FindFirstChild("SurvivalESP")
            if highlight then highlight:Destroy() end
        end
    end
    
    Lighting.Brightness = 1
    Lighting.GlobalShadows = true
    
    for _, parte in pairs(Workspace:GetDescendants()) do
        if parte:IsA("BasePart") then parte.LocalTransparencyModifier = 0 end
    end
    
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🚨 PÁNICO",
        Text = "Todo desactivado",
        Duration = 4
    })
end, 0)

CrearBotonInferior("🔄 ACTUALIZAR", Color3.fromRGB(0, 150, 255), function()
    ActualizarContenido()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🔄 ACTUALIZADO",
        Text = "Menú refrescado",
        Duration = 3
    })
end, 0.34)

CrearBotonInferior("🎮 TP SPAWN", Color3.fromRGB(0, 200, 100), function()
    if Player.Character then
        local raiz = Player.Character:FindFirstChild("HumanoidRootPart")
        if raiz then
            raiz.CFrame = CFrame.new(0, 100, 0)
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "🎮 TELEPORT",
                Text = "Enviado al spawn",
                Duration = 3
            })
        end
    end
end, 0.68)

-- ==================== SISTEMA DE TECLAS ====================
UserInputService.InputBegan:Connect(function(input, procesado)
    if procesado then return end
    
    if input.KeyCode == Enum.KeyCode.Insert then
        Estados.MenuAbierto = not Estados.MenuAbierto
        MainFrame.Visible = Estados.MenuAbierto
        
        if Estados.MenuAbierto then
            ActualizarContenido()
            TabButtons[CurrentTab].BackgroundColor3 = Color3.fromRGB(0, 100, 200)
        end
    end
    
    if input.KeyCode == Enum.KeyCode.Delete then
        for key, _ in pairs(Estados) do
            if type(Estados[key]) == "boolean" then
                Estados[key] = false
            end
        end
        
        for _, conexion in pairs(Conexiones) do
            if conexion then conexion:Disconnect() end
        end
        Conexiones = {}
        
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "DELETE",
            Text = "Modo pánico activado",
            Duration = 4
        })
    end
end)

-- ==================== INICIALIZACIÓN ====================
wait(0.5)
ActualizarContenido()
TabButtons[CurrentTab].BackgroundColor3 = Color3.fromRGB(0, 100, 200)

print("\n🌟 SURVIVAL HUB PRO - Cargado exitosamente")
print("🎮 Controles: INSERT (abrir/cerrar) • DELETE (pánico)")

return "✅ Survival Hub Pro cargado exitosamente!"
