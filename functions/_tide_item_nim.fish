function _tide_item_nim
    if path is $_tide_parent_dirs/*.nimble $_tide_parent_dirs/*.nim $_tide_parent_dirs/nim.cfg $_tide_parent_dirs/config.nims
        nim --version | string match -qr "Version (?<v>[\d.]+)"
        _tide_print_item nim $tide_nim_icon' ' $v
    end
end
