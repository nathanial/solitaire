import Lake
open Lake DSL

package solitaire where
  precompileModules := true

require terminus from git "https://github.com/nathanial/terminus" @ "v0.0.2"
require crucible from git "https://github.com/nathanial/crucible" @ "v0.0.7"

@[default_target]
lean_lib Solitaire where
  roots := #[`Solitaire]

lean_exe solitaire where
  root := `Main

lean_lib Tests where
  roots := #[`Tests]

@[test_driver]
lean_exe tests where
  root := `Tests.Main
