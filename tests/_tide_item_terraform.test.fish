# RUN: %fish %s
_tide_parent_dirs

function _terraform
    _tide_decolor (_tide_item_terraform)
end

set -lx tide_terraform_icon 󱁢

set -l terraformDir (mktemp -d)
cd $terraformDir

mock terraform "workspace show" "echo default"
_terraform # CHECK:

mkdir .terraform
_terraform # CHECK:

mock terraform "workspace show" "echo test"
_terraform # CHECK: 󱁢 test

# No error when terraform isn't installed
functions --erase terraform
PATH= _terraform # CHECK:

command rm -r $terraformDir
