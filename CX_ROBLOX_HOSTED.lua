-- CX ROBLOX - Premium Cheat with Hidden Key System
-- NO HARDCODED KEYS - Use CX_ROBLOX_GEN to generate keys

local function obfuscate(str)
    local result = ""
    for i = 1, #str do
        result = result .. string.char(string.byte(str, i) + 3)
    end
    return result
end

local function deobfuscate(str)
    local result = ""
    for i = 1, #str do
        result = result .. string.char(string.byte(str, i) - 3)
    end
    return result
end

-- Hidden server configuration (obfuscated)
local srv = deobfuscate("hwwkhv#orjhwv#frp#dsuhv")
local hwid = game:GetService("RbxAnalyticsService"):GetClientId()
local key_valid = false
local key_input = ""

-- NO HARDCODED KEYS - Validation only through server
local function validate_key(input_key)
    -- Always try server validation first
    local http = game:GetService("HttpService")
    local success, response = pcall(function()
        return http:PostAsync(srv .. "/validate", 
            http:JSONEncode({key=input_key, hwid=hwid}), 
            Enum.HttpContentType.ApplicationJson)
    end)
    
    if success then
        local result = http:JSONDecode(response)
        return result.valid
    end
    
    return false
end

-- Key input GUI
local key_gui = Instance.new("ScreenGui", game:GetService("CoreGui"))
key_gui.Name = "CX_KeyInput"
key_gui.ResetOnSpawn = false

local key_frame = Instance.new("Frame", key_gui)
key_frame.Size = UDim2.new(0,350,0,200)
key_frame.Position = UDim2.new(0.5,-175,0.5,-100)
key_frame.BackgroundColor3 = Color3.new(0.05,0.05,0.05)
key_frame.BorderSizePixel = 2
key_frame.BorderColor3 = Color3.new(0,1,1)
key_frame.Active = true
key_frame.Draggable = true

local key_title = Instance.new("TextLabel", key_frame)
key_title.Size = UDim2.new(1,0,0,40)
key_title.Position = UDim2.new(0,0,0,10)
key_title.BackgroundTransparency = 1
key_title.Text = "CX ROBLOX - License Required"
key_title.TextColor3 = Color3.new(0,1,1)
key_title.TextSize = 16
key_title.Font = Enum.Font.Bold

local key_label = Instance.new("TextLabel", key_frame)
key_label.Size = UDim2.new(1,0,0,20)
key_label.Position = UDim2.new(0,0,0,55)
key_label.BackgroundTransparency = 1
key_label.Text = "Enter your license key:"
key_label.TextColor3 = Color3.new(0.8,0.8,0.8)
key_label.TextSize = 14
key_label.Font = Enum.Font.Semibold

local key_box = Instance.new("TextBox", key_frame)
key_box.Size = UDim2.new(0,300,0,30)
key_box.Position = UDim2.new(0,25,0,80)
key_box.BackgroundColor3 = Color3.new(0.1,0.1,0.1)
key_box.BorderSizePixel = 1
key_box.BorderColor3 = Color3.new(0.3,0.3,0.3)
key_box.Text = ""
key_box.TextColor3 = Color3.new(1,1,1)
key_box.TextSize = 14
key_box.PlaceholderText = "Enter key from CX_ROBLOX_GEN..."
key_box.PlaceholderColor3 = Color3.new(0.5,0.5,0.5)

local submit_btn = Instance.new("TextButton", key_frame)
submit_btn.Size = UDim2.new(0,100,0,30)
submit_btn.Position = UDim2.new(0,125,0,120)
submit_btn.BackgroundColor3 = Color3.new(0,1,1)
submit_btn.BorderSizePixel = 0
submit_btn.Text = "ACTIVATE"
submit_btn.TextColor3 = Color3.new(0,0,0)
submit_btn.TextSize = 14
submit_btn.Font = Enum.Font.Bold

local status_label = Instance.new("TextLabel", key_frame)
status_label.Size = UDim2.new(1,0,0,20)
status_label.Position = UDim2.new(0,0,0,160)
status_label.BackgroundTransparency = 1
status_label.Text = "Generate keys with: python CX_ROBLOX_GEN.py"
status_label.TextColor3 = Color3.new(0.5,0.5,0.5)
status_label.TextSize = 12
status_label.Font = Enum.Font.Semibold

