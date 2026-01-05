function message(msg)
    text_cleaned = split(msg)
    popfirst!(text_cleaned)
    text_cleaned_final = join(text_cleaned, " ")
    text_cleaned_final = strip(text_cleaned_final)
    return text_cleaned_final
end

function log_level(msg)
    returned = split(msg)
    returned = returned[1]
    returned = replace(returned, "[" => "")
    returned = replace(returned, "]" => "")
    returned = replace(returned, ":" => "")
    returned = lowercase(returned)
    return returned

end

function reformat(msg)
    returned = string(message(msg), ' ', '(' * log_level(msg) * ')')
    return returned

end
