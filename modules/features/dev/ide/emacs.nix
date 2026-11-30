{
  flake.modules.homeManager.emacs =
    { pkgs, ... }:
    {
      programs.emacs = {
        enable = true;
        package = pkgs.emacs-pgtk;
        extraPackages =
          epkgs: with epkgs; [
            mu4e
            treesit-grammars.with-all-grammars
          ];
      };

      xdg.mimeApps.defaultApplications = {
        "text/plain" = [ "emacsclient.desktop" ];
        "text/markdown" = [ "emacsclient.desktop" ];
      };

      home.packages = with pkgs; [
        gnumake
        coreutils
        clang
        ripgrep
        fd
        pandoc
        shellcheck
        ispell
        cmake
        libtool
        nodejs
        sqlite
        hunspell
        hunspellDicts.en-us-large
        hunspellDicts.pl_PL
        texliveFull
        ghostscript
        mupdf
        poppler
        zip

        mu

        pinentry-curses

        imagemagick
        maim
        graphviz
      ];
      services = {
        emacs.enable = true;
      };
      programs.zsh.initContent = ''
        export PATH="$HOME/.emacs.d/bin:$PATH"
      '';
      #   programs = {
      #     msmtp.enable = true;
      #     mbsync = {
      #       enable = true;
      #       extraConfig = ''
      #         # First section: remote IMAP account
      #         IMAPAccount fastmail
      #         Host imap.fastmail.com
      #         Port 993
      #         UserCmd "pass mail/fastmail/login"
      #         PassCmd "pass mail/fastmail/password"
      #         TLSType IMAPS
      #         TLSVersions +1.2

      #         IMAPStore fastmail-remote
      #         Account fastmail

      #         # This section describes the local storage
      #         MaildirStore fastmail-local
      #         Path ~/Maildir/
      #         Inbox ~/Maildir/INBOX
      #         # The SubFolders option allows to represent all
      #         # IMAP subfolders as local subfolders
      #         SubFolders Verbatim

      #         # This section a "channel", a connection between remote and local
      #         Channel fastmail
      #         Far :fastmail-remote:
      #         Near :fastmail-local:
      #         Patterns *
      #         Expunge None
      #         CopyArrivalDate yes
      #         Sync All
      #         Create Near
      #         SyncState *
      #       '';
      #     };
      #     password-store.enable = true;
      #   };
      # };
    };
}
