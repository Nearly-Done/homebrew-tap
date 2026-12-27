# Nearly Done Homebrew tap

[Homebrew](https://brew.sh/) packages for Nearly Done projects.

```sh
brew install nearly-done/tap/<name>
```

## Packages

| Name | What it is | Platforms |
| --- | --- | --- |
| [`shapemason`](https://shapemason.com/) | Turns vector art and mesh files into CAD files and prepares them for 3D printing | macOS, Linux (x86_64 and arm64) |

## Updating

```sh
brew update
brew upgrade <name>
```

## Maintaining

Each project's release writes its own file in `Formula/` or `Casks/`, so please
don't edit those by hand. This README is edited here: add a row to the table
when a project ships its first package.
