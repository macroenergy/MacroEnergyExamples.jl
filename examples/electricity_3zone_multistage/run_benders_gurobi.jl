using MacroEnergy
using Gurobi

case_settings_path = joinpath(@__DIR__, "settings", "case_settings.json")
if !isfile(case_settings_path) || get(MacroEnergy.read_file(case_settings_path), :SolutionAlgorithm, nothing) != "Benders"
    error("Set \"SolutionAlgorithm\" to \"Benders\" in $case_settings_path before running this script.")
end

(system, results) = run_case(@__DIR__;
    planning_optimizer=Gurobi.Optimizer,
    subproblem_optimizer=Gurobi.Optimizer,
    planning_optimizer_attributes=("Method" => 2, "Crossover" => 0, "BarConvTol" => 1e-3),
    subproblem_optimizer_attributes=("Method" => 2, "Crossover" => 1, "BarConvTol" => 1e-3));
