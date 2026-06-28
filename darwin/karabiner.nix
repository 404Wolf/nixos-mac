{ ... }:
let
  user = "wolfmermelstein";

  mehKeyRule = {
    description = "Caps Lock to Meh key (cmd+ctrl+opt, no shift)";
    manipulators = [
      {
        type = "basic";
        from = {
          key_code = "caps_lock";
          modifiers.optional = [ "any" ];
        };
        to = [
          {
            key_code = "left_control";
            modifiers = [ "left_option" "left_command" ];
          }
        ];
      }
    ];
  };

  mehKeyJson = builtins.toJSON {
    title = "Caps Lock → Meh (cmd+ctrl+opt)";
    rules = [ mehKeyRule ];
  };
in
{
  homebrew.enable = true;
  homebrew.casks = [ "karabiner-elements" ];

  # Drop the meh-key rule into Karabiner's complex_modifications assets dir so it
  # can be enabled from the GUI. Karabiner (installed via the cask) owns
  # karabiner.json itself, so we only ship the rule, not the whole profile.
  system.activationScripts.karabiner.text = ''
    dir="/Users/${user}/.config/karabiner/assets/complex_modifications"
    mkdir -p "$dir"
    cat > "$dir/meh-key.json" <<'KARABINER_EOF'
    ${mehKeyJson}
    KARABINER_EOF
    chown -R ${user} "/Users/${user}/.config/karabiner"
  '';
}
