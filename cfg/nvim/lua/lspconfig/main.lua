-- Language-specific configuration

-- LUA
if vim.fn.executable("lua-language-server") == 1 then
  vim.lsp.config("lua_ls", {
    settings = {
      Lua = {
        runtime = {
          version = "LuaJIT",
        },
        workspace = {
          library = {
            vim.env.VIMRUNTIME,
          },
          checkThirdParty = false,
        },
      },
    },
  })
end

-- YAML
if vim.fn.executable("yaml-language-server") == 1 then
  vim.lsp.config("yamlls", {
    settings = {
      yaml = {
        -- SCHEMA LIST: https://www.schemastore.org/#schemalist
        -- GLOB PATTERN SYNTAX: https://code.visualstudio.com/docs/editor/glob-patterns#_glob-pattern-syntax
        schemas = {
          -- https://github.com/redhat-developer/yaml-language-server#kubernetes-schemas
          kubernetes = {
            "**/Deployment/helm/**/*.yaml",
            "**/Deployment/helm/**/*.yml",
            "!**/kustomization.yaml",
            "!**/Kustomization.yaml",
          },
          -- Kustomize
          ["https://www.schemastore.org/kustomization.json"] = {
            "**/kustomization.yaml",
            "**/kustomization.yml",
            "**/Kustomization.yaml",
            "**/Kustomization.yml",
          },
          -- Helm
          ["https://www.schemastore.org/chart.json"] = {
            "**/helm/**Chart.yaml",
            "**/helm/**Chart.yml",
          },
          -- Ansible
          ["https://raw.githubusercontent.com/ansible/ansible-lint/main/src/ansiblelint/schemas/ansible.json#/$defs/tasks"] = {
            "**/ansible/**/tasks/**/*.yaml",
            "**/ansible/**/tasks/**/*.yml",
          },
          ["https://raw.githubusercontent.com/ansible/ansible-lint/main/src/ansiblelint/schemas/vars.json"] = {
            "**/ansible/**/defaults/**/*.yaml",
            "**/ansible/**/defaults/**/*.yml",
          },
        },
      },
    },
  })
end
