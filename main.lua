local love=require("love")
local enemy=require("Enemy")
local button=require("Button")

math.randomseed(os.time())

local game={
    difficulty=1,
    state={
        menu=true,
        running=false,
        paused=false,
        ended=false  },
    points=0,
    --levels={5,10,50,20,25,30}
}
local player={
    radius=20,
    x=30,
    y=30
}

local buttons={
    menu_state={},
    ended_state={}
}

local enemies={}

local fonts={
    medium={
        font=love.graphics.newFont(16),
        size=16
    },
    large={
        font=love.graphics.newFont(24),
        size=24
    },
    massive={
        font=love.graphics.newFont(60),
        size=60
    }
}

local function changeMenuState(state)
    game.state["menu"]=(state=="menu")
    game.state["running"]=(state=="running")
    game.state["paused"]=(state=="paused")
    game.state["ended"]=(state=="ended")
end

local function startNewGame()
    changeMenuState("running")
    game.points=0
    enemies={enemy(1)}
end

function love.load()
    love.window.setTitle("Save the ball")
    love.mouse.setVisible(false)
    buttons.menu_state.play_game=button("Play Game",startNewGame,nil,110,40)
    buttons.menu_state.settings=button("Settings",nil,nil,110,40)
    buttons.menu_state.exit_game=button("Exit Game",love.event.quit,nil,110,40)

    buttons.ended_state.replay_game=button("Replay",startNewGame,nil,110,40)
    buttons.ended_state.menu=button("Menu",changeMenuState,"menu",110,40)
    buttons.ended_state.exit_game=button("Exit",love.event.quit,nil,110,40)
end


function love.update(dt)
    player.x,player.y=love.mouse.getPosition()
    if game.state["running"] then
        for i=1,#enemies,1 do
            if not enemies[i]:checkTouched(player.x,player.y,player.radius) then
                enemies[i]:move(player.x,player.y)
                if math.floor(game.points)%5==0 and #enemies~=10 then
                    table.insert(enemies,1,enemy(game.difficulty*(i+1)))
                    game.points=game.points+1
                 end
            else
                changeMenuState("ended")
            end
        end
        game.points=game.points+dt
    end
end

function love.draw()
    love.graphics.setFont(fonts.medium.font)
    love.graphics.printf("FPS:" .. love.timer.getFPS(),
    fonts.medium.font,
    10,
    love.graphics.getHeight()-30,
    love.graphics.getWidth())

    if game.state["running"] then
        love.graphics.setColor(0,1,0)
        love.graphics.printf(math.floor(game.points),fonts.large.font,0,10,love.graphics.getWidth(),"center")
        love.graphics.setColor(1,1,1)
        for i=1,#enemies,1 do
        enemies[i]:draw()    
        end
        love.graphics.circle("fill",player.x,player.y,player.radius) 
        elseif game.state["menu"] then
            buttons.menu_state.play_game:draw(10,20,11,15)
            buttons.menu_state.settings:draw(10,70,11,15)
            buttons.menu_state.exit_game:draw(10,120,11,15)
        elseif game.state["ended"] then
            love.graphics.setFont(fonts.large.font)
            buttons.ended_state.replay_game:draw(love.graphics.getWidth()/2.25,love.graphics.getHeight()/1.8,11,6)
            buttons.ended_state.menu:draw(love.graphics.getWidth()/2.25,love.graphics.getHeight()/1.53,20,6)
            buttons.ended_state.exit_game:draw(love.graphics.getWidth()/2.25,love.graphics.getHeight()/1.33,30,6)

            love.graphics.printf(math.floor(game.points),fonts.massive.font,0,love.graphics.getHeight()/2-fonts.massive.size,love.graphics.getWidth(),"center")
    end
    if not game.state["running"] then
        love.graphics.circle("fill",player.x,player.y,player.radius/2)
    end
end

function love.mousepressed(x,y,button,istouch,pressed)
    if not game.state["running"] then
        if button==1 then
            if game.state["menu"] then
                for index in pairs(buttons.menu_state) do
                    buttons.menu_state[index]:checkPressed(x,y,player.radius)
                end
            elseif game.state["ended"] then
                for index in pairs(buttons.ended_state) do
                    buttons.ended_state[index]:checkPressed(x,y,player.radius)
                end
            end
        end
    end
end