local click = 0

function love.load()
  love.window.setMode(800, 600)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
end

function love.draw()
  love.graphics.setColor(1, 1, 1)
  love.graphics.setFont(smallfont)
  love.graphics.print("Clicks:" .. click, 300, 100)
  love.graphics.setColor(1, 0, 0)
  love.graphics.circle("fill", 400, 300, 100)
end

function love.mousepressed(x, y, button)
  if x >= 300 and x <= 500 and y >= 200 and y <= 400 and button == 1 then
    click = click + 1
    print("Button Pressed")
  end
end

