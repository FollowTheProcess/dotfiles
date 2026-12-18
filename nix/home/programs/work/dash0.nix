{ inputs, ... }:
{
  flake.modules.homeManager.work =
    { pkgs, ... }:
    {
      imports = [ inputs.dash0-cli.homeManagerModules.default ];

      programs.dash0 = {
        enable = true;
        activeProfile = "newstore";
        package = inputs.dash0-nur.packages.${pkgs.stdenv.hostPlatform.system}.dash0;

        # The CLI rewrites profiles.json on OAuth refresh, so the module merges
        # these values in on activation rather than owning the file outright.
        profiles.newstore = {
          apiUrl = "https://api.us-west-2.aws.dash0.com";
          otlpUrl = "https://ingress.us-west-2.aws.dash0.com";
          dataset = "production";
          auth = "oauth";
        };
      };
    };
}
