function makeBeep(frequency, duration)
 local sampleRate = 44100
   local soundData = love.sound.newSoundData(
     math.floor(sampleRate * duration),
     sampleRate,
     16,
     1
   )

 for i = 0, soundData:getSampleCount() - 1 do
     local t = i / sampleRate
     local sample = math.sin(2 * math.pi * frequency * t)
     soundData:setSample(i, sample * 0.3)
   end

   return love.audio.newSource(soundData, "static")
  end

function love.load()
  love.window.setMode(800,600)
  love.window.setTitle("RETRO PADDLE")
  winningScore = 5
  gameOver = false
  winner = ""
  gameState = "menu"
  paused = false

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
    height = 100,
    speed = 230,
    reaction = 0.15,
  }

  computer.reactionTimer = 0
  computer.targetY = 300


  player.score = 0
  computer.score = 0

ball = {
  x = 400,
  y = 300,
  size = 15,
  speedX = 300,
  speedY = 200,
  }

  ballTrail = {}
  trailTimer = 0

 titleFont = love.graphics.newFont("PressStart2P-Regular (1).ttf", 30)
 uiFont = love.graphics.newFont("PressStart2P-Regular (1).ttf", 15)
 smallFont = love.graphics.newFont("PressStart2P-Regular (1).ttf", 10)


  paddleSound = makeBeep (600,0.08)
  wallSound = makeBeep (350, 0.08)
  scoreSound = makeBeep (800,0.2)

end

function love.update(dt)

  if gameState ~= "playing" or paused then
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

computer.reactionTimer = computer.reactionTimer - dt

if computer.reactionTimer <= 0 then

    computer.reactionTimer = 0.25

    if ball.speedX > 0 then
        local timeToReach = (computer.x - ball.x) / ball.speedX

        computer.targetY = ball.y + ball.size / 2 + ball.speedY * timeToReach

        computer.targetY = computer.targetY + love.math.random(-150, 150)
    else
        computer.targetY = 300
    end

end

local computerCentre = computer.y + computer.height / 2
local difference = computer.targetY - computerCentre

if math.abs(difference) > 35 then
    local direction = difference / math.abs(difference)
    computer.y = computer.y + direction * computer.speed * dt
end

computer.y = math.max(0, math.min(600 - computer.height, computer.y))

  ball.x = ball.x + ball.speedX * dt
  ball.y = ball.y + ball.speedY * dt

  trailTimer = trailTimer + dt

  if trailTimer >= 0.25 then
    trailTimer = 0

    table.insert(ballTrail, {
        x = ball.x + ball.size / 2,
        y = ball.y + ball.size / 2
      })

    if #ballTrail > 15 then
      table.remove(ballTrail, 1)
    end
  end

  if ball.x + ball.size < 0  then
    computer.score = computer.score + 1
    ball.x = 400
    ball.y = 300
    ball.speedX = -300
    ball.speedY = love.math.random(-200,200) 
    ballTrail = {} 
    trailTimer = 0

    scoreSound:stop()
    scoreSound:play()
  end

  if ball.x > 800 then
    player.score = player.score + 1
    ball.x = 400
    ball.y = 300
    ball.speedX = 300
    ball.speedY = love.math.random(-200,200)
    ballTrail = {}
    trailTimer = 0

    scoreSound:stop()
    scoreSound:play()
  end

if player.score >= winningScore then
    gameOver = true
    gameState = "gameover"
    winner = "YOU WIN!"
  end

  if computer.score >= winningScore then
    gameOver = true
    gameState = "gameover"
    winner = "COMPUTER WINS!"
  end



  if ball.y <=0 or ball.y >= 600 - ball.size then
    ball.speedY = -ball.speedY
    wallSound:stop()
    wallSound:play()
  end

if ball.speedX < 0 and
   ball.x <= player.x + player.width and
   ball.x + ball.size >= player.x and
   ball.y + ball.size >= player.y and
   ball.y <= player.y + player.height then

    ball.x = player.x + player.width

    local hitPosition = (ball.y + ball.size / 2) - (player.y + player.height / 2)
    local normalizedHit = hitPosition / (player.height / 2)

    ball.speedX = math.abs(ball.speedX)
    ball.speedY = normalizedHit * 350

    paddleSound:stop()
    paddleSound:play()
