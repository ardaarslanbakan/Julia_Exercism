function isperfect(n)
    factors = []
    for i in 1: floor(n/2)
        if n % i == 0
            push!(factors, i)
        end
    end
    if n>1
        if n == sum(factors)
            return true
        else
            return false
        end
    else 
        throw(DomainError(n,"Not a positive integer"))
    end
end

function isabundant(n)
    factors = []
    for i in 1:floor(n/2)
        if n % i == 0
            push!(factors, i)
        end
    end
    
    if n>1
        if n < sum(factors)
            return true
        else
            return false
        end
    else
        throw(DomainError(n,"Not a positive integer"))
    end

end

function isdeficient(n)
    factors = []
    for i in 1:floor(n/2)
        if n % i == 0
            push!(factors, i)
        end
    end
    
    if n>1
        if n > sum(factors)
            return true
        else
            return false
        end
    elseif n == 1
        return true
    else
        throw(DomainError(n,"Not a positive integer"))
    end

end
