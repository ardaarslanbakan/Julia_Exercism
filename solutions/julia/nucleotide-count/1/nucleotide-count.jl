"""
    count_nucleotides(strand)

The count of each nucleotide within `strand` as a dictionary.

Invalid strands raise a `DomainError`.

"""
function count_nucleotides(strand)
    for ch in strand
        if ch != 'A' && ch != 'C' && ch != 'G' && ch != 'T'
            throw(DomainError(ch,"This is a not valid nucleotide"))
        end
    end
    
    counted = Dict('A'=>0, 'C'=>0, 'G'=>0, 'T'=>0)
    counted['A']=count('A', strand)
    counted['C']=count('C', strand) 
    counted['G']=count('G', strand) 
    counted['T']=count('T', strand) 
    return counted

    
end
