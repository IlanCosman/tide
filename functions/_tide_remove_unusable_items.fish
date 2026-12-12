function _tide_remove_unusable_items
    # Keep all configured prompt items so dynamic PATH environments (e.g. nix
    # develop, direnv, mise, asdf) can expose or hide tools per-shell without
    # stripping them globally across universal variables. Each tool item guards
    # its own binary availability at prompt render time.
    set -U _tide_left_items $tide_left_prompt_items
    set -U _tide_right_items $tide_right_prompt_items
end
