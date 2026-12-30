# Agent guidance

This repository contains the JSON Tag Settings variable template for the client-side Google Tag
Manager. The JSON Tag template and the library are in `json-tag`; keep both repositories next to
each other.

- With every library release, set the default of `libraryVersion` in `template.tpl` to the new
  version. The Git tag in `json-tag` must exist first, because jsDelivr serves the file from it.
- When a setting needs a newer library, name the version in its help text.
- New settings must also be returned in the template code. Existing variables do not contain them
  until they are saved again, so the JSON Tag template must handle missing values.
- After a change, run `node --test test/transport.test.cjs` in `json-tag`. It checks both templates.
- Releases and version rules are described in `AGENTS.md` of `json-tag`.

Never push, tag or release without explicit approval.
