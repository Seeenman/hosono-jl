# InputOutput.jl
module InputOutput

function read_single_parameter(
        params::Dict, unit::String, 
        paramater_type::DataType,
        parameter_name::String
        )::paramater_type
    param_val = params[unit][parameter_name]
    println("$unit parameter $parameter_name -> $param_val")
    return param_val
end

end # end module io