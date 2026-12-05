return {
	"neovim/nvim-lspconfig",
	config = function()
		local border = "rounded"
		local hover_handler = vim.lsp.handlers.hover
		local signature_help_handler = vim.lsp.handlers.signature_help

		vim.lsp.handlers.hover = function(err, result, ctx, config)
			hover_handler(err, result, ctx, vim.tbl_deep_extend("force", config or {}, {
				border = border,
			}))
		end

		vim.lsp.handlers.signature_help = function(err, result, ctx, config)
			signature_help_handler(err, result, ctx, vim.tbl_deep_extend("force", config or {}, {
				border = border,
			}))
		end

		vim.lsp.enable("clangd")
		vim.lsp.enable("pyright")
		vim.lsp.enable("gopls")
		vim.lsp.enable("lua_ls")
		vim.lsp.enable("jdtls") 

		vim.lsp.config("html", {
			filetypes = { "html" },
		})
		vim.lsp.enable("html")

		vim.lsp.config("cssls", {
			filetypes = { "css", "scss"},
		})
		vim.lsp.enable("cssls")

		vim.lsp.config("tailwindcss", {
			filetypes = { "html", "javascriptreact", "typescriptreact" },
		})
		vim.lsp.enable("tailwindcss")

		vim.lsp.config("emmet_language_server", {
			filetypes = {
				"html",
				"css",
				"javascriptreact",
				"typescriptreact",
			},
		})
		vim.lsp.enable("emmet_language_server")

        vim.lsp.config("vtsls", {
            cmd_env = {
                NODE_OPTIONS = "--max-old-space-size=8192",
            },
            flags = {
                debounce_text_changes = 200,
                allow_incremental_sync = true,
            },
            settings = {
                vtsls = {
                    autoUseWorkspaceTsdk = true,
                    enableMoveToFileCodeAction = false,
                    experimental = {
                        completion = {
                            enableServerSideFuzzyMatch = true,
                            entriesLimit = 50,
                        },
                    },
                },
                typescript = {
                    tsserver = {
                        maxTsServerMemory = 8192,
                        disableAutomaticTypingAcquisition = true,
                    },
                    preferences = {
                        includePackageJsonAutoImports = "off",
                    },
                    suggest = {
                        autoImports = false,
                        includeCompletionsForImportStatements = false,
                        includeCompletionsWithSnippetText = false,
                    },
                    implementationsCodeLens = {
                        enabled = false,
                    },
                    referencesCodeLens = {
                        enabled = false,
                    },
                    inlayHints = {
                        parameterNames = { enabled = "none" },
                        parameterTypes = { enabled = false },
                        variableTypes = { enabled = false },
                        propertyDeclarationTypes = { enabled = false },
                        functionLikeReturnTypes = { enabled = false },
                        enumMemberValues = { enabled = false },
                    },
                },
            },
        })

        vim.lsp.enable("vtsls")
	end,
}
