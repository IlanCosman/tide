function _tide_item_crystal
    if path is $_tide_parent_dirs/shard.yml && type -q crystal
        crystal --version | string match -qr "(?<v>[\d.]+)"
        _tide_print_item crystal $tide_crystal_icon' ' $v
    end
end
