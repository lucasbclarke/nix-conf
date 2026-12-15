{pkgs, ...}:

{
  programs.nixvim.plugins.obsidian = {
    enable = true;

      settings = {
        frontmatter = {
          enabled = false;
        };

        workspaces = [
          {
            name = "personal";
            path = "~/notes";
          }
        ];

        notes_subdir = "1 - Rough Notes";
        new_notes_location = "notes_subdir";

       legacy_commands = false;
        note_id_func = { __raw = ''require("obsidian.builtin").title_id''; };
      };
  };
}
