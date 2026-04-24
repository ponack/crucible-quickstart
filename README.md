# crucible-quickstart

A ready-to-run OpenTofu stack for the [Crucible IAP](https://github.com/ponack/crucible-iap) quickstart. Uses the `random` provider so you can try the plan → confirm → apply lifecycle without any cloud credentials.

## Use this template

1. Click **Use this template → Create a new repository** on GitHub. Pick any name — `crucible-quickstart` is fine.
2. In Crucible IAP (Dashboard → **Create your first stack**), fill in:

   | Field | Value |
   | --- | --- |
   | Name | `quickstart` |
   | Tool | `opentofu` |
   | Repo URL | your new repository's HTTPS URL |
   | Branch | `main` |
   | Working directory | `/` |
   | Auto-apply | off |

3. Click **Create stack**, then **Trigger tracked run** on the stack page.

Crucible plans the stack, waits for you to click **Confirm**, then applies. State is stored in Crucible's built-in HTTP backend — the `backend "http" {}` block in `versions.tf` is intentionally empty; Crucible injects the credentials automatically when the runner starts.

## What it does

Creates two synthetic resources and emits their values as outputs:

- `random_pet.name` — a two-word pet name (e.g. `happy-lemur`)
- `random_integer.port` — a random integer in the range `1024..9999`

After apply, the stack detail page → **Outputs** tab shows:

```text
service_name = "happy-lemur"
service_port = 7341
```

## Next steps

- **Trigger a change**: edit `main.tf` (e.g. change `separator = "-"` to `"_"`), push to `main`, and see Crucible plan the change automatically (requires a webhook — see the Crucible quickstart, Step 6).
- **Add a policy**: in Crucible → Policies, attach a post-plan Rego policy to the stack to warn or block based on plan content.
- **Move to real infrastructure**: swap this repo's `main.tf` for your cloud provider of choice and enable per-stack OIDC federation so Crucible mints short-lived cloud credentials for each run — no static secrets required.

See [`docs/quickstart.md`](https://github.com/ponack/crucible-iap/blob/main/docs/quickstart.md) in the Crucible repo for the full walkthrough.

## License

MIT — see [`LICENSE`](LICENSE). Use this as a starting point for your own stacks.
