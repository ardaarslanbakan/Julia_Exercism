function time_to_mix_juice(juice)
    if juice == "Pure Strawberry Joy"
        return 0.5
    elseif juice == "Energizer"  || juice == "Green Garden"
        return 1.5
    elseif juice == "Tropical Island"
        return 3
    elseif juice == "All or Nothing"
        return 5
    else
        return 2.5
    end
end

function wedges_from_lime(size)
    if size == "small"
        return 6
    elseif size == "medium"
        return 8
    else
        return 10
    end

end

function limes_to_cut(needed, limes)
    cut_wedges = 0
    limes_count = 0
    for i in 1:length(limes)
        if cut_wedges >= needed
            break
        end
        cut_wedges = cut_wedges + wedges_from_lime(limes[i])
        limes_count = limes_count + 1
    end
    return limes_count
end

function order_times(orders)
    string_time = []
    for i in 1:length(orders)
        push!(string_time, time_to_mix_juice(orders[i]))
    end
    return string_time

end

function remaining_orders(time_left, orders)
    time_spent = 0.0
    counter    = 0

    for i in 1:length(orders)
        if time_spent < time_left
            time_spent += time_to_mix_juice(orders[i])
            counter += 1
        else
            break
        end
    end

    return orders[counter + 1:end]
end


