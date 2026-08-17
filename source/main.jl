# main.jl

using TOML

include(joinpath(@__DIR__, "InputOutput.jl"))
using .InputOutput

# get name of parameters toml file
if length(ARGS) > 0
    param_file = ARGS[1]
    println("Using parameter file $param_file")
else
    param_file = "parameters.toml"
    println("No parameter file specified, using $param_file")
end

# read simulation parameters from toml file into a dictionary
params = TOML.parsefile(joinpath(@__DIR__, param_file))

# numerics parameters
order          = InputOutput.read_single_parameter(params, "numerics", Int,     "order")
NGC            = InputOutput.read_single_parameter(params, "numerics", Int,     "NGC")
nStepMax       = InputOutput.read_single_parameter(params, "numerics", Int,     "nStepMax")
unsplit        = InputOutput.read_single_parameter(params, "numerics", Bool,    "unsplit")
riemannSolver  = InputOutput.read_single_parameter(params, "numerics", String,  "riemannSolver")
limiter        = InputOutput.read_single_parameter(params, "numerics", String,  "limiter")
cfl            = InputOutput.read_single_parameter(params, "numerics", Float64, "cfl")
tMax           = InputOutput.read_single_parameter(params, "numerics", Float64, "tMax")

# physics parameters
ndim           = InputOutput.read_single_parameter(params, "physics",  Int,     "ndim")
gamma          = InputOutput.read_single_parameter(params, "physics",  Float64, "gamma")
smallPressure  = InputOutput.read_single_parameter(params, "physics",  Float64, "smallPressure")

# io parameters
outputFreqStep = InputOutput.read_single_parameter(params, "io",       Int,     "outputFreqStep")
outputFreqTime = InputOutput.read_single_parameter(params, "io",       Float64, "outputFreqTime")
outputHDF5     = InputOutput.read_single_parameter(params, "io",       Bool,    "outputHDF5")
outputASCII    = InputOutput.read_single_parameter(params, "io",       Bool,    "outputASCII")

# grid parameters
Nx             = InputOutput.read_single_parameter(params, "grid",     Int,     "Nx")
Ny             = InputOutput.read_single_parameter(params, "grid",     Int,     "Ny")
Nz             = InputOutput.read_single_parameter(params, "grid",     Int,     "Nz")
xBeg           = InputOutput.read_single_parameter(params, "grid",     Float64, "xBeg")
xEnd           = InputOutput.read_single_parameter(params, "grid",     Float64, "xEnd")
yBeg           = InputOutput.read_single_parameter(params, "grid",     Float64, "yBeg")
yEnd           = InputOutput.read_single_parameter(params, "grid",     Float64, "yEnd")
zBeg           = InputOutput.read_single_parameter(params, "grid",     Float64, "zBeg")
zEnd           = InputOutput.read_single_parameter(params, "grid",     Float64, "zEnd")
