{pkgs}: {
# 1. Update the channel to 24.11 (the latest stable Nix release)
  channel = "stable-24.11"; 

  packages = [
    # 2. Use nodejs_22 which will now point to a 22.12+ version
    pkgs.nodejs_22
    pkgs.firebase-tools
  ];

  idx.extensions = [
    "svelte.svelte-vscode"
    "vue.volar"
  ];

  idx.previews = {
    previews = {
      web = {
        command = [
          "npm"
          "run"
          "dev"
          "--"
          "--port"
          "$PORT"
          "--host"
          "0.0.0.0"
        ];
        manager = "web";
      };
    };
  };
}