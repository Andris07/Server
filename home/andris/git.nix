{
  programs.git =
  {
    enable = true;

    settings =
    {
      init.defaultBranch = "main";
      pull.rebase = false;

      user.name = "Andris07";
      user.email = "laczkovicsandris07.education@gmail.com";
    };
  };
}
