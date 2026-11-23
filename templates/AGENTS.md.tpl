{{- file.Skip "Virtual file for AGENTS.md module hooks" }}

{{- define "templateDirectoryStructure" }}
* `templates/`: Templates for generating project files, such as `AGENTS.md.tpl` for the AGENTS.md file. Used in stencil-modules to define the structure and content of generated files.
* `.snapshots/`: Contains snapshot files for testing template rendering outputs.
* `testdata/snapshots/`: Contains the snapshots of `rendertest` tests, at `testdata/snapshots/<test name>/<file path>`.
{{- end }}

{{ stencil.AddToModuleHook "github.com/getoutreach/stencil-base" "agentsDirectoryStructure" (list (stencil.ApplyTemplate "templateDirectoryStructure")) }}

{{- define "templateGenericCommands" }}

# rendertest
mise run rendertest:update-snapshots # Update the snapshots of the template tests. `make test` only compares them.
{{- end }}

{{ stencil.AddToModuleHook "github.com/getoutreach/stencil-base" "agentsGenericCommands" (list (stencil.ApplyTemplate "templateGenericCommands")) }}

{{- define "templateBoundariesAlways" }}
- Use `rendertest` instead of `stenciltest` for new template tests
{{- end }}

{{ stencil.AddToModuleHook "github.com/getoutreach/stencil-base" "agentsBoundariesAlways" (list (stencil.ApplyTemplate "templateBoundariesAlways")) }}
