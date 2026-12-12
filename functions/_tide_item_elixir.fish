function _tide_item_elixir
    path is $_tide_parent_dirs/mix.exs && type -q elixir &&
        _tide_print_item elixir $tide_elixir_icon' ' (elixir --short-version)
end
