# Hash Path Action

A GitHub Action that produces a deterministic SHA-256 hash of a file or directory — including file names, directory structure, and file contents. Useful for cache keys, change detection, and artifact fingerprinting.

## Usage

```yaml
- uses: your-org/hash-path-action@v1
  id: hash
  with:
    path: src/

- run: echo "Hash is ${{ steps.hash.outputs.hash }}"
```

### Cache key example

```yaml
- uses: your-org/hash-path-action@v1
  id: src-hash
  with:
    path: src/

- uses: actions/cache@v4
  with:
    path: ~/.cache/build
    key: build-${{ steps.src-hash.outputs.hash }}
```

## Inputs

| Name   | Required | Default | Description          |
|--------|----------|---------|----------------------|
| `path` | No       | `.`     | Path to hash         |

## Outputs

| Name   | Description    |
|--------|----------------|
| `hash` | SHA-256 hash   |

## How it works

The action uses `tar` with deterministic flags (`--sort=name`, fixed mtime/owner/group/mode) piped into `sha256sum`. This ensures the hash is stable across machines and environments regardless of filesystem metadata.

## License

MIT
