# RUN: %fish %s
_tide_parent_dirs

function _bun
    _tide_decolor (_tide_item_bun)
end

set -l tmpdir (mktemp -d)
cd $tmpdir

mock bun --version "echo 1.1.39"
set -lx tide_bun_icon 

_bun # CHECK:

touch bun.lock
_bun # CHECK:  1.1.39

# No error when bun isn't installed
functions --erase bun
PATH= _bun # CHECK:

command rm bun.lock

command rm -r $tmpdir