submit_btn.MouseButton1Click:Connect(function()
    key_input = key_box.Text
    if key_input == "" then
        status_label.Text = "Please enter a key"
        status_label.TextColor3 = Color3.new(1,0.2,0.2)
        return
    end
    
    if validate_key(key_input) then
        key_valid = true
        key_gui:Destroy()
        -- Start main cheat
        load_cheat()
    else
        status_label.Text = "Invalid key - Generate with CX_ROBLOX_GEN.py"
        status_label.TextColor3 = Color3.new(1,0.2,0.2)
        key_box.Text = ""
    end
end)

key_box.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        submit_btn.MouseButton1Click:Fire()
    end
end)

-- Main cheat code (only loads after key validation)
local function load_cheat()
    if not key_valid then return end
    
    -- Config
    local config = {
        aimbot = {enabled = false, fov = 90, smooth = 0.2, team_check = true, visible_check = true, hitbox = "Head"},
        esp = {enabled = false, boxes = true, names = true, health = true, distance = true, tracers = false},
        movement = {fly = false, noclip = false, speed = 2, gravity = false, infinite_jump = false},
        visuals = {chams = false, glow = false, remove_fog = false, fullbright = false}
    }

    -- Services
    local players = game:GetService("Players")
    local rs = game:GetService("RunService")
    local uis = game:GetService("UserInputService")
    local ws = game:GetService("Workspace")
    local cam = ws.CurrentCamera
    local lp = players.LocalPlayer

    -- Main GUI
    local gui = Instance.new("ScreenGui", game:GetService("CoreGui"))
    gui.Name = "CX_ROBLOX"
    gui.ResetOnSpawn = false

    -- Main Window
    local window = Instance.new("Frame", gui)
    window.Size = UDim2.new(0,600,0,450)
    window.Position = UDim2.new(0.5,-300,0.5,-225)
    window.BackgroundColor3 = Color3.new(0.08,0.08,0.08)
    window.BorderSizePixel = 0
    window.Active = true
    window.Draggable = true

    -- Title Bar
    local title_bar = Instance.new("Frame", window)
    title_bar.Size = UDim2.new(1,0,0,35)
    title_bar.Position = UDim2.new(0,0,0,0)
    title_bar.BackgroundColor3 = Color3.new(0.05,0.05,0.05)
    title_bar.BorderSizePixel = 0

    local title = Instance.new("TextLabel", title_bar)
    title.Size = UDim2.new(1,-60,1,0)
    title.Position = UDim2.new(0,10,0,0)
    title.BackgroundTransparency = 1
    title.Text = "CX ROBLOX - Premium Cheat"
    title.TextColor3 = Color3.new(0,1,1)
    title.TextSize = 16
    title.Font = Enum.Font.Bold
    title.TextXAlignment = Enum.TextXAlignment.Left

    local close_btn = Instance.new("TextButton", title_bar)
    close_btn.Size = UDim2.new(0,35,0,35)
    close_btn.Position = UDim2.new(1,-35,0,0)
    close_btn.BackgroundTransparency = 1
    close_btn.Text = "X"
    close_btn.TextColor3 = Color3.new(1,0.2,0.2)
    close_btn.TextSize = 18
    close_btn.Font = Enum.Font.Bold

    close_btn.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)

    -- Tab Bar
    local tab_bar = Instance.new("Frame", window)
    tab_bar.Size = UDim2.new(1,0,0,40)
    tab_bar.Position = UDim2.new(0,0,0,35)
    tab_bar.BackgroundColor3 = Color3.new(0.12,0.12,0.12)
    tab_bar.BorderSizePixel = 0

    local tabs = {"Combat", "Visuals", "Movement", "Settings"}
    local current_tab = 1
    local tab_buttons = {}

    for i, tab_name in ipairs(tabs) do
        local btn = Instance.new("TextButton", tab_bar)
        btn.Size = UDim2.new(0,150,1,0)
        btn.Position = UDim2.new(0,(i-1)*150,0,0)
        btn.BackgroundTransparency = 1
        btn.Text = tab_name
        btn.TextColor3 = current_tab==i and Color3.new(0,1,1) or Color3.new(0.7,0.7,0.7)
        btn.TextSize = 14
        btn.Font = Enum.Font.Semibold
        
        btn.MouseEnter:Connect(function()
            if current_tab~=i then
                btn.TextColor3 = Color3.new(0.8,0.8,0.8)
            end
        end)
        
        btn.MouseLeave:Connect(function()
            btn.TextColor3 = current_tab==i and Color3.new(0,1,1) or Color3.new(0.7,0.7,0.7)
        end)
        
        btn.MouseButton1Click:Connect(function()
            current_tab = i
            for j, button in ipairs(tab_buttons) do
                button.TextColor3 = j==i and Color3.new(0,1,1) or Color3.new(0.7,0.7,0.7)
            end
            update_content()
        end)
        
        table.insert(tab_buttons, btn)
    end

    -- Content Area
    local content = Instance.new("ScrollingFrame", window)
    content.Size = UDim2.new(1,-20,1,-85)
    content.Position = UDim2.new(0,10,0,75)
    content.BackgroundColor3 = Color3.new(0.08,0.08,0.08)
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 8
    content.ScrollBarImageColor3 = Color3.new(0.2,0.2,0.2)

    -- Checkbox function
    local function create_checkbox(parent, text, config_key, config_subkey, y_pos)
        local container = Instance.new("Frame", parent)
        container.Size = UDim2.new(1,0,0,25)
        container.Position = UDim2.new(0,0,0,y_pos)
        container.BackgroundTransparency = 1
        
        local checkbox = Instance.new("Frame", container)
        checkbox.Size = UDim2.new(0,16,0,16)
        checkbox.Position = UDim2.new(0,10,0,4.5)
        checkbox.BackgroundColor3 = Color3.new(0.15,0.15,0.15)
        checkbox.BorderSizePixel = 1
        checkbox.BorderColor3 = Color3.new(0.3,0.3,0.3)
        
        local check = Instance.new("Frame", checkbox)
        check.Size = UDim2.new(0,10,0,10)
        check.Position = UDim2.new(0,3,0,3)
        check.BackgroundColor3 = Color3.new(0,1,1)
        check.BorderSizePixel = 0
        check.Visible = config[config_key][config_subkey]
        
        local label = Instance.new("TextLabel", container)
        label.Size = UDim2.new(1,-40,1,0)
        label.Position = UDim2.new(0,35,0,0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.new(0.9,0.9,0.9)
        label.TextSize = 14
        label.Font = Enum.Font.Semibold
        label.TextXAlignment = Enum.TextXAlignment.Left
        
        container.MouseButton1Click:Connect(function()
            config[config_key][config_subkey] = not config[config_key][config_subkey]
            check.Visible = config[config_key][config_subkey]
            checkbox.BorderColor3 = config[config_key][config_subkey] and Color3.new(0,1,1) or Color3.new(0.3,0.3,0.3)
        end)
        
        return container
    end

    -- Slider function
    local function create_slider(parent, text, config_key, config_subkey, min_val, max_val, y_pos, format)
        local container = Instance.new("Frame", parent)
        container.Size = UDim2.new(1,0,0,40)
        container.Position = UDim2.new(0,0,0,y_pos)
        container.BackgroundTransparency = 1
        
        local label = Instance.new("TextLabel", container)
        label.Size = UDim2.new(0,200,0,20)
        label.Position = UDim2.new(0,10,0,0)
        label.BackgroundTransparency = 1
        label.Text = text..": "..string.format(format or "%.1f", config[config_key][config_subkey])
        label.TextColor3 = Color3.new(0.9,0.9,0.9)
        label.TextSize = 13
        label.Font = Enum.Font.Semibold
        label.TextXAlignment = Enum.TextXAlignment.Left
        
        local slider_bg = Instance.new("Frame", container)
        slider_bg.Size = UDim2.new(1,-40,0,8)
        slider_bg.Position = UDim2.new(0,10,0,25)
        slider_bg.BackgroundColor3 = Color3.new(0.15,0.15,0.15)
        slider_bg.BorderSizePixel = 1
        slider_bg.BorderColor3 = Color3.new(0.3,0.3,0.3)
        
        local percentage = (config[config_key][config_subkey]-min_val)/(max_val-min_val)
        local slider_fill = Instance.new("Frame", slider_bg)
        slider_fill.Size = UDim2.new(percentage,0,1,0)
        slider_fill.BackgroundColor3 = Color3.new(0,1,1)
        slider_fill.BorderSizePixel = 0
        
        local slider_handle = Instance.new("Frame", slider_fill)
        slider_handle.Size = UDim2.new(0,12,0,12)
        slider_handle.Position = UDim2.new(1,-6,0.5,-6)
        slider_handle.BackgroundColor3 = Color3.new(1,1,1)
        slider_handle.BorderSizePixel = 0
        
        local dragging = false
        
        slider_bg.MouseButton1Down:Connect(function()
            dragging = true
        end)
        
        uis.InputEnded:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        rs.Heartbeat:Connect(function()
            if dragging then
                local mouse_pos = uis:GetMouseLocation()
                local relative_x = mouse_pos.X - slider_bg.AbsolutePosition.X
                local percentage = math.clamp(relative_x/slider_bg.AbsoluteSize.X,0,1)
                config[config_key][config_subkey] = min_val + (percentage*(max_val-min_val))
                slider_fill.Size = UDim2.new(percentage,0,1,0)
                label.Text = text..": "..string.format(format or "%.1f", config[config_key][config_subkey])
            end
        end)
        
        return container
    end

    -- Update Content
    function update_content()
        for _, child in pairs(content:GetChildren()) do
            child:Destroy()
        end
        
        content.CanvasSize = UDim2.new(0,0,0,0)
        local y_offset = 10
        
        if current_tab == 1 then -- Combat
            y_offset = y_offset + create_checkbox(content, "CX Aimbot", "aimbot", "enabled", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_slider(content, "FOV", "aimbot", "fov", 1, 180, y_offset, "%.0f").Size.Y.Offset + 5
            y_offset = y_offset + create_slider(content, "Smoothness", "aimbot", "smooth", 0, 1, y_offset, "%.2f").Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Team Check", "aimbot", "team_check", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Visible Check", "aimbot", "visible_check", y_offset).Size.Y.Offset + 5
            
            content.CanvasSize = UDim2.new(0,0,0,y_offset+20)
            
        elseif current_tab == 2 then -- Visuals
            y_offset = y_offset + create_checkbox(content, "CX ESP", "esp", "enabled", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Boxes", "esp", "boxes", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Names", "esp", "names", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Health", "esp", "health", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Distance", "esp", "distance", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Tracers", "esp", "tracers", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Chams", "visuals", "chams", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Glow", "visuals", "glow", y_offset).Size.Y.Offset + 8
            
            content.CanvasSize = UDim2.new(0,0,0,y_offset+20)
            
        elseif current_tab == 3 then -- Movement
            y_offset = y_offset + create_checkbox(content, "CX Fly", "movement", "fly", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "NoClip", "movement", "noclip", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_slider(content, "Speed Multiplier", "movement", "speed", 1, 10, y_offset, "%.1fx").Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Gravity Hack", "movement", "gravity", y_offset).Size.Y.Offset + 5
            y_offset = y_offset + create_checkbox(content, "Infinite Jump", "movement", "infinite_jump", y_offset).Size.Y.Offset + 5
            
            content.CanvasSize = UDim2.new(0,0,0,y_offset+20)
            
        elseif current_tab == 4 then -- Settings
            local info_frame = Instance.new("Frame", content)
            info_frame.Size = UDim2.new(1,0,0,200)
            info_frame.Position = UDim2.new(0,0,0,y_offset)
            info_frame.BackgroundColor3 = Color3.new(0.1,0.1,0.1)
            info_frame.BorderSizePixel = 1
            info_frame.BorderColor3 = Color3.new(0.2,0.2,0.2)
            
            local info_title = Instance.new("TextLabel", info_frame)
            info_title.Size = UDim2.new(1,0,0,30)
            info_title.Position = UDim2.new(0,0,0,10)
            info_title.BackgroundTransparency = 1
            info_title.Text = "CX ROBLOX - License Information"
            info_title.TextColor3 = Color3.new(0,1,1)
            info_title.TextSize = 16
            info_title.Font = Enum.Font.Bold
            
            local key_info = Instance.new("TextLabel", info_frame)
            key_info.Size = UDim2.new(1,0,0,20)
            key_info.Position = UDim2.new(0,10,0,50)
            key_info.BackgroundTransparency = 1
            key_info.Text = "Key: "..string.sub(key_input,1,8).."..."
            key_info.TextColor3 = Color3.new(0.8,0.8,0.8)
            key_info.TextSize = 14
            key_info.Font = Enum.Font.Semibold
            key_info.TextXAlignment = Enum.TextXAlignment.Left
            
            local hwid_info = Instance.new("TextLabel", info_frame)
            hwid_info.Size = UDim2.new(1,0,0,20)
            hwid_info.Position = UDim2.new(0,10,0,80)
            hwid_info.BackgroundTransparency = 1
            hwid_info.Text = "HWID: "..string.sub(hwid,1,16).."..."
            hwid_info.TextColor3 = Color3.new(0.8,0.8,0.8)
            hwid_info.TextSize = 14
            hwid_info.Font = Enum.Font.Semibold
            hwid_info.TextXAlignment = Enum.TextXAlignment.Left
            
            local status = Instance.new("TextLabel", info_frame)
            status.Size = UDim2.new(1,0,0,20)
            status.Position = UDim2.new(0,10,0,110)
            status.BackgroundTransparency = 1
            status.Text = "Status: Premium License Active"
            status.TextColor3 = Color3.new(0,1,0)
            status.TextSize = 14
            status.Font = Enum.Font.Semibold
            status.TextXAlignment = Enum.TextXAlignment.Left
            
            local version = Instance.new("TextLabel", info_frame)
            version.Size = UDim2.new(1,0,0,20)
            version.Position = UDim2.new(0,10,0,140)
            version.BackgroundTransparency = 1
            version.Text = "Version: 3.0.1 - Premium Edition"
            version.TextColor3 = Color3.new(0.6,0.6,0.6)
            version.TextSize = 12
            version.Font = Enum.Font.Semibold
            version.TextXAlignment = Enum.TextXAlignment.Left
            
            content.CanvasSize = UDim2.new(0,0,0,y_offset+220)
        end
    end

    -- CX Aimbot Function
    local function aimbot()
        if not config.aimbot.enabled then return end
        
        local closest = nil
        local closest_dist = config.aimbot.fov
        
        for _, player in pairs(players:GetPlayers()) do
            if player~=lp and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                if config.aimbot.team_check and player.Team==lp.Team then continue end
                
                local target = player.Character:FindFirstChild(config.aimbot.hitbox)
                if not target then target = player.Character:FindFirstChild("Head") end
                
                if target then
                    local screen_pos = cam:WorldToViewportPoint(target.Position)
                    if screen_pos.Z>0 then
                        local dist = (Vector2.new(screen_pos.X,screen_pos.Y)-Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y/2)).Magnitude
                        
                        if dist<closest_dist then
                            if config.aimbot.visible_check then
                                local ray = Ray.new(cam.CFrame.Position,(target.Position-cam.CFrame.Position).Unit*1000)
                                local hit,_ = ws:FindPartOnRayWithIgnoreList(ray,{lp.Character,cam})
                                if hit and hit:IsDescendantOf(player.Character) then
                                    closest_dist = dist
                                    closest = player
                                end
                            else
                                closest_dist = dist
                                closest = player
                            end
                        end
                    end
                end
            end
        end
        
        if closest then
            local target = closest.Character:FindFirstChild(config.aimbot.hitbox)
            if not target then target = closest.Character:FindFirstChild("Head") end
            
            if target then
                local target_cframe = CFrame.new(cam.CFrame.Position,target.Position)
                cam.CFrame = cam.CFrame:Lerp(target_cframe,config.aimbot.smooth)
            end
        end
    end

    -- CX ESP Function
    local function esp()
        if not config.esp.enabled then return end
        
        for _, player in pairs(players:GetPlayers()) do
            if player~=lp and player.Character then
                local esp_folder = player.Character:FindFirstChild("CX_ESP")
                if esp_folder then esp_folder:Destroy() end
                
                local dist = (lp.Character.HumanoidRootPart.Position-player.Character.HumanoidRootPart.Position).Magnitude
                if dist>1000 then continue end
                
                esp_folder = Instance.new("Folder", player.Character)
                esp_folder.Name = "CX_ESP"
                
                -- Box ESP
                if config.esp.boxes then
                    local box = Instance.new("BoxHandleAdornment", esp_folder)
                    box.Adornee = player.Character.HumanoidRootPart
                    box.Size = Vector3.new(4,6,2)
                    box.Color = Color3.new(1,0,0)
                    box.Transparency = 0.5
                    box.ZIndex = 10
                    box.AlwaysOnTop = true
                end
                
                -- Name ESP
                if config.esp.names then
                    local billboard = Instance.new("BillboardGui", esp_folder)
                    billboard.Size = UDim2.new(0,100,0,50)
                    billboard.StudsOffset = Vector3.new(0,3,0)
                    billboard.AlwaysOnTop = true
                    
                    local name_label = Instance.new("TextLabel", billboard)
                    name_label.Size = UDim2.new(1,0,1,0)
                    name_label.BackgroundTransparency = 1
                    name_label.Text = player.Name
                    name_label.TextColor3 = Color3.new(1,1,1)
                    name_label.TextSize = 14
                    name_label.Font = Enum.Font.Semibold
                    name_label.TextStrokeTransparency = 0.5
                end
                
                -- Health ESP
                if config.esp.health and player.Character:FindFirstChild("Humanoid") then
                    local health_billboard = Instance.new("BillboardGui", esp_folder)
                    health_billboard.Size = UDim2.new(0,100,0,20)
                    health_billboard.StudsOffset = Vector3.new(0,2,0)
                    health_billboard.AlwaysOnTop = true
                    
                    local health_label = Instance.new("TextLabel", health_billboard)
                    health_label.Size = UDim2.new(1,0,1,0)
                    health_label.BackgroundTransparency = 1
                    health_label.Text = "HP: "..math.floor(player.Character.Humanoid.Health)
                    health_label.TextColor3 = Color3.new(0,1,0)
                    health_label.TextSize = 12
                    health_label.Font = Enum.Font.Semibold
                    health_label.TextStrokeTransparency = 0.5
                end
                
                -- Distance ESP
                if config.esp.distance then
                    local dist_billboard = Instance.new("BillboardGui", esp_folder)
                    dist_billboard.Size = UDim2.new(0,100,0,20)
                    dist_billboard.StudsOffset = Vector3.new(0,1,0)
                    dist_billboard.AlwaysOnTop = true
                    
                    local dist_label = Instance.new("TextLabel", dist_billboard)
                    dist_label.Size = UDim2.new(1,0,1,0)
                    dist_label.BackgroundTransparency = 1
                    dist_label.Text = "Dist: "..math.floor(dist).." studs"
                    dist_label.TextColor3 = Color3.new(1,1,1)
                    dist_label.TextSize = 12
                    dist_label.Font = Enum.Font.Semibold
                    dist_label.TextStrokeTransparency = 0.5
                end
                
                -- Tracers
                if config.esp.tracers then
                    local tracer = Instance.new("Beam", esp_folder)
                    tracer.Attachment0 = lp.Character.HumanoidRootPart.RootAttachment or Instance.new("Attachment", lp.Character.HumanoidRootPart)
                    tracer.Attachment1 = player.Character.HumanoidRootPart.RootAttachment or Instance.new("Attachment", player.Character.HumanoidRootPart)
                    tracer.Color = ColorSequence.new(Color3.new(1,0,0))
                    tracer.Width0 = 0.1
                    tracer.Width1 = 0.1
                    tracer.Transparency = NumberSequence.new(0.5)
                end
            end
        end
    end

    -- CX Movement Functions
    local fly_velocity = nil
    local function fly()
        if config.movement.fly then
            local char = lp.Character
            if not char or not char:FindFirstChild("HumanoidRootPart") then return end
            
            local humanoid = char:FindFirstChild("Humanoid")
            if not humanoid then return end
            
            humanoid.PlatformStand = true
            
            if not fly_velocity then
                fly_velocity = Instance.new("BodyVelocity", char.HumanoidRootPart)
                fly_velocity.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
            end
            
            fly_velocity.Velocity = humanoid.MoveDirection*50*config.movement.speed
        else
            if fly_velocity then
                fly_velocity:Destroy()
                fly_velocity = nil
            end
            
            local humanoid = lp.Character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.PlatformStand = false
            end
        end
    end

    local function noclip()
        if not config.movement.noclip then return end
        
        for _, part in pairs(lp.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    local function speed_hack()
        local humanoid = lp.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 16*config.movement.speed
        end
    end

    local function gravity_hack()
        if config.movement.gravity then
            ws.Gravity = 50
        else
            ws.Gravity = 196.2
        end
    end

    local function infinite_jump()
        if config.movement.infinite_jump then
            uis.JumpRequest:Connect(function()
                lp.Character:FindFirstChildOfClass("Humanoid").Jump = true
            end)
        end
    end

    -- Main Loop
    update_content()

    rs.Heartbeat:Connect(function()
        aimbot()
        esp()
        fly()
        noclip()
        speed_hack()
        gravity_hack()
    end)

    -- Menu Toggle
    uis.InputBegan:Connect(function(i)
        if i.KeyCode==Enum.KeyCode.Insert then
            window.Visible = not window.Visible
        end
    end)

    print("CX ROBLOX Loaded!")
    print("License: "..string.sub(key_input,1,8).."...")
    print("HWID: "..string.sub(hwid,1,16).."...")
    print("All premium features activated!")
end

-- Auto-load cheat if key is already valid (for testing)
if key_valid then
    load_cheat()
end
