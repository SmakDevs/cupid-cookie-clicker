
-- Helper Upgrade
local helperX = 397
local helperY = 300
local helperspeed = 150
local helperdirection = -1
local helperstartX = 400
local helperdistance = 30
local helpercost = 10
local helper = 0
-- Message Effects
local messageY = 250
local messageAlpha = 0
local messagetimer = 0
local showmsg = false
-- Click and Upgrades
local click = 0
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
  love.window.setMode(800, 600)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
  smallfont1 = love.graphics.newFont("PressStart2P-Regular.ttf", 12)

end

function love.draw() -------------------------------------------------
  -- PowerClicker
  love.graphics.setColor(0, 0.5, 1)
  love.graphics.rectangle("fill", 600, 350, 150, 70)
  love.graphics.setFont(smallfont1)
  love.graphics.setColor(0, 0, 0)
  love.graphics.print("Booster", 605, 355)
  if power == 1 then
    love.graphics.print("Equipped", 605, 385)
  else
    love.graphics.print("Cost: " .. powercost, 605, 385)
  end
  -- PowerClicker Cooldown effect
  if power == 1 and powertimer > 0 then
    love.graphics.setColor(0, 0, 0, 0.65)
    love.graphics.rectangle("fill", 600, 350, 150, 70)
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(math.ceil(powertimer), 600, 375, 150, "center")
  end
  -- AutoClicker
  love.graphics.setFont(smallfont1)
  love.graphics.setColor(0, 1, 0)
  love.graphics.rectangle("fill", 600, 250, 150, 70)
  love.graphics.setColor(0, 0, 0)
  love.graphics.print("AutoClicker", 605, 255)
  love.graphics.print("Cost: " .. autoclickercost, 605, 285)
  -- Clicks Score
  love.graphics.setColor(1, 1, 1)
  love.graphics.setFont(smallfont)
  love.graphics.print("Clicks:" .. click, 300, 100)
  -- Cookie
  love.graphics.setColor(1, 0, 0)
  love.graphics.circle("fill", 400, 300, 100)
 -- Click Msg
  if showmsg then
    love.graphics.setColor(1, 1, 1, messageAlpha)
    love.graphics.setFont(smallfont)
    love.graphics.print("+1", 390, messageY)
  end
  -- Helper
  if helper == 1 then
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", helperX, helperY, 25, 25)
  end
  love.graphics.setColor(1, 0.7, 0)
  love.graphics.setFont(smallfont1)
  love.graphics.rectangle("fill", 600, 150, 150, 70)
  love.graphics.setColor(0, 0, 0)
  love.graphics.print("Helper", 605, 155)
  if helper == 1 then
    love.graphics.print("Equipped", 605, 185)
  else
    love.graphics.print("Cost: " .. helpercost, 605, 185)
  end
end

function love.mousepressed(x, y, button) --------------------------
  -- Helper
    if x >= 600 and x <= 750 and y >= 150 and y <= 220 and button == 1 then
      if click >= helpercost and helper == 0 then
        click = click - helpercost
        helper = 1
      end
    end
  -- Power Clicker
  if x >= 600 and x <= 750 and y >= 350 and y <= 420 and button == 1 then
    if click >= powercost and power == 0 then
      click = click - powercost
      power = 1
    elseif power == 1 and powertimer <= 0 then
      click = click + 30
      powertimer = 10
    end
  end
  -- Autoclicker
  if x >= 600 and x <= 750 and y >= 250 and y <= 320 and button == 1 then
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
    messageY = 250
    messageAlpha = 1
    messagetimer = 0
    showmsg = true
  end
end

function love.update(dt) -----------------------------------------
  -- Helper Move
  if helper == 1 then
    helperX = helperX + helperspeed * helperdirection * dt
    if helperX <= helperstartX - helperdistance then
      helperdirection = 1
      click = click + 10
    elseif helperX >= helperstartX then
      helperdirection = -1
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
end
