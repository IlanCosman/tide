function _tide_item_blood
    if path is $_tide_parent_dirs/{package.blood,workspace.blood}
        blood --version | string match -qr "(?<v>[\d.]+)"
        _tide_print_item blood $tide_blood_icon' ' $v
    end
end
