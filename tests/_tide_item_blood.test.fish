# RUN: %fish %s
_tide_parent_dirs

function _blood
    _tide_decolor (_tide_item_blood)
end

mock blood --version "echo 'blood 0.0.19 (#54f5e63e, store vintage #c0ae8ad1)'"

set -lx tide_blood_icon 
set -lx tide_blood_bg_color red
set -lx tide_blood_color black

set -l tmpdir (mktemp -d)
cd $tmpdir

_blood # CHECK:

touch package.blood
_blood # CHECK:  0.0.19

mkdir nested
cd nested
_blood # CHECK:  0.0.19

cd $tmpdir
command rm package.blood
mkdir -p .blood/bin
_blood # CHECK:

cd nested
_blood # CHECK:
cd $tmpdir

command rm -r .blood
touch workspace.blood
_blood # CHECK:  0.0.19

cd nested
_blood # CHECK:  0.0.19

command rm -r $tmpdir
