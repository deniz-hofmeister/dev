# Spotify

Standalone user-profile installation, following `../steam`.

```sh
nix profile add path:/home/dev/repos/dev/packages/spotify
spotify
```

Run without installing into the profile:

```sh
nix run path:/home/dev/repos/dev/packages/spotify
```

After editing the flake or updating its lock, update the installed package:

```sh
nix flake update --flake path:/home/dev/repos/dev/packages/spotify
nix profile upgrade spotify
```
