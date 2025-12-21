function can_do_fast_attack(knight_awake)
    !(knight_awake && true)
end

function can_spy(knight_awake, archer_awake, prisoner_awake)
    knight_awake || archer_awake || prisoner_awake
end

function can_signal_prisoner(archer_awake, prisoner_awake)
    if archer_awake == true
        false
    elseif prisoner_awake == true
        true
    else
        false
    end
end

function can_free_prisoner(knight_awake, archer_awake, prisoner_awake, dog_present)
    if (dog_present == true && archer_awake == false) || (dog_present == false && archer_awake == false && knight_awake == false && prisoner_awake == true)
        true
    else
        false
    end
        
end
