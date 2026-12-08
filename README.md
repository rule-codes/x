# x

Shared root namespace for the documents of X (formerly Twitter). It declares `X` and nothing else; a package named `x-y` extends it with `X.Y`.

## Laws

- `X` is an uninhabited namespace. A package named `x-y` declares `X.Y` beneath it and depends on this package.
