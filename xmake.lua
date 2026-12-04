set_project("nx-test")
set_version("0.1.0")

add_rules("mode.debug", "mode.release")
add_rules("plugin.compile_commands.autoupdate", {outputdir = ".", lsp = "clangd"})

set_languages("c++23")

target("nx-test")
    set_kind("static")
    add_files("src/*.mpp", {public = true})
