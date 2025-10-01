{
  programs.git = {
      enable = true;
      userName = "FlenderGit";
      userEmail = "tristan.deloeil@gmail.com";
      extraConfig = {
        init.defaultBranch = "main";
        pull.rebase = true;
        core.editor = "zeditor";
      };
      delta.enable = true;
  };
}
