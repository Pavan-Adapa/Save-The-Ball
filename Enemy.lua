local love=require("love")

function Enemy(level)
    local dice=math.random(1,4)
    local _x,_y
    local _radius=20


    if dice==1 then
        _x=math.random(0,love.graphics.getWidth())
        _y=-_radius*4
    elseif dice==2 then
        _y=math.random(0,love.graphics.getHeight())
        _x=-_radius*4
    elseif dice==3 then
        _x=math.random(0,love.graphics.getWidth())
        _y=love.graphics.getHeight()+(_radius*4)
    else
        _y=math.random(0,love.graphics.getHeight())
        _x=love.graphics.getWidth()+(_radius*4)
    end
    return {
        level= level or 1,
        radius=_radius,
        x=_x,
        y=_y,
        move=function (self,player_x,player_y)
            if player_x-self.x>0 then
                self.x=self.x+self.level
            elseif player_x-self.x <0 then
                self.x=self.x-self.level
            end
            if player_y-self.y>0 then
                self.y=self.y+self.level
            elseif player_y-self.y <0 then
                self.y=self.y-self.level
            end
        end,
        draw=function (self)
            love.graphics.setColor(1,0.5,0.7)
            love.graphics.circle("fill",self.x,self.y,self.radius)
            love.graphics.setColor(1,1,1)
        end,
        checkTouched=function (self,player_x,player_y,cursor_radius)
            return math.sqrt((self.x-player_x)^2+(self.y-player_y)^2)<=cursor_radius*2
        end
    }
end


return Enemy