/// IMPORT

if (!Paused && !Won)
{
    if (input_check(UnknownEnum.Value_3))
        block_matching_inputs(UnknownEnum.Value_3);
    
    if (input_check(UnknownEnum.Value_5))
        block_matching_inputs(UnknownEnum.Value_5);
    
    if (input_check(UnknownEnum.Value_2))
        block_matching_inputs(UnknownEnum.Value_2);
    
    if (input_check(UnknownEnum.Value_4))
        block_matching_inputs(UnknownEnum.Value_4);
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_3,
    Value_4,
    Value_5
}