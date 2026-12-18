{
  flake.modules.homeManager.base = {
    # https://www.superlogical.com/rex/docs/customize/config
    xdg.configFile."rex/init.lua".source = ./rex/init.lua;

    targets.darwin.defaults."com.superlogical.rex" = {
      "Workspace.darkThemeID" = "ink-meridian";
      "Workspace.lightThemeID" = "merino-light";
      "Workspace.interfaceStyle" = "useTheme";

      "Workspace.terminalFontName" = "Geist Mono";
      "Workspace.terminalFallbackFontNames" = [ "GeistMono Nerd Font" ];
      "Workspace.terminalCursorStyle" = "bar";
      "Workspace.terminalCursorRounded" = true;
      "Workspace.terminalSmoothCursorMovement" = true;
      "Workspace.terminalSmoothScrolling" = true;

      "Workspace.sidebarPosition" = "right";
      "Workspace.tabBarEdge" = "top";
      "Workspace.tabStyle" = "horizontal";

      "Workspace.sshAgentChoice" = "1password";
    };
  };
}
