return {
    "seblyng/roslyn.nvim",
    ---@module 'roslyn.config'
    ---@type RoslynNvimConfig
    opts = {
        filewatching = true,
        broad_search = true,
        lock_target = false,
        config = {
            settings = {
                ["csharp|inlay_hints"] = {
                    dotnet_enable_inlay_hints_for_parameters = true,
                    dotnet_enable_inlay_hints_for_literal_parameters = true,
                    dotnet_enable_inlay_hints_for_object_creation_parameters = true,
                    dotnet_enable_inlay_hints_for_other_parameters = true,
                    dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = false,
                    dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = false,
                    dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = false,
                },
            },
        },
    },
}
