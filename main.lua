function love.load()
  love.window.setMode(800,600)
  love.window.setTitle("Mini Pong")

  player = { 
    x = 30,
    y = 250,
    width = 15, 
    height = 100, 
    speed = 300
  } 

  computer = { 
    x = 755, 
    y = 250,
    width = 15, 
    height = 100
  }
end 

function love.update(dt)
  
  if love.keyboard.isDown("w") then 
    player.y = player.y - player.speed * dt 
  end 

  if love.keyboard.isDown("s") then 
    player.y = player.y + player.speed *(dt)
  end
end 
  function love.draw()
    love.graphics.clear(0.05, 0.05, 0.08)
    love.graphics.setColor(1,1,1)
    love.graphics.printf("MINI PONG", 0, 50, 800, "center")

    love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)
    love.graphics.rectangle("fill", computer.x, computer.y, computer.width, computer.height)

  end 
  