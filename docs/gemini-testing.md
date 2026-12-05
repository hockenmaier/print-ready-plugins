# Install and check Print Ready in Gemini CLI

Gemini CLI runs in a terminal on your computer. A Google account signs you into Gemini. Print Ready account sign-in is a separate, optional step for the private model library. The Gemini website uses a separate custom MCP app connection rather than installing this repository extension. See the web-app note below.

## Find the gallery listing

1. Open https://geminicli.com/extensions/ in Chrome.
2. Search for `print-ready`. Also try `Print Ready`, `OpenSCAD` and `hockenmaier` if the gallery search supports them.
3. Open the matching result and check that its repository is https://github.com/hockenmaier/print-ready-plugins.
4. Record the check date, listing URL, displayed version and result. A repository link or a Google search result alone does not confirm a gallery listing.

The gallery documents a daily crawl of public GitHub repositories tagged `gemini-cli-extension` with `gemini-extension.json` at the root. Allow at least a full crawl after publication. If it is absent, check the repository is public, the topic is present, the root manifest is valid and the name and version are correct. Direct installation works independently of gallery discovery.

Print Ready's listing was verified on December 5, 2026 at https://geminicli.com/extensions/?name=hockenmaierprint-ready-plugins. The gallery can show an older version while a repository update is awaiting indexing. Check the installed extension manifest and `get_capabilities` separately.

## Check your Google access

Google moved consumer access, including free accounts and Google AI Pro/Ultra subscriptions, to Antigravity CLI on June 18, 2026. Gemini CLI remains available with a supported Gemini Code Assist Standard/Enterprise license or paid Gemini/Vertex API access. An ordinary personal Google login is no longer enough for a new Gemini CLI modeling session. See [Google's transition announcement](https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/).

This package is verified with Gemini CLI. Antigravity uses its own plugin format and has not been tested with these files. If you use a consumer Google account, read the transition documentation before choosing a client. Do not assume the Gemini extension installation command installs an Antigravity plugin.

## Install Gemini CLI for the first time

Install Node.js 20 or newer and Git if they are missing. In Windows Terminal or PowerShell, run:

```sh
npm install -g @google/gemini-cli
gemini --version
gemini extensions install https://github.com/hockenmaier/print-ready-plugins
gemini
```

Review the extension and MCP access prompt. Choose the authentication method supported by your license. With supported enterprise Google access, use your normal Chrome session for browser sign-in. Paid API users should follow the official Gemini CLI authentication instructions and configure their key locally. Do not paste API keys or credentials into a chat. Consumer Google sign-in does not provide the discontinued Gemini CLI allowance.

Restart Gemini after installing or updating extensions. Inside Gemini, run:

```text
/extensions list
/mcp
```

Confirm `print-ready` is enabled and the Print Ready MCP server connects to `https://api.printreadyparts.com/mcp`. Ask Gemini to call `get_capabilities` and report the actual service version and environment.

## Test a part

Ask:

> Use Print Ready to make a 40 by 20 by 6 mm PLA plate with a centered 6 mm through-hole. Put its flat bottom at Z=0. Show the actual geometry preview and give me the STL download link.

Confirm the returned model is ready, the preview matches the plate and the STL downloads. Ask for the editable SCAD and another camera view. Gemini CLI may provide file links instead of an embedded interactive viewer. Record the actual behavior. Do not treat successful package installation as a completed modeling test.

The production service does not accept Gemini CLI local OAuth callbacks. Test guest creation and downloads first. Private library sign-in requires a separately promoted service update and a real browser sign-in check. Dev permits a separate local callback test. Record these results separately. Report the Gemini CLI version, extension version, service version, exact error and time when a step fails.

## Test Gemini Neon and image workflows

Update the installed extension before opening a fresh conversation:

```sh
gemini extensions update print-ready
gemini --model gemini-4-neon
```

Use `/model` to inspect the selected model. Neon availability depends on your Google access and the client. A model-access error does not establish an extension installation failure. Google's [Neon model page](https://aistudio.google.com/models/neon) identifies the API model as `gemini-4-neon`; the [CLI model guide](https://geminicli.com/docs/cli/model/) describes model selection.

First ask Gemini to call `get_capabilities` and `get_colored_reliefs_skill`. Check the actual environment and service version. The installed package contains the same colored relief skill. It requires the host's image-generation tool before tracing. Neon model selection does not install that tool, and Print Ready does not generate the artwork itself. If no image-generation tool is available, record that limitation and stop the relief test before tracing.

When image generation is available, ask:

> Use Print Ready's colored relief workflow to make a 60 mm wide flower badge in blue, green, yellow and white. Start by generating flat four-ink artwork with a hot-magenta #FF00FF margin outside the flower's cut line. Inspect the full exported PNG, refine it with the ordered palette, check the flattened outline and colors, and build the relief. Show the actual geometry preview and provide STL and Bambu-compatible 3MF downloads.

Confirm the original generated PNG reaches the refinement tool at its full exported size. Check `artwork.input_size_px` and `artwork.sampled_size_px`, the clear canvas, footprint, palette and small gaps. Inspect the final geometry and open both downloads in a slicer. Record image generation, PNG transfer, refinement, model creation, preview, STL download and 3MF import as separate results.

For a supplied reference, attach it to the image-generation call. Send the generated artwork to Print Ready. For a placement illustration, use the user's reference and a real Print Ready render with the host's image editor, and keep that illustration separate from the geometry preview.

## Gemini web and mobile apps

Google now documents custom MCP app connections in [Connected Apps](https://support.google.com/gemini/answer/17209137?hl=en). The web app accepts an MCP server URL; it does not load this repository's extension or local skills. The production endpoint is `https://api.printreadyparts.com/mcp` and the development endpoint is `https://dev.printreadyparts.com/mcp`.

This route has not completed Print Ready host acceptance. Print Ready currently permits ChatGPT and Claude hosted OAuth callbacks and dev loopback callbacks, so a Gemini web OAuth connection can fail during registration. Do not treat the CLI gallery listing as web-app compatibility. If a connection succeeds with guest tool access, fetch `get_print_ready_skill` and `get_colored_reliefs_skill` before testing. Keep any required callback correction and actual Neon/image-transfer testing separate from repository installation.

## Update or remove

Run these commands in the terminal outside an active Gemini conversation:

```sh
gemini extensions update print-ready
gemini extensions uninstall print-ready
```

For a dev test, clone this repository and install the `plugins/gemini-dev` folder with `gemini extensions install ./plugins/gemini-dev`. It uses the dev service and identity `print-ready-dev`. Keep production and dev test evidence separate.

Sources: [installation](https://geminicli.com/docs/get-started/installation/), [authentication](https://geminicli.com/docs/get-started/authentication/), [extension reference](https://geminicli.com/docs/extensions/reference/), [gallery publishing](https://geminicli.com/docs/extensions/releasing/).
