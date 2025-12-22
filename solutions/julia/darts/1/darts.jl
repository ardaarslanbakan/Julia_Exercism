function score(x, y)
    distance = hypot(x,y)
    if distance > 10 
        return 0
    elseif distance > 5 
        return 1
    elseif distance > 1 
        return 5
    else
        return 10
    end
end
