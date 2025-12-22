function collatz_steps(n)
    counter = 0
    if n <= 0
        throw(DomainError(n, "Input must be a positive integer"))
    end
    
    while n != 1
        if n % 2 == 0
            n = n/2
        else
            n = n*3 + 1
        end
        counter = counter + 1
    end

    return counter
end
