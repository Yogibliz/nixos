{ inputs, ... }:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;
    discord.phoenix = {
      patch.enable = true;
      enable = true;
      clientMod = "sunbird";
    };
    config = {
      frameless = false;

      plugins.sunbird = {
        always-expand-roles.enable = true;
        always-super.enable = true;
        better-folders.enable = true;
        bigger-stream-preview.enable = true;
        clear-urls.enable = true;
        dearrow.enable = true;
        disable-call-idle.enable = true;
        emoji-spam.enable = true;
        fakenitro.enable = true;
        game-activity-toggle.enable = true;
        gif-paste.enable = true;
        gif-provider-switcher.enable = true;
        ignore-calls.enable = true;
        message-logger.enable = true;
        more-quick-reactions.enable = true;
        no-ads.enable = true;
        no-f1.enable = true;
        no-telemetry.enable = true;
        notification-volume.enable = true;
        pin-dms.enable = true;
        taptap.enable = true;
        voice-indicator.enable = true;
      };

      # Old Equicord plugins
      # plugins = {
      #   betterGifPicker.enable = true;
      #   gifProviderSwitcher.enable = true;
      #   fakeNitro.enable = true;
      #   alwaysTrust.enable = true;
      #   crashHandler.enable = true;
      #   disableDeepLinks.enable = true;
      #   expressionManager.enable = true;
      #   fakeProfileThemes.enable = true;
      #   fixCodeblockGap.enable = true;
      #   fixSpotifyEmbeds.enable = true;
      #   messageLogger = {
      #     enable = true;
      #     ignoreBots = false;
      #   };
      #   moreQuickReactions.enable = true;
      #   mutualGroupDms.enable = true;
      #   newGuildSettings = {
      #     enable = true;
      #     messages = 1;
      #   };
      #   noF1.enable = true;
      #   noMosaic.enable = true;
      #   noTrack.enable = true;
      #   pinDms = {
      #     enable = true;
      #     userBasedCategoryList = {
      #       "520940798578262036" = [
      #         {
      #           id = "mvlrwocc9y";
      #           name = "Most common";
      #           color = 10070709;
      #           collapsed = false;
      #           channels = [
      #             "686962904058167408"
      #             "768095830065283092"
      #             "525649044492648449"
      #           ];
      #         }
      #       ];
      #     };
      #   };
      #   quickReply.enable = true;
      #   settings.enable = true;
      #   shikiCodeblocks = {
      #     enable = true;
      #     theme = "https://cdn.jsdelivr.net/gh/shikijs/textmate-grammars-themes@bc5436518111d87ea58eb56d97b3f9bec30e6b83/packages/tm-themes/themes/tokyo-night.json";
      #     useDevIcon = "COLOR";
      #   };
      #   supportHelper.enable = true;
      #   unlockedAvatarZoom.enable = true;
      #   usrbg.enable = true;
      #   voiceMessages.enable = true;
      #   volumeBooster.enable = true;
      #   webContextMenus.enable = true;
      #   webKeybinds = {
      #     enable = true;
      #     overrideCommonKeybinds = true;
      #   };
      #   webScreenShareFixes.enable = true;
      #   whoReacted.enable = true;
      # };
    };
  };
}
