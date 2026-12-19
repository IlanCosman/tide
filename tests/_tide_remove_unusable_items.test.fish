# RUN: %fish %s

set -l orig_left $_tide_left_items
set -l orig_right $_tide_right_items

set -lx tide_left_prompt_items pwd git newline character
set -lx tide_right_prompt_items status aws bun crystal direnv distrobox docker elixir gcloud go java kubectl nix_shell node php pulumi python ruby rustc terraform toolbox zig

# Dynamic toolchain items must not be stripped from universal item lists when absent from PATH
PATH= _tide_remove_unusable_items

echo $_tide_left_items # CHECK: pwd git newline character
echo $_tide_right_items # CHECK: status aws bun crystal direnv distrobox docker elixir gcloud go java kubectl nix_shell node php pulumi python ruby rustc terraform toolbox zig

# Universal variables remain visible to child fish -c processes
fish -c 'echo $_tide_left_items' # CHECK: pwd git newline character
fish -c 'echo $_tide_right_items' # CHECK: status aws bun crystal direnv distrobox docker elixir gcloud go java kubectl nix_shell node php pulumi python ruby rustc terraform toolbox zig

set -U _tide_left_items $orig_left
set -U _tide_right_items $orig_right
