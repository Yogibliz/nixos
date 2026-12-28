{
  pkgs,
  lib,
  config,
  ...
}:
{

  programs.noctalia = {
    enable = true;

    settings = {
      # ----- Widget Settings -----
      widget = {
        clock = {
          format = "%~a %d, %~b %Y | %H✦%M";
          vertical_format = "%~a %d %~b %Y %H\n%M";
        };

        media = {
          title_scroll = "always";
          max_length = 450;
          hide_when_idle = true;
        };

        network = {
          show_label = false;
        };

        protonvpn = {
          type = "riversyx/noctaproton-vpn:bar";
        };

        workspaces = {
          style = "focus_hint";
          show_icons = false;
          show_labels = true;
          change_color_on_hover = false;
        };

        weather = {
          show_condition = false;
        };

        tray = {
          hidden = [
            "nm-applet"
            "blueman"
          ];
        };
      };

      # ----- Control Center Settings -----
      control_center = {
        sidebar = "full";
        sidebar_section = "full";
        width = 1000;
      };

      # ----- Dock -----
      dock.monitor."DP-2" = {
        enabled = true;
        reserve_space = false;
        show_dots = true;
        show_instance_count = false;
        smart_auto_hide = true;
        background_opacity = 0.6;
        pinned = [
          "firefox"
          "dev.noctalia.luciole"
          "com.mitchellh.ghostty"
          "SONE"
          "com.discord.libdiscord"
        ];
      };

      # ----- Accessibility -----
      accessibility = {
        font_scale = 1.1;
      };

      # ----- Notification -----
      notification = {
        history_retention_hours = 1;
      };

      # ----- Location Service Settings -----
      location = {
        auto_locate = true;
      };

      # ----- Calendar -----
      calendar = {
        enabled = true;
        account.lesson_schedule = {
          color = "primary";
          name = "Lesson Schedule";
          server_url = "https://cloud.timeedit.net/liu/web/schema/ri67QQ89Y38Z4nQ5Y882X3X5y5Z661Z16041549Q6974011.ics";
          type = "ics";
        };
      };

      # ----- Idle -----
      idle = {
        behavior_order = [
          "screen-off"
          "lock"
          "lock-and-suspend"
        ];
        behavior = {
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 120.0;
          };
          lock = {
            action = "lock";
            enabled = true;
            timeout = 180.0;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            command = ''sh -c '${pkgs.wireplumber}/bin/wpctl status | sed -n "/Streams:/,\$p" | grep -q "\[active\]" || noctalia msg lock-and-suspend'';
            enabled = true;
            timeout = 300.0;
          };
        };
      };

      # ----- Shell Settings -----
      shell = {
        lang = "en-US";
        avatar_path = "${config.home.homeDirectory}/dotfiles/.face";
        settings_window_translucent = true;
        screen_time_enabled = true;
        polkit_agent = true;
        font_family = "Rubik";
        launcher = {
          layout = "full";
          width = 800;
          search_position = "top";
          default_view = "pinned";
          categories = false;
          show_settings_button = true;
          show_session_button = false;
          app_grid = false;
          track_usage = false;
          pinned = [
            "firefox"
            "dev.noctalia.luciole"
            "com.mitchellh.ghostty"
            "SONE"
            "com.discord.libdiscord"
          ];
          providers = {
            session.global = true;
            calculator.global = true;
          };
        };
        screen_corners = {
          enabled = true;
        };
        screenshot = {
          save_to_file = false;
          copy_to_clipboard = true;
          freeze_screen = true;
        };
        panel = {
          transparency_mode = "glass";
        };
      };

      # ----- Bar Settings -----
      bar.main = {
        position = "top";
        thickness = 48;
        capsule_thickness = 0.67;
        background_opacity = 0.6;
        margin_ends = 360;

        # ----- Monitor overrides -----
        monitor = {
          dp3 = {
            match = "DP-1";
            enabled = false;
          };

          dp2 = {
            match = "DP-3";
            enabled = false;
          };
        };

        # ----- Capsule Group(s) -----
        capsule_group = [
          {
            id = "g1";
            opacity = 0.6;
            members = [
              "caffeine"
              "brightness"
              "battery"
            ];
            enabled = true;
          }
          {
            id = "g2";
            opacity = 0.6;
            members = [
              "sysmon"
              "weather"
              "spacer"
              "workspaces"
              "spacer"
              "volume"
              "bluetooth"
              "network"
              "protonvpn"
            ];
          }
        ];

        # ----- Bar Widgets -----
        start = [
          "group:g1"
        ];
        center = [
          "group:g2"
        ];
        end = [
          "tray"
          "spacer"
          "clock"
          "notifications"
        ];
      };

      # ----- Weather Settings -----
      weather = {
        enabled = true;
        refresh_minutes = 15;
        unit = "metric";
        effects = true;
      };

      # ----- Theme Settings -----
      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-content";
        pure_black_dark = true;

        templates = {
          builtin_ids = [ "umbriel" ];
        };
      };

      # ----- Wallpaper Settings -----
      wallpaper = {
        enabled = false;
      };

      # ----- Plugin Settings -----
      plugins = {
        enabled = [
          "nilsonlinux/rss-notifier"
          "riversyx/noctaproton-vpn"
        ];
      };

      plugin_settings = {
        "nilsonlinux/rss-notifier" = {
          refresh_minutes = 1;
          feeds = [
            "https://diyhrt.coffee/api/v1/feed/stock.rss?only=restocks&region=EU"
            "https://diyhrt.coffee/api/v1/feed/stock.rss?only=restocks&shop=9"
          ];
        };
      };
    };
  };
}
