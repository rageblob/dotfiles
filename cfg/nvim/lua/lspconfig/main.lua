local kustomization_schema = "https://www.schemastore.org/kustomization.json"

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "yaml", "yml" },
  callback = function(args)
    local path = vim.api.nvim_buf_get_name(args.buf)
    local dir = vim.fs.dirname(path)
    if vim.uv.fs_stat(dir .. "/kustomization.yaml") then
      for _, client in ipairs(vim.lsp.get_clients({
        bufnr = args.buf,
        name = "yamlls",
      })) do
        local schemas = client.config.settings.yaml.schemas
        schemas[kustomization_schema] = { path }
        client:notify("workspace/didChangeConfiguration", {
          settings = client.config.settings,
        })
      end
    end
  end,
})

vim.lsp.config("yamlls", {
  settings = {
    yaml = {
      schemas = {
        kubernetes = {
          "**/*.yaml",
          "!**/kustomization.yaml",
        },
      },
    },
  },
})
