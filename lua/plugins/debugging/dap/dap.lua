return {
    "mfussenegger/nvim-dap",
    keys = {
        "<leader>b",
        "<F5>",
        "<F10>",
        "<F12>",
        "<S-F12>",
        "<S-F5>",
    },
    cmd = {
        "DapClearBreakpoints",
        "DapClearBreakpoints",
        "DapContinue",
        "DapDisconnect",
        "DapEval",
        "DapInstall",
        "DapNew",
        "DapPause",
        "DapRestartFrame",
        "DapSetLogLevel",
        "DapShowLog",
        "DapStepInto",
        "DapStepOut",
        "DapStepOver",
        "DapTerminate",
        "DapToggleBreakpoint",
        "DapToggleRepl",
        "DapUninstall"
    },
    config = function(_, _)
        require("core.utils").load_mappings("dap")

        local dap = require("dap")

        dap.adapters.codelldb = {
            type = "server",
            port = "${port}",
            executable = {
                command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
                args = { "--port", "${port}" },
            },
        }

        dap.configurations.cpp = {
            {
                name = "Launch",
                type = "codelldb",
                request = "launch",
                program = function()
                    return vim.fn.input(
                        "Executable: ",
                        vim.fn.getcwd() .. "/build/debug/",
                        "file"
                    )
                end,
                cwd = "${workspaceFolder}",
                stopOnEntry = false,
            },
        }

        dap.configurations.c = dap.configurations.cpp
    end
}
