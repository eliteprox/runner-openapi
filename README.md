# Runner OpenAPI documents

Request and response contracts for Livepeer runner apps, served by the Hickory project
`openapi` at `https://openapi.edge.eliteencoder.net/runners/<runner>/<commit>/`. Runners
advertise a document's address as `openapi_url` in discovery, so a gateway can check the
exact path, model and body an app accepts before paying for a call.

Each commit has a folder of its own that never changes once published: one
`<app>.openapi.json` per app and a `manifest.json` mapping each model to its document and
SHA-256. Paths are relative to the app's URL from discovery; for example the
`flux-image` app takes `POST /v1/images/generations` with
`model: black-forest-labs/FLUX.2-klein-4B`.

## Publish

ComfyStream's documents are generated, never edited by hand: see "Advertise the OpenAPI
document" in ComfyStream's `docs/voice-agent.md`. Then commit here and deploy with
`platformctl deploy --project openapi --env production --ref <commit> --wait`, approve the
release with its proof, and promote it.
