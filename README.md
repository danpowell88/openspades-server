# openspades-server

[piqueserver](https://github.com/piqueserver/piqueserver) (Ace of Spades **0.75** server, the protocol used
by [OpenSpades](https://openspades.yvt.jp/) and BetterSpades) in a small image, built on GitHub Actions
from PyPI (`piqueserver[from]` 1.4.2 on Python 3.12).

Image: `ghcr.io/danpowell88/openspades-server:latest` (rebuilt on push and weekly).

```sh
docker run -d --name aos -p 32887:32887/udp -v /path/to/aos:/data ghcr.io/danpowell88/openspades-server:latest
```

On first start piqueserver's default config (`config.toml`, `maps/`, `scripts/`) is copied into `/data`;
edit `config.toml` (name, game mode, map rotation, passwords, `master = true` to list publicly).
Runs as a non-root user and works with `--read-only --tmpfs /tmp --cap-drop=ALL`.
