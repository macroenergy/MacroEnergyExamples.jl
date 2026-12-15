# MacroEnergyExamples.jl
Example multi-sector energy systems for Macro (MacroEnergy.jl)

## Running an example

For a Monolithic case, use `run.jl` for MacroEnergy's default HiGHS solver or
`run_gurobi.jl` for Gurobi. To use a Gurobi runner, add `Gurobi` to your active
Julia project and make sure your Gurobi license is available.

For Benders decomposition, set `"SolutionAlgorithm": "Benders"` in the example's
`settings/case_settings.json`. If the file is missing, create it with
`{"SolutionAlgorithm": "Benders"}`. The multistage electricity example already
selects Benders. Use `run_benders.jl` for HiGHS or `run_benders_gurobi.jl` for
Gurobi. Restore the previous solution algorithm setting to switch back to the
original configuration.