end

if ball.speedX > 0 and
   ball.x + ball.size >= computer.x and
   ball.x <= computer.x + computer.width and
   ball.y + ball.size >= computer.y and
   ball.y <= computer.y + computer.height then

    ball.x = computer.x - ball.size

    local hitPosition = (ball.y + ball.size / 2) - (computer.y + computer.height / 2)
    local normalizedHit = hitPosition / (computer.height / 2)

    ball.speedX = -math.abs(ball.speedX)
    ball.speedY = normalizedHit * 350

    paddleSound:stop()
    paddleSound:play()
end
end

function love.keypressed(key)

if key == "return" and gameState == "menu" then
    gameState = "playing"
  end

    if key == "r" and gameState == "gameover" then

        player.score = 0
        computer.score = 0

        ball.x = 400
        ball.y = 300

        ball.speedX = 300
        ball.speedY = 200

        player.y = 250
        computer.y = 250

        gameState = "playing"
        gameOver = false
        winner = ""
        paused = false
    end

  if key == "space" and gameState == "playing" then
    paused = not paused
  end

end

  function love.draw()
    love.graphics.clear(0.025, 0.035, 0.07)
    love.graphics.setColor(1, 1, 1)

    if gameState == "menu" then
    
--main title 
    love.graphics.setFont(titleFont)
    love.graphics.setColor(0.690, 0.149, 1.0, 1)
    love.graphics.printf("RETRO PADDLE", 0, 200, 800, "center")

-- accent lines
    love.graphics.setColor(1, 0.65, 0)
    love.graphics.rectangle("fill", 250, 245, 300, 3)

--start game panel 
    love.graphics.setColor(0.1,0.12,0.2) 
    love.graphics.rectangle("fill", 200, 290, 400, 85) 

    love.graphics.setColor(1, 1, 1) 
    love.graphics.setFont(uiFont) 
    love.graphics.printf("PRESS ENTER TO PLAY", 200, 325, 400, "center")

-- controls
    love.graphics.setFont(smallFont)
    love.graphics.setColor(0.65, 0.65, 0.75) 
    love.graphics.printf("W / S - MOVE", 0, 440 , 800, "center") 
    love.graphics.printf("SPACE - PAUSE", 0, 470, 800, "center")

    return 
  end 

   love.graphics.setFont(uiFont)
   love.graphics.setColor(1,1,1)
   love.graphics.print(player.score, 300, 100)
   love.graphics.print(computer.score, 500, 100)

   love.graphics.setFont(titleFont)
   love.graphics.printf("RETRO PADDLE", 15, 50, 800, "center")

   love.graphics.setColor(1, 1, 1, 1)
  for y = 0, 600, 25 do
    love.graphics.rectangle("fill", 398, y, 4, 12)
  end

   for i, point in ipairs(ballTrail) do
    local alpha = i / #ballTrail

    love.graphics.setColor(0.1, 0.7, 1, alpha * 0.4)
    love.graphics.circle("fill", point.x, point.y, 4)
  end

  love.graphics.setColor(0.690, 0.149, 1.0, 1)
  love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)

  love.graphics.setColor(1, 0.647, 0, 1)
  love.graphics.rectangle("fill", computer.x, computer.y, computer.width, computer.height)

  
  love.graphics.setColor(0.2, 0.9, 1)
  love.graphics.circle("fill",
    ball.x + ball.size / 2,
    ball.y + ball.size / 2,
    ball.size / 2
  )

    if paused and gameState == "playing" then
        love.graphics.printf("PAUSED", 0, 250, 800, "center")
        love.graphics.printf("PRESS SPACE TO RESUME", 0, 300, 800, "center")
    end

    if gameState == "gameover" then
        love.graphics.printf(winner, 0, 250, 800, "center")
        love.graphics.printf("PRESS R TO RESTART", 0, 300, 800, "center")
    end
end
