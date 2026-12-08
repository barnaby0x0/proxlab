{
  description = "Terraform environment for Proxlab";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs { inherit system; }) system);

      terraformVersion = "1.17.3";
      terraformPlatforms = {
        x86_64-linux = {
          platform = "linux_amd64";
          hash = "sha256-wCDaPiuearFIQRkDS/5CM6orFmn8EOJFXt3tAgzNBRA=";
        };
        aarch64-linux = {
          platform = "linux_arm64";
          hash = nixpkgs.lib.fakeHash;
        };
      };

      vaultVersion = "2.2.2";
      vaultPlatforms = {
        x86_64-linux = {
          platform = "linux_amd64";
          hash = "sha256-VwDt8TkRNgmWL+Nxr30qU96Oy3INVF3Dm0PeIEUV08Q=";
        };
        aarch64-linux = {
          platform = "linux_arm64";
          hash = "sha256-uNOnYRzpltythwI1WJWj+GV9q3MxH9j38beX4lGropo=";
        };
      };

      mkHashicorp =
        {
          pkgs,
          pname,
          version,
          platform,
          hash,
          binaryName ? pname,
        }:
        pkgs.stdenv.mkDerivation {
          inherit pname version;

          src = pkgs.fetchurl {
            url = "https://releases.hashicorp.com/${pname}/${version}/${pname}_${version}_${platform}.zip";
            inherit hash;
          };

          nativeBuildInputs = [ pkgs.unzip ];
          sourceRoot = ".";
          installPhase = ''
            install -Dm755 ${pname} $out/bin/${binaryName}
          '';
        };

      mkTerraform =
        pkgs: system:
        let
          pname = "terraform";
          version = terraformVersion;
          binaryName = "terraform";
        in
        mkHashicorp {
          inherit pname binaryName;
          inherit pkgs;
          inherit version;
          inherit (terraformPlatforms.${system}) platform hash;
        };

      mkVault =
        pkgs: system:
        let
          pname = "vault";
          version = vaultVersion;
          binaryName = "vault";
        in
        mkHashicorp {
          inherit pname binaryName;
          inherit pkgs;
          inherit version;
          inherit (vaultPlatforms.${system}) platform hash;
        };
    in
    {
      formatter = forAll (pkgs: _: pkgs.nixfmt-tree);
      devShells = forAll (
        pkgs: system:
        let
          terraform = mkTerraform pkgs system;
          vault = mkVault pkgs system;
          lloadTemplateVars = pkgs.writeShellApplication {
            name = "lload-template-vars";
            runtimeInputs = [
              vault
            ];
            text = builtins.readFile ./scripts/load_vault.sh;
          };
          # loadVault = pkgs.writeShellApplication {
          #   name = "load-vault";
          #   text = builtins.readFile ./scripts/load_vault.sh;
          # };
          deployNew = pkgs.writeShellApplication {
            name = "deploy_new";
            runtimeInputs = [ terraform ];
            text = ''
              ${builtins.readFile ./scripts/functions.sh}
              deploy_new "$@"
            '';
          };
        in
        {
          default = pkgs.mkShell {
            packages =
              (with pkgs; [
                cowsay
                lolcat
              ])
              ++ [
                terraform
                vault
                lloadTemplateVars
                # loadVault
                deployNew
              ];

            shellHook = ''
              export VAULT_ADDR="$(pass vault/lab/VAULT_ADDR)"
              export VAULT_TOKEN="$(pass vault/lab/VAULT_ROOT_TOKEN)"
              vault login $(pass vault/lab/VAULT_ROOT_TOKEN) > /dev/null
              export TF_VAR_api_token=$(pass proxmox/terraform/api_token)
              export TF_VAR_proxmox_password="$(pass proxmox/password )" && export TF_VAR_proxmox_username="$(pass proxmox/username )"
              echo "Proxlab Terraform shell ready." | cowsay | lolcat
            '';
          };
        }
      );
    };
}
