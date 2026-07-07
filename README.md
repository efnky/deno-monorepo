# deno-monorepo

Deno workspace. The actual HTTP service lives in a **subdirectory**, not the root:

- root `deno.json` — workspace manifest only (no entrypoint, no `main.ts`)
- `services/api/` — the real Deno service (`deno.json` + `main.ts`)

Run locally:

```
deno task --cwd services/api start
# or
cd services/api && deno task start
```

Purpose: exercise komuta's **ROOT-ONLY** language detection — the root has a
workspace `deno.json` but no runnable entrypoint; the service is under
`services/api/`. If detection does not descend into subdirectories, the build
has no `main.ts` at root to run.
