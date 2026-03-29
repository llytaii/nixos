{ config, pkgs, firefox-addons, ... }:

{
  home.username = "felix";
  home.homeDirectory = "/home/felix";
  home.stateVersion = "25.11";

  # Catppuccin theming (auto-themes all supported programs)
  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "mauve";
  };

  # Cursor (Bibata instead of Catppuccin cursors)
  home.pointerCursor = {
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
  };

  # GTK
  gtk = {
    enable = true;
    theme = {
      name = "Catppuccin-Mocha-Standard-Mauve-Dark";
      package = pkgs.magnetic-catppuccin-gtk;
    };
    gtk4.theme = null;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
  };

  # Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;

    settings = {
      "$mod" = "SUPER";
      "$terminal" = "ghostty";
      "$menu" = "fuzzel";
      "$fileManager" = "nautilus";

      monitor = [ ",preferred,auto,1" ];

      env = [
        "XCURSOR_SIZE,24"
        "XCURSOR_THEME,Bibata-Modern-Classic"
        "GTK_THEME,Catppuccin-Mocha-Standard-Mauve-Dark"
      ];

      exec-once = [
        "waybar"
        "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"
        "wl-paste --watch cliphist store"
        "wl-paste --type image --watch cliphist store"
        "nm-applet"
      ];

      general = {
        gaps_in = 4;
        gaps_out = 8;
        border_size = 2;
        "col.active_border" = "$mauve";
        "col.inactive_border" = "$surface0";
        layout = "dwindle";
      };

      decoration = {
        rounding = 8;
        blur.enabled = false;     # disabled for software rendering performance
        shadow.enabled = false;   # disabled for software rendering performance
      };

      animations = {
        enabled = true;
        bezier = [ "easeOut, 0.25, 1, 0.5, 1" ];
        animation = [
          "windows, 1, 2, easeOut"
          "fade, 1, 2, easeOut"
          "workspaces, 1, 2, easeOut"
        ];
      };

      input = {
        kb_layout = "de";
        follow_mouse = 1;
        sensitivity = 0;
      };

      dwindle.preserve_split = true;

      misc.force_default_wallpaper = 0;

      # Keybindings
      bind = [
        "$mod, Return, exec, $terminal"
        "$mod, Q, killactive,"
        "$mod SHIFT, E, exit,"
        "$mod, E, exec, $fileManager"
        "$mod, Space, exec, $menu"
        "$mod, V, togglefloating,"
        "$mod, F, fullscreen, 0"
        "$mod, L, exec, hyprlock"
        "$mod, P, pseudo,"
        "$mod, J, togglesplit,"

        # Focus
        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        # Move window
        "$mod SHIFT, left, movewindow, l"
        "$mod SHIFT, right, movewindow, r"
        "$mod SHIFT, up, movewindow, u"
        "$mod SHIFT, down, movewindow, d"

        # Workspaces
        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"
        "$mod, 0, workspace, 10"

        # Move window to workspace
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"
        "$mod SHIFT, 0, movetoworkspace, 10"

        # Scroll through workspaces
        "$mod, mouse_down, workspace, e+1"
        "$mod, mouse_up, workspace, e-1"

        # Screenshots
        ", Print, exec, grim - | wl-copy"
        ''SHIFT, Print, exec, grim -g "$(slurp)" - | wl-copy''

        # Clipboard history
        "$mod SHIFT, V, exec, cliphist list | fuzzel -d | cliphist decode | wl-copy"
      ];

      # Mouse bindings
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      # Volume (repeat + works when locked)
      bindel = [
        ", XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ];

      # Mute (works when locked)
      bindl = [
        ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
      ];
    };
  };

  # Ghostty terminal
  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "JetBrainsMono Nerd Font";
      font-size = 12;
    };
  };

  # Neovim (vanilla)
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  # direnv (auto-loads dev shells per project)
  programs.direnv = {
    enable = true;
    enableNushellIntegration = true;
    nix-direnv.enable = true;
  };

  # btop (system monitor)
  programs.btop = {
    enable = true;
    settings = {
      vim_keys = true;
    };
  };

  # eza (modern ls)
  programs.eza = {
    enable = true;
    icons = "auto";
    git = true;
  };

  # bat (modern cat)
  programs.bat.enable = true;

  # fzf (fuzzy finder)
  programs.fzf.enable = true;

  # tealdeer (tldr pages - short man pages)
  programs.tealdeer = {
    enable = true;
    settings.updates.auto_update = true;
  };

  # mpv (media player)
  programs.mpv.enable = true;

  # SSH
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
  };

  # Nushell
  programs.nushell.enable = true;

  # Starship prompt (minimal + git/nix aware)
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    settings = {
      format = "$directory$git_branch$git_status$nix_shell$character";
      directory = {
        truncation_length = 0;
        truncate_to_repo = false;
        style = "bold mauve";
      };
      git_branch = {
        format = "[$branch]($style) ";
        style = "bold blue";
      };
      git_status = {
        format = "[$all_status$ahead_behind]($style) ";
        style = "bold peach";
      };
      nix_shell = {
        format = "[$symbol$state]($style) ";
        symbol = " ";
        style = "bold lavender";
      };
      character = {
        success_symbol = "[>](bold green)";
        error_symbol = "[>](bold red)";
      };
    };
  };

  # Zoxide (smart cd)
  programs.zoxide = {
    enable = true;
    enableNushellIntegration = true;
  };

  # Waybar
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 32;
        spacing = 8;
        modules-left = [ "hyprland/workspaces" ];
        modules-center = [ "clock" ];
        modules-right = [ "cpu" "memory" "network" "bluetooth" "wireplumber" "tray" ];

        "hyprland/workspaces" = {
          format = "{name}";
          on-click = "activate";
        };

        clock = {
          format = "{:%H:%M  %a %d %b}";
          tooltip-format = "{:%Y-%m-%d %H:%M}";
        };

        cpu = {
          format = " {usage}%";
          interval = 5;
        };

        memory = {
          format = " {percentage}%";
          interval = 5;
        };

        network = {
          format-ethernet = "󰈀 {ipaddr}";
          format-disconnected = "󰈂 Disconnected";
          tooltip-format = "{ifname}: {ipaddr}/{cidr}";
        };

        wireplumber = {
          format = "{icon} {volume}%";
          format-muted = "󰝟 Muted";
          format-icons = [ "󰕿" "󰖀" "󰕾" ];
          on-click = "pavucontrol";
        };

        bluetooth = {
          format = "󰂯";
          format-connected = "󰂱 {num_connections}";
          format-disabled = "󰂲";
          tooltip-format = "{controller_alias}\n{num_connections} connected";
          tooltip-format-connected = "{controller_alias}\n{num_connections} connected\n\n{device_enumerate}";
          tooltip-format-enumerate-connected = "{device_alias}";
          on-click = "overskride";
        };

        tray.spacing = 8;
      };
    };

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 13px;
        min-height: 0;
      }

      window#waybar {
        background-color: @base;
        color: @text;
      }

      #workspaces button {
        color: @text;
        padding: 0 8px;
        border-radius: 6px;
        margin: 4px 2px;
      }

      #workspaces button.active {
        color: @crust;
        background-color: @mauve;
      }

      #workspaces button:hover {
        background-color: @surface0;
      }

      #clock, #cpu, #memory, #network, #bluetooth, #wireplumber, #tray {
        padding: 0 12px;
        margin: 4px 0;
        border-radius: 6px;
        background-color: @surface0;
        color: @text;
      }

      #clock {
        color: @mauve;
        font-weight: bold;
      }

      #cpu { color: @green; }
      #memory { color: @peach; }
      #network { color: @blue; }
      #bluetooth { color: @sky; }
      #wireplumber { color: @yellow; }
    '';
  };

  # Fuzzel (app launcher)
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=12";
        terminal = "ghostty";
        width = 40;
        line-height = 24;
        lines = 10;
      };
      border = {
        width = 2;
        radius = 8;
      };
    };
  };

  # Dunst (notifications)
  services.dunst = {
    enable = true;
    settings = {
      global = {
        font = "JetBrainsMono Nerd Font 11";
        frame_width = 2;
        corner_radius = 8;
        offset = "8x8";
        origin = "top-right";
        width = "(200, 400)";
        height = 150;
      };
    };
  };

  # Hyprlock (screen lock)
  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        grace = 5;
      };

      background = [{
        path = "screenshot";
        blur_passes = 2;
        blur_size = 8;
      }];

      input-field = [{
        size = "300, 50";
        position = "0, -100";
        halign = "center";
        valign = "center";
        outline_thickness = 2;
        dots_center = true;
        fade_on_empty = true;
        placeholder_text = "<i>Password...</i>";
        rounding = 8;
        font_family = "JetBrainsMono Nerd Font";
      }];

      label = [
        {
          text = ''cmd[update:1000] echo "$(date +\"%H:%M\")"'';
          font_size = 64;
          font_family = "JetBrainsMono Nerd Font";
          position = "0, 100";
          halign = "center";
          valign = "center";
        }
        {
          text = "$USER";
          font_size = 20;
          font_family = "JetBrainsMono Nerd Font";
          position = "0, -20";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  # Hypridle (idle management)
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch dpms on";
      };

      listener = [
        {
          timeout = 900;
          on-timeout = "hyprlock";
        }
        {
          timeout = 1200;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };

  # Firefox
  programs.firefox = {
    enable = true;
    profiles.default = {
      isDefault = true;
      extensions.force = true;
      extensions.packages = with firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
        ublock-origin
        vimium-c
        proton-pass
        proton-vpn
      ];
      settings = {
        # Strict tracking protection
        "browser.contentblocking.category" = "strict";
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;
        "network.cookie.cookieBehavior" = 5;

        # HTTPS-only mode
        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_ever_enabled" = true;

        # Privacy signals
        "privacy.donottrackheader.enabled" = true;
        "privacy.globalprivacycontrol.enabled" = true;

        # Disable built-in autofill/passwords (Proton Pass handles this)
        "browser.formfill.enable" = false;
        "signon.rememberSignons" = false;
        "browser.search.suggest.enabled" = false;

        # Prevent leaks
        "media.peerconnection.ice.default_address_only" = true;
        "dom.event.clipboardevents.enabled" = false;
        "geo.enabled" = false;
        "permissions.default.geo" = 2;

        # Disable AI features
        "browser.ml.chat.enabled" = false;
        "browser.ml.chat.sidebar" = false;

        # Disable telemetry & studies
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.unified" = false;
        "toolkit.telemetry.archive.enabled" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "datareporting.policy.dataSubmissionEnabled" = false;
        "app.shield.optoutstudies.enabled" = false;
        "app.normandy.enabled" = false;
        "browser.discovery.enabled" = false;
        "browser.newtabpage.activity-stream.feeds.telemetry" = false;
        "browser.newtabpage.activity-stream.telemetry" = false;
        "browser.ping-centre.telemetry" = false;
      };
    };
  };

  # Extra packages
  home.packages = with pkgs; [
    telegram-desktop
    signal-desktop
    element-desktop
    nautilus
    imv
    nwg-displays
    nwg-look
    overskride
    aria2
    fd
    ripgrep
    jq
    p7zip
    unzip
  ];

  # dconf settings
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      gtk-theme = "Catppuccin-Mocha-Standard-Mauve-Dark";
      icon-theme = "Papirus-Dark";
      font-name = "JetBrainsMono Nerd Font 11";
      color-scheme = "prefer-dark";
    };
    "org/gnome/nautilus/preferences" = {
      default-folder-viewer = "list-view";
      show-hidden-files = false;
      show-delete-permanently = true;
    };
    "org/gnome/nautilus/list-view" = {
      default-zoom-level = "small";
    };
    "org/gtk/gtk4/settings/file-chooser" = {
      sort-directories-first = true;
    };
  };

  # Zed Editor
  programs.zed-editor = {
    enable = true;
    extraPackages = with pkgs; [
      fsautocomplete
      fantomas
      rust-analyzer
      omnisharp-roslyn
      zls
    ];
    userSettings = {
      ui_font_family = "JetBrainsMono Nerd Font";
      ui_font_size = 14;
      buffer_font_family = "JetBrainsMono Nerd Font";
      buffer_font_size = 14;
      tab_size = 4;
      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      lsp = {
        fsautocomplete = {
          binary = {
            path = "fsautocomplete";
            arguments = [ "--adaptive-lsp-server-enabled" ];
          };
        };
        rust-analyzer = {
          binary = {
            path = "rust-analyzer";
          };
        };
        omnisharp = {
          binary = {
            path = "OmniSharp";
          };
        };
        zls = {
          binary = {
            path = "zls";
          };
        };
      };
      languages = {
        "F#" = {
          formatter = {
            external = {
              command = "fantomas";
              arguments = [ "--stdin" "--stdout" ];
            };
          };
        };
        "Rust" = {
          formatter = {
            external = {
              command = "rustfmt";
            };
          };
        };
      };
    };
    extensions = [
      "catppuccin"
      "nix"
      "fsharp"
      "zig"
      "csharp"
    ];
  };

  # GitHub CLI
  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };

  # Git
  programs.git = {
    enable = true;
    settings.user = {
      name = "llytaii";
      email = "llytaii@pm.me";
    };
  };
}
