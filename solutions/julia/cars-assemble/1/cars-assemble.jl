function success_rate(speed)
    if speed == 0
        return 0
    elseif speed < 5
        return 1
    elseif speed < 9
        return 0.9
    elseif speed == 9
        return 0.8
    elseif speed == 10
        return 0.77
    end
end

function production_rate_per_hour(speed)
    value = (221 * speed) * success_rate(speed)
    return value
    
end

function working_items_per_minute(speed)
    value = production_rate_per_hour(speed) / 60 
    return floor(Int, value)
    
end
