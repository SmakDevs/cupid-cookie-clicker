-- Factory
local factory = 0
local factorycost = 3000
local factorytimer = 0
local factorymsg = ""
local factorymsgAlpha = 0
local factorymsgTimer = 0
-- Helper Upgrade
local helperX = 250
local helperY = 300
local helperspeed = 150
local helperdirection = 1
local helperstartX = 250
local helperdistance = 50
local helpercost = 1000
local helper = 0
-- Message Effects
local messageY = 250
local messageAlpha = 0
local messagetimer = 0
local showmsg = false
-- Click and Cookie
local click = 0
local cookierotation = 0
local cookiescale = 1
local cookiepop = 0
-- Autoclick
local autoclicker = 0
local autoclickercost = 50
local autoclickerpower = 1
local autoclickertimer = 0
-- Powerclicker
local power = 0
local powercost = 300
local powercooldown = 0
local powertimer = 0
local poweractive = false

function love.load() --------------------------------------------------
  -- Art
  cookiemain = love.graphics.newImage("sprites/main_cookie_transparent.png")
  autoclickershop = love.graphics.newImage("sprites/autoclicker_shop.png")
  boostershop = love.graphics.newImage("sprites/booster_shop.png")
  helpershop = love.graphics.newImage("sprites/helper_shop.png")
  helpermain = love.graphics.newImage("sprites/helper_character.png")
  background = love.graphics.newImage("sprites/background.jpeg")
  factorymain = love.graphics.newImage("sprites/factory.png")
  factoryshop = love.graphics.newImage("sprites/factory_ui.png")
  holdclicker = love.graphics.newImage("sprites/hold_clicker_ui.png")
  love.window.setMode(800, 600)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
  smallfont1 = love.graphics.newFont("PressStart2P-Regular.ttf", 8)
  -- Sounds
  clicksound = love.audio.newSource("sfx/click.wav", "static")
  purchased = love.audio.newSource("sfx/purchased.wav", "static")
  backmusic = love.audio.newSource("sfx/backgroundmusic.mp3", "stream")
  backmusic:setLooping(true)
  backmusic:setVolume(0.3)
  backmusic:play()
end

function love.draw() -------------------------------------------------
  -- Background
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(background, 0, 0, 0, 800/background:getWidth(), 600/background:getHeight())
  -- Factory
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(factoryshop, 20, 135, 0, 0.28, 0.28)
  love.graphics.setFont(smallfont1)
  love.graphics.setColor(0, 0, 0)
  if factory < 3 then
    love.graphics.print("Cost: " .. factorycost, 20, 115)
  else
    love.graphics.print("MAX", 20, 115)
  end
  -- PowerClicker
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(boostershop, 560, 135, 0, 0.28, 0.28)
  love.graphics.setColor(0, 0, 0)
  love.graphics.print("Booster", 655, 157)
  if power == 1 then
    love.graphics.print("Equipped", 655, 185)
  else
    love.graphics.print("Cost: " .. powercost, 655, 185)
  end
  -- PowerClicker Cooldown effect
  if power == 1 and powertimer > 0 then
    love.graphics.setColor(0, 0, 0, 0.45)
    love.graphics.rectangle("fill", 560, 135, 187, 102)
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(math.ceil(powertimer), 560, 177, 187, "center")
  end
  -- AutoClicker
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(autoclickershop, 560, 250, 0, 0.28, 0.28)
  love.graphics.setColor(0, 0, 0)
  love.graphics.print("AutoClicker", 647, 272)
  love.graphics.print("Cost: " .. autoclickercost, 655, 300)
  -- Clicks Score
  love.graphics.setColor(0, 0, 0)
  love.graphics.setFont(smallfont)
  love.graphics.print("Clicks:" .. click, 280, 100)
  -- Spawned Factory
  love.graphics.setColor(1, 1, 1)
  for i = 1, factory do
    local factoryX = 0 + ((i - 1) % 3) * 80
    local factoryY = 300 + math.floor((i - 1) / 3) * 80
    love.graphics.draw(factorymain, factoryX, factoryY, 0, 0.12, 0.12)
  end
  -- Cookie
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(cookiemain, 400, 300, cookierotation, (1/5) * cookiescale, (1/5) * cookiescale, cookiemain:getWidth()/2, cookiemain:getHeight()/2)
 -- Click Msg
  if showmsg then
    love.graphics.setColor(1, 1, 1, messageAlpha)
    love.graphics.setFont(smallfont)
    love.graphics.print("+1", 390, messageY)
  end
  -- Factory Message
  if factorymsgTimer > 0 then
    love.graphics.setColor(1, 1, 1, factorymsgAlpha)
    love.graphics.setFont(smallfont)
    love.graphics.printf(factorymsg, 200, 530, 400, "center")
  end
  -- Helper
  if helper == 1 then
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(helpermain, helperX - 20, helperY - 20, 0, 0.12, 0.12)
  end
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(helpershop, 560, 365, 0, 0.28, 0.28)
  love.graphics.setColor(0, 0, 0)
  love.graphics.setFont(smallfont1)
  love.graphics.print("Helper", 655, 387)
  if helper == 1 then
    love.graphics.print("Equipped", 655, 415)
  else
    love.graphics.print("Cost:" .. helpercost, 655, 415)
  end
