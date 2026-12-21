{
  flake.homeModules.zsh = {
    programs.zsh.siteFunctions = {
      mkcd = ''mkdir --parents "$1" && cd "$1"'';
      editorconfig = ''
        [ -f .editorconfig ] && return
        cat > .editorconfig <<EOF
        # EditorConfig is awesome: https://EditorConfig.org

        # top-most EditorConfig file
        root = true

        [*]
        indent_style = space
        indent_size = 4
        end_of_line = lf
        charset = utf-8
        trim_trailing_whitespace = true
        insert_final_newline = true
        EOF
      '';
    };
  };
}
