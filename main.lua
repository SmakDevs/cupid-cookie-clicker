-- Factory
local factory = 0
local factorycost = 10
local factorytimer = 0
-- Helper Upgrade
local helperX = 250
local helperY = 300
local helperspeed = 150
local helperdirection = 1
local helperstartX = 250
local helperdistance = 50
local helpercost = 10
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
-- Autoclicker
local autoclicker = 0
local autoclickercost = 10
local autoclickerpower = 1
local autoclickertimer = 0
-- Powerclicker
local power = 0
local powercost = 10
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
  love.window.setMode(800, 600)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
  smallfont1 = love.graphics.newFont("PressStart2P-Regular.ttf", 8)
end

function love.draw() -------------------------------------------------
  -- Background
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(background, 0, 0, 0, 800/background:getWidth(), 600/background:getHeight())
  -- PowerClicker
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(boostershop, 560, 135, 0, 0.28, 0.28)
  love.graphics.setFont(smallfont1)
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
  -- Cookie
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(cookiemain, 400, 300, cookierotation, (1/5) * cookiescale, (1/5) * cookiescale, cookiemain:getWidth()/2, cookiemain:getHeight()/2)
 -- Click Msg
  if showmsg then
    love.graphics.setColor(1, 1, 1, messageAlpha)
    love.graphics.setFont(smallfont)
    love.graphics.print("+1", 390, messageY)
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
    love.graphics.print("Cost: " .. helpercost, 655, 415)
  end
end

function love.mousepressed(x, y, button) --------------------------
  -- Helper
    if x >= 560 and x <= 747 and y >= 365 and y <= 467 and button == 1 then
      if click >= helpercost and helper == 0 then
        click = click - helpercost
        helper = 1
      end
    end
  -- Power Clicker
  if x >= 560 and x <= 747 and y >= 135 and y <= 237 and button == 1 then
    if click >= powercost and power == 0 then
      click = click - powercost
      power = 1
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
    end
  end
  -- Clicking System
  local distance = math.sqrt((x - 400)^2 + (y - 300)^2)
  if distance <= 100 and button == 1 then
    click = click + 1
    cookiepop = 0.15
    messageY = 250
    messageAlpha = 1
    messagetimer = 0
    showmsg = true
  end
end

function love.update(dt) -----------------------------------------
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
