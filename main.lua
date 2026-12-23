function love.load()
  love.window.setMode(800,600)
  love.window.setTitle("Mini Pong")

  player = { 
    x = 30,
    y = 250,
    width = 15, 
    height = 100, 
    speed = 400
  } 

  computer = { 
    x = 755, 
    y = 250,
    width = 15, 
    height = 100
  }
ball = { 
  x = 400, 
  y = 300, 
  size = 15, 
  speedX = 300, 
  speedY = 200, 
  }
end 

function love.update(dt)
  
  if love.keyboard.isDown("w") then 
    player.y = player.y - player.speed * dt 
  end 

  if love.keyboard.isDown("s") then 
    player.y = player.y + player.speed *(dt)
  end

if computer.y + computer.height / 2 < ball.y then
    computer.y = computer.y + 250 * dt 
  end 

  if computer.y + computer.height / 2 > ball.y then 
    computer.y = computer.y -250 * dt 
  end  
  
  ball.x = ball.x + ball.speedX * dt 
  ball.y = ball.y + ball.speedY * dt
 

  if ball.y <=0 or ball.y >= 600 - ball.size then 
    ball.speedY = -ball.speedY
  end
if ball.x <= player.x + player.width and 
      ball.y + ball.size >= player.y and 
      ball.y <= player.y + player.height then 

      ball.speedX = -ball.speedX
  end

if ball.x + ball.size >= computer.x and 
    ball.y + ball.size >= computer.y and 
    ball.y <= computer.y + computer.height then

    ball.speedX = -ball.speedX
  end 
  
end 

  function love.draw()
    love.graphics.clear(0.05, 0.05, 0.08)
    love.graphics.setColor(1,1,1)
    love.graphics.printf("MINI PONG", 0, 50, 800, "center")

    love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)
    love.graphics.rectangle("fill", computer.x, computer.y, computer.width, computer.height)

  love.graphics.rectangle("fill", ball.x, ball.y, ball.size, ball.size)

  end 
  