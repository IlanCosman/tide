# RUN: %fish %s
_tide_parent_dirs

function _nim
    _tide_decolor (_tide_item_nim)
end

set -l nimDir (mktemp -d)
cd $nimDir

mock nim --version "echo 'Nim Compiler Version 2.4.2 [Linux: amd64]'"
set -lx tide_nim_icon 

_nim # CHECK:

touch foo.nim
_nim # CHECK:  2.4.2

command rm -r $nimDir
