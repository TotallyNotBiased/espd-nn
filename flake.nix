{
  description = "nix environment for Jupyter using pip"; 

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
          };
        };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "wsl-jpy";

          buildInputs = with pkgs; [
            python311
            python311Packages.venvShellHook
            
            stdenv.cc.cc.lib
            zlib 
            glib  
          ];

          venvDir = "./.venv";

          postVenvCreation = ''
            unset SOURCE_DATE_EPOCH
            pip install --upgrade pip
            
            if [ -f requirements.txt ]; then
              echo "Dependencies found. Installing dependencies from requirements.txt..."
              pip install -r requirements.txt
            else
              echo "No requirements.txt found. Installing default Jupyter setup..."
              pip install jupyterlab ipykernel
            fi
          '';

          postShellHook = ''
            export LD_LIBRARY_PATH=/usr/lib/wsl/lib:${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib}/lib:${pkgs.glib.out}/lib:$LD_LIBRARY_PATH
            
            echo "   To start Jupyter:"
            echo "   jupyter lab --ip 0.0.0.0 --no-browser"
          '';
        };
      }
    );
}
