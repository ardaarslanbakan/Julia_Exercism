function raindrops(number)
    result = string()
    if number % 3 == 0
        result = "Pling"
    end

    if number % 5 == 0
        result = result * "Plang"
    end

    if number % 7 == 0
        result = result * "Plong"
    end

    if number % 3 != 0 && number % 5 != 0 && number % 7 != 0
        result = string(number)
    end

    return result
end
