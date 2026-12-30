# blef

Checks a shell command before running it, and answers `run`, `ask` or `block`.

    brew install karishnu/tap/blef
    blef --setup

Needs macOS 15 or later, on Apple silicon or Intel.

`blef --setup` asks for **your own** Cloudflare account ID and API token and saves them in your macOS Keychain. Get both from the [Workers AI page](https://dash.cloudflare.com/?to=/:account/ai/workers-ai) under **Use REST API**. You can set `CLOUDFLARE_ACCOUNT_ID` and `CLOUDFLARE_API_TOKEN` instead.

    blef cat notes.txt          # only reads: runs straight away
    blef git push --force       # asks you first
    blef -n git push --force    # prints the decision, runs nothing

`blef --help` lists every answer.

- **Commands are sent to Cloudflare** unless a fixed rule already covers them. Obvious secrets are removed first, but not every secret can be recognised. Usage counts towards your own Cloudflare account.
- **It is a seatbelt, not a sandbox.** It can be wrong, and it is easy to get around on purpose.

Source, tests and an agent skill: [karishnu/blef](https://github.com/karishnu/blef). MIT licence.
