function love.load()
  love.window.setMode(800,600)
  love.window.setTitle("Mini Pong")
  winningScore = 5
  gameOver = false
  winner = ""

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

  player.score = 0 
  computer.score = 0
  
ball = { 
  x = 400, 
  y = 300, 
  size = 15, 
  speedX = 300, 
  speedY = 200, 
  }
end 

function love.update(dt)

  if gameOver then 
    return
  end
  
  if love.keyboard.isDown("w") then 
    player.y = player.y - player.speed * dt 
  end 

  if love.keyboard.isDown("s") then 
    player.y = player.y + player.speed *(dt)
  end

  if player.y <0 then 
    player.y = 0 
  end 

  if player.y + player.height > 600 then 
    player.y = 600 - player.height
  end 

if computer.y + computer.height / 2 < ball.y -40 then
    computer.y = computer.y + 180 * dt 
  end 

  if computer.y + computer.height / 2 > ball.y + 40 then 
    computer.y = computer.y -180 * dt 
  end  

  if computer.y < 0 then 
    computer.y = 0 
  end 

  if computer.y + computer.height > 600 then 
    computer.y = 600 - computer.height
  end 

  
  ball.x = ball.x + ball.speedX * dt 
  ball.y = ball.y + ball.speedY * dt

  if ball.x + ball.size < 0  then 
    computer.score = computer.score + 1 
    ball.x = 400
    ball.y = 300
    ball.speedX = -300
    ball.speedY = love.math.random(-200,200)
  end 

  if ball.x > 800 then
    player.score = player.score + 1 
    ball.x = 400
    ball.y = 300
    ball.speedX = 300
    ball.speedY = love.math.random(-200,200)
  end

if player.score >= winningScore then 
    gameOver = true
    winner = "YOU WIN!"
  end

  if computer.score >= winningScore then 
    gameOver = true 
    winner = "COMPUTER WINS!"
  end 

  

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

function love.keypressed(key)

    if key == "r" and gameOver then

        player.score = 0
        computer.score = 0

        ball.x = 400
        ball.y = 300

        ball.speedX = 300
        ball.speedY = 200

        player.y = 250
        computer.y = 250

        gameOver = false
        winner = ""

    end
end

  function love.draw()
    love.graphics.clear(0.05, 0.05, 0.08)
    love.graphics.setColor(1,1,1)
    love.graphics.print(player.score, 300, 100)
    love.graphics.print(computer.score, 500, 100)
    love.graphics.printf("MINI PONG", 0, 50, 800, "center")

    love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)
    love.graphics.rectangle("fill", computer.x, computer.y, computer.width, computer.height)

    love.graphics.rectangle("fill", ball.x, ball.y, ball.size, ball.size)

  if gameOver then 
    love.graphics.setColor(1,1,1)

    love.graphics.printf(winner, 0, 250, 800, "center")

    love.graphics.printf("PRESS R TO RESTART", 0, 200, 800, "center")
  end 
  
  end 
  