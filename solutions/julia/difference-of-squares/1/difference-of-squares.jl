"Square the sum of the first `n` positive integers"
function square_of_sum(n)
    sum_square = 0
    for i in 1:n
       sum_square = sum_square + i
    end
    sum_square = sum_square ^ 2
    return sum_square
end

"Sum the squares of the first `n` positive integers"
function sum_of_squares(n)
        sum = 0
        for i in 1:n
            sum = sum + i^2
        end
    return sum
            
end

"Subtract the sum of squares from square of the sum of the first `n` positive ints"
function difference(n)
    return square_of_sum(n) - sum_of_squares(n)

end
