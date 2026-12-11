# Lumbridge

A personal world built on [RSPSApp/tsps](https://github.com/RSPSApp/tsps). This fork
tracks upstream, sends fixes back to it and carries custom content that stays here.

## Branches

| Branch | Holds | Based on |
| --- | --- | --- |
| `main` | An exact mirror of `upstream/main`. Never commit here. | `upstream/main` |
| `lumbridge` | This world: Docker, the Nix devshell, custom content, local tweaks. | `main`, merged in regularly |
| `fix/*`, `feat/*` | One upstream contribution each, opened as a PR to RSPSApp/tsps. | `upstream/main` |

Remotes: `origin` is `FelipeMalacarne/lumbridge`, `upstream` is `RSPSApp/tsps`.

## Run

```bash
nix develop          # or direnv with `use flake`
npm run setup        # after pulling upstream changes
yarn start           # http://localhost:3000, game port 43594
```

Set `WEBSOCKET_BIND_HOST=127.0.0.1` in the root `.env` to keep the world off the network.

## Take upstream changes

```bash
git fetch upstream
git switch main && git merge --ff-only upstream/main && git push origin main
git switch lumbridge && git merge main && git push origin lumbridge
npm run setup
```

## Contribute upstream

```bash
git switch -c fix/<topic> upstream/main
# change, verify in game, follow AGENTS.md and docs/progress/README.md
git push -u origin fix/<topic>
gh pr create -R RSPSApp/tsps --head FelipeMalacarne:fix/<topic>
```

Merge the branch into `lumbridge` if the world needs it before upstream merges it.

## Custom content

Keep it in the extension points, so upstream merges stay free of conflicts:

- Items: `server/data/definitions/custom-items.json`, ids from 50000
  ([docs/custom-content.md](docs/custom-content.md)).
- Locs, NPCs and models: the cache editor
  ([server/docs/agents/cache-editor.md](server/docs/agents/cache-editor.md)).
- Interfaces: [server/docs/agents/interfaces.md](server/docs/agents/interfaces.md).
- Behaviour: new files under `server/plugins/`, not edits to upstream files.
