function _tide_item_rustc
    if path is $_tide_parent_dirs/Cargo.toml && type -q rustc
        rustc --version | string match -qr "(?<v>[\d.]+)"
        _tide_print_item rustc $tide_rustc_icon' ' $v
    end
end
