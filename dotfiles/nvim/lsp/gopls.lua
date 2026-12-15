return {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_markers = { "go.work", "go.mod", ".git" },
    settings = {
        gopls = {
            -- Without this, gopls treats files guarded by `//go:build e2e` as excluded from the build.
            buildFlags = { "-tags=e2e,integration" },
        },
    },
}
