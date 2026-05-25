# hermes-lmstudio-fix

A standalone patch that restores LM Studio compatibility in [NousResearch Hermes Agent](https://github.com/NousResearch/hermes-agent).

## The bug

LM Studio's OpenAI-compatible server lives at `http://127.0.0.1:1234/v1`, but many users, and the LM Studio UI itself, hand out the bare root form `http://127.0.0.1:1234`. Hermes treats that URL as-is, so requests land on `/chat/completions` at the bare root instead of under `/v1`, and LM Studio returns empty completions. The symptom is simple: chat in Hermes against LM Studio appears to do nothing or returns empty messages.

## The fix

This patch normalizes bare loopback URLs by appending `/v1` at three runtime layers: the auxiliary client, the runtime provider resolver, and the main `run_agent.py` client constructor. URLs that already include a path are passed through untouched.

## Who needs this

You need this if you:

- run Hermes Agent through Pinokio or your own `git clone`
- point Hermes at LM Studio
- use the bare root LM Studio URL form instead of a `/v1` URL

## Requirements

- bash
- git
- an existing Hermes Agent checkout

## Quick install

```bash
git clone https://github.com/nomaditsu/hermes-lmstudio-fix.git ~/dev/hermes-lmstudio-fix
cd ~/dev/hermes-lmstudio-fix
./apply.sh
```

`apply.sh` defaults to the Pinokio Hermes path. For a custom Hermes checkout, run `./apply.sh /path/to/hermes-agent/app`.

## Reverting

```bash
./revert.sh
```

`revert.sh` accepts the same optional positional path argument as `apply.sh`.

## Upstream drift

This patch was generated against Hermes at SHA `dd0923bb89ed2dd56f82cb63656a1323f6f42e6f` and is expected to apply cleanly against `main` as of May 25, 2026. Hermes upstream is actively evolving. If `apply.sh` fails with a conflict, upstream has touched the same lines. File an issue or wait for a regenerated patch. The repo's CI (Phase 2) will surface this automatically.

## License

MIT.

## Credits

Investigation and fix by **Raymond de Guzman** ([@nomaditsu](https://github.com/nomaditsu)).