end

function love.mousepressed(x, y, button) --------------------------
  -- Factory
  if x >= 20 and x <= 207 and y >= 135 and y <= 237 and button == 1 then
    if factory < 3 then
      if click >= factorycost then
        click = click - factorycost
        factory = factory + 1
        factorycost = factorycost * 3
        purchased:stop()
        purchased:play()
      else
        factorymsg = "Need " .. factorycost .. " clicks to purchase!"
        factorymsgAlpha = 1
        factorymsgTimer = 2
      end
    end
  end
  -- Helper
  if x >= 560 and x <= 747 and y >= 365 and y <= 467 and button == 1 then
    if helper == 0 then
      if click >= helpercost then
        click = click - helpercost
        helper = 1
        purchased:stop()
        purchased:play()
      else
        factorymsg = "Need " .. helpercost .. " clicks to purchase!"
        factorymsgAlpha = 1
        factorymsgTimer = 2
      end
    end
  end
  -- Power Clicker
  if x >= 560 and x <= 747 and y >= 135 and y <= 237 and button == 1 then
    if power == 0 then
      if click >= powercost then
        click = click - powercost
        power = 1
        purchased:stop()
        purchased:play()
      else
        factorymsg = "Need " .. powercost .. " clicks to purchase!"
        factorymsgAlpha = 1
        factorymsgTimer = 2
      end
    elseif power == 1 and powertimer <= 0 then
      click = click + 30
      powertimer = 10
    end
  end
  -- Autoclicker
  if x >= 560 and x <= 747 and y >= 250 and y <= 352 and button == 1 then
    if click >= autoclickercost then
      click = click - autoclickercost
      autoclicker = autoclicker + 1
      autoclickercost = math.floor(autoclickercost * 2)
      purchased:stop()
      purchased:play()
    else
      factorymsg = "Need " .. autoclickercost .. " clicks to purchase!"
      factorymsgAlpha = 1
      factorymsgTimer = 2
    end
  end
  -- Clicking System
  local distance = math.sqrt((x - 400)^2 + (y - 300)^2)
  if distance <= 100 and button == 1 then
    click = click + 1
    clicksound:stop()
    clicksound:play()
    cookiepop = 0.15
    messageY = 250
    messageAlpha = 1
    messagetimer = 0
    showmsg = true
  end
end

function love.update(dt) -----------------------------------------
  -- Factory
  factorytimer = factorytimer + dt
  while factorytimer >= 1 do
    click = click + factory * 100
    factorytimer = factorytimer - 1
  end
  -- Factory Message
  if factorymsgTimer > 0 then
    factorymsgTimer = factorymsgTimer - dt
    factorymsgAlpha = math.max(0, factorymsgTimer / 2)
  end
  -- Cookie Click Effect
  if cookiepop > 0 then
    cookiepop = math.max(0, cookiepop - dt)
    cookiescale = 1 + cookiepop * 2
  else
    cookiescale = 1
  end
  -- Helper Move
  if helper == 1 then
    helperX = helperX + helperspeed * helperdirection * dt
    if helperX >= helperstartX + helperdistance then
      helperdirection = -1
      click = click + 10
    elseif helperX <= helperstartX then
      helperdirection = 1
    end
  end
  -- Powr Clicker
  if powertimer > 0 then
    powertimer = math.max(0, powertimer - dt)
  end
  -- Auto Clicker
  autoclickertimer = autoclickertimer + dt
  if autoclickertimer >= 1 then
    click = click + autoclicker
    autoclickertimer = 0
  end
  -- Auto Clicker Msg
  if showmsg then
    messageY = messageY - 50 * dt
    messagetimer = messagetimer + dt
    messageAlpha = 1 - messagetimer
    if messagetimer >= 1 then
      showmsg = false
    end
  end
  -- Cookie
  cookierotation = cookierotation + 0.08 * dt
end
