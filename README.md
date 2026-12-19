# Runner OpenAPI documents

Request and response contracts for Livepeer runner capabilities, served at
`https://openapi.edge.eliteencoder.net/runners/<runner>/<capability>.json`. Catalog
registrations point `endpoints.<name>.openapi_url` here, so a gateway can check the
exact path, model and body a capability accepts.

Each document names the OpenAI-convention path to POST to the runner URL from
discovery, for example `/v1/images/generations` with
`model: black-forest-labs/FLUX.2-klein-4B`.

## Update

The ComfyStream documents are generated, not edited by hand. From a ComfyStream
checkout:

```sh
python scripts/export_catalog_openapi.py --output <this repo>/runners/comfystream
```

Then commit and deploy with `platformctl deploy`.
