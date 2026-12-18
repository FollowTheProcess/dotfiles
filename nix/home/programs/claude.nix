{
  flake.modules.homeManager.base = { config, ... }: {
    programs.claude-code = {
      enable = true;
      # I prefer XDG_CONFIG_HOME for everything
      configDir = "${config.xdg.configHome}/claude";
      context = ''
        # Guidance for Agents

        Global guidance for all Agents, regardless of current project.

        - Application/tool config is managed via ~/dotfiles and nix/nix-darwin. Never try and imperitively change or add configuration.
        - Unless I explicitly tell you to commit, git commits will be handled by me either during or at the end of a task. You must not commit.
        - Any piece of text intended to be read by a human must be run through the `i-have-adhd` and `humanizer` skills
        - Code comments must explain why, not what, and must only be added where they add true, tangible benefit to future readers
        - All interaction with me must use the `i-have-adhd` skill
        - Always follow TDD
        - If you're unsure: ask me for clarification
        - Don't make assumptions, find facts
        - Keep docs current on any changes
        - Use pure functions whenever possible
        - Prefer early returns to nesting
        - Correctness beats everything
        - Use language specific skills for more details about a specific language's standards
      '';
      lspServers = {
        go = {
          command = "gopls";
          extensionToLanguage = {
            ".go" = "go";
          };
        };
        ty = {
          command = "ty";
          args = [ "server" ];
          extensionToLanguage = {
            ".py" = "python";
            ".pyi" = "python";
          };
        };
        rust-analyzer = {
          command = "rust-analyzer";
          extensionToLanguage = {
            ".rs" = "rust";
          };
        };
      };
      settings = {
        model = "claude-opus-5";
        theme = "dark-ansi";
        tui = "fullscreen";
        includeCoAuthoredBy = false;
        env = {
          ENABLE_LSP_TOOL = "1";
        };
        skipWorkflowUsageWarning = true;
        skipAutoPermissionPrompt = true;
        disableClaudeAiConnectors = false;
        sandbox = {
          enabled = true;
          autoAllowBashIfSandboxed = false;
          allowUnsandboxedCommands = false;
          # Go binaries on macos take their TLS roots from the keychain
          # via com.apple.trustd.agent, which the sandbox blocks.
          enableWeakerNetworkIsolation = true;
          # Things like Go httptest need to bind local ports, it's fine
          network.allowLocalBinding = true;
          # Package manager caches are outside of the sandbox, but still
          # need to be accessible
          filesystem.allowWrite = [
            "${config.home.homeDirectory}/.cache/uv"
            "${config.home.homeDirectory}/.cache/gh"
            "${config.home.homeDirectory}/.local/share/uv"
            "${config.home.homeDirectory}/.local/bin"
            "${config.home.homeDirectory}/go"
            "${config.home.homeDirectory}/Library/Caches/go-build"
            "${config.home.homeDirectory}/.cargo"
            "${config.home.homeDirectory}/Library/Caches/golangci-lint"
          ];
          filesystem.allowRead = [
            # gh reads this to authenticate
            "${config.home.homeDirectory}/.config/gh/hosts.yml"
          ];
          filesystem.denyWrite = [
            "${config.home.homeDirectory}/.cargo/credentials.toml"
          ];
        };
        permissions = {
          defaultMode = "manual";
          allow = [
            "Bash(* --version)"
            "Bash(* -version)"
            "Bash(* --help)"
            "Bash(* -help)"
            "Bash(allium *)"
            "Bash(dash0 *)"
            "Bash(go *)"
            "Bash(cargo *)"
            "Bash(uv *)"
            "Bash(ruff *)"
            "Bash(ty *)"
            "Bash(golangci-lint *)"
            "Bash(staticcheck *)"
            "Bash(wc *)"
            "Bash(ls *)"
            "Bash(cat *)"
            "Bash(grep *)"
            "Bash(rg *)"
            "Bash(find *)"
            "Bash(fd *)"
            "Bash(head *)"
            "Bash(tail *)"
            "Bash(awk *)"
            "Bash(nix run *)"
            "Bash(nix shell *)"
            "Bash(terraform init *)"
            "Bash(terraform validate *)"
            "Bash(tflint *)"
            "Bash(git status*)"
            "Bash(git diff*)"
            "Bash(git log*)"
            "Bash(git show*)"
            "Bash(git blame*)"
            "Bash(git ls-files*)"
            "Bash(git rev-parse*)"
            "Bash(git describe*)"
            "Bash(git shortlog*)"
            "Bash(git reflog*)"
            "Bash(git fetch*)"
            "Bash(git worktree list*)"
            "Bash(gh run view *)"
            "Bash(gh run list *)"
            "Bash(defaults read *)"
            "Grep"
            "Glob"
            "Read"
            "Skill(followtheprocess:*)"
            "Skill(superpowers:*)"
            "Skill(code-review:*)"
            "Skill(i-have-adhd:*)"
            "Skill(humanizer:*)"
            "Skill(simplify)"
            "Skill(fewer-permission-prompts)"
            "Skill(review)"
            "Skill(security-review)"
            "WebFetch"
            "WebSearch"
          ];
          deny = [
            "Bash(rm -rf*)"
            "Bash(rm -fr*)"
            "Bash(rm -r*)"
            "Bash(rm -R*)"
            "Bash(dd if=*)"
            "Bash(mkfs*)"
            "Bash(diskutil erase*)"
            "Bash(diskutil eraseDisk*)"
            "Bash(shutdown )"
            "Bash(reboot*)"
            "Bash(sudo *)"
            "Bash(git push *)"
            "Bash(git reset --hard*)"
            "Bash(git clean -f*)"
            "Bash(git branch -D *)"
            "Bash(git filter-branch*)"
            "Bash(git checkout .)"
            "Bash(git restore .)"
            "Bash(git commit*)"
            "Bash(terraform apply *)"
            "Bash(terraform destroy *)"
            "Bash(terraform import *)"
            "Bash(terraform state rm *)"
            "Bash(terraform state mv *)"
            "Bash(terraform state push *)"
            "Bash(terraform taint* )"
            "Bash(terraform untaint *)"
            "Bash(terraform force-unlock *)"
            "Bash(terraform workspace delete *)"
            "Bash(tofu apply *)"
            "Bash(tofu destroy *)"
            "Bash(tofu import *)"
            "Bash(tofu state rm *)"
            "Bash(tofu state mv *)"
            "Bash(tofu state push *)"
            "Bash(tofu force-unlock *)"
            "Bash(aws *)"
            "Bash(kubectl *)"
            "Bash(helm *)"
            "Bash(docker rm -f *)"
            "Bash(docker rmi -f *)"
            "Bash(docker volume rm *)"
            "Bash(docker volume prune *)"
            "Bash(docker system prune *)"
            "Bash(docker container prune *)"
            "Bash(docker network prune *)"
            "Bash(docker image prune *)"
            "Read(~/.ssh/**)"
            "Read(~/.netrc)"
            "Read(~/.aws/**)"
            "Read(~/.gnupg/**)"
            "Read(~/.config/gcloud/**)"
            "Read(~/.config/op/**)"
            "Read(~/.docker/config.json)"
            "Read(~/.kube/**)"
            "Read(~/.npmrc)"
            "Read(~/.pypirc)"
            "Read(~/.git-credentials)"
            "Read(~/.cargo/credentials.toml)"
            "Read(~/.password-store/**)"
            "Read(~/.claude/.credentials.json)"
            "Read(**/.env)"
            "Read(**/.env.local)"
            "Read(**/.env.*.local)"
            "Read(**/.env.production)"
            "Read(**/.env.staging)"
            "Read(**/.env.development)"
            "Read(**/*.pem)"
            "Read(**/*.key)"
            "Read(**/*.p12)"
            "Read(**/*.pfx)"
            "Read(**/id_rsa)"
            "Read(**/id_ed25519)"
            "Read(**/id_ecdsa)"
            "Read(**/id_dsa)"
          ];
          additionalDirectories = [ "${config.home.homeDirectory}/Development" ];
          disableBypassPermissionsMode = "disable";
        };
        enabledPlugins = {
          "superpowers@claude-plugins-official" = true;
          "code-review@claude-plugins-official" = true;
          "code-simplifier@claude-plugins-official" = true;
          "followtheprocess@skills" = true;
          "i-have-adhd@i-have-adhd" = true;
          "humanizer@humanizer" = true;
          "atlassian@claude-plugins-official" = true;
        };
        extraKnownMarketplaces = {
          skills.source = {
            source = "github";
            repo = "FollowTheProcess/skills";
          };
          i-have-adhd.source = {
            source = "github";
            repo = "ayghri/i-have-adhd";
          };
          humanizer.source = {
            source = "github";
            repo = "blader/humanizer";
          };
        };
      };
    };

    # https://github.com/ayghri/i-have-adhd/blob/main/INSTALL.md#always-on-optional
    xdg.configFile."claude/.i-have-adhd-always".text = "";
  };
}
