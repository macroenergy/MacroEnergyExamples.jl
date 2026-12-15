using MacroEnergy

case_settings_path = joinpath(@__DIR__, "settings", "case_settings.json")
if !isfile(case_settings_path) || get(MacroEnergy.read_file(case_settings_path), :SolutionAlgorithm, nothing) != "Benders"
    error("Set \"SolutionAlgorithm\" to \"Benders\" in $case_settings_path before running this script.")
end

(case, solution) = run_case(@__DIR__;
    planning_optimizer_attributes=("solver" => "ipm", "run_crossover" => "off", "ipm_optimality_tolerance" => 1e-3),
    subproblem_optimizer_attributes=("solver" => "ipm", "run_crossover" => "on", "ipm_optimality_tolerance" => 1e-3)
);
