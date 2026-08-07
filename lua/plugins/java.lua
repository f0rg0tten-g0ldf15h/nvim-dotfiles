return {
    {
        "mfussenegger/nvim-jdtls",
        ft = "java",
        config = function()
            local jdtls = require("jdtls")
            local home = os.getenv("HOME")
            local workspace = home .. "/.local/share/eclipse/" .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")

            local config = {
                cmd = {
                    home .. "/.local/share/nvim/mason/bin/jdtls",
                    "--jvm-arg=-Declipse.application=org.eclipse.jdt.ls.core.id1",
                    "--jvm-arg=-Dosgi.bundles.defaultStartLevel=4",
                    "--jvm-arg=-Declipse.product=org.eclipse.jdt.ls.core.product",
                    "-data", workspace,
                },
                root_dir = vim.fs.dirname(vim.fs.find({ "gradlew", "pom.xml", ".git" }, { upward = true })[1]),
                settings = {
                    java = {
                        eclipse = { downloadSources = true },
                        maven = { downloadSources = true },
                        implementationsCodeLens = { enabled = true },
                        referencesCodeLens = { enabled = true },
                        format = { enabled = true },
                    },
                },
            }

            jdtls.start_or_attach(config)
        end,
    },
}
