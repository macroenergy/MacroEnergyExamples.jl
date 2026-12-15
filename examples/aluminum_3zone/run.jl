using MacroEnergy

(case, solution) = run_case(@__DIR__;
    optimizer_attributes=("solver" => "ipm", "run_crossover" => "off", "ipm_optimality_tolerance" => 1e-3)
);
