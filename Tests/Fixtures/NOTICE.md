# Notice

`api.yml` and `mapi.yml` in this folder are Knock's description of its API and of its Management API, copied from
https://github.com/knocklabs/docs, where they stand on `main` at `data/specs/api/openapi.yml` and
`data/specs/mapi/openapi.yml`; `api.yml` and `mapi.yml` are only their names here.

That repository is licensed under the MIT License, Copyright (c) 2023 Knock Labs, Inc. Its licence stands unchanged in
`LICENSE` in this folder.

The weekly update (`.github/workflows/update.yml`) copies the two files again, from the addresses in `source.json`, so
the history of each says when its copy was made; the update stops when the licence text changes. The files are not
changed by us.

## Corrections

The generator reads the descriptions with the corrections of the profiles. No description is changed.

| Correction | Source |
|---|---|
| The references to the schemas `Notify Request`, `Notify Response` and `Cancel Request` write the space as `%20` | a URI reference holds no space (RFC 3986) |
| The paths below `/v1/objects/{collection}/{id}` name that parameter `{object_id}`, as the other paths at the same place do | the other paths of the same description |
| The `204` replies of five deletes of the Management API have no body | a reply with status 204 has none (RFC 9110, 15.3.5) |

## Added by hand

The headers `X-Knock-User-Token` and `X-Knock-Branch` are not in the description. Knock's documentation in the same
repository names them (`content/__api-reference/content.mdx`, `content/version-control/branches.mdx`), and so it does
the hosts of the region `eu`, which the description lists as servers.
