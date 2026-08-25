# ML Drill

Bilingual (Hebrew / English) ML practice app. 218 questions, 14 domains, 4 difficulty levels.
One static folder — no server, no build step, no dependencies.

## Files

| file | what it is |
|---|---|
| `index.html` | the whole app: markup, styles, logic and the question bank, inlined |
| `manifest.webmanifest` | makes it installable as a home-screen app |
| `sw.js` | service worker — caches the app so it runs with no connection |
| `icon-*.png`, `apple-touch-icon.png`, `favicon-32.png` | app icons |
| `.nojekyll` | tells GitHub Pages to serve the folder as-is |

## Deploy to GitHub Pages

### Option A — one command (needs the `gh` CLI, logged in)

```bash
cd ml-drill
./deploy.sh            # creates the repo, pushes, and turns Pages on
```

Then wait ~60 seconds and open the URL it prints.

### Option B — no terminal

1. Go to https://github.com/new, name the repo `ml-drill`, make it **Public**, click **Create**.
2. On the new repo page click **uploading an existing file**, drag in *everything* from this folder, commit.
3. Go to **Settings → Pages**. Under *Source* pick **Deploy from a branch**, branch `main`, folder `/ (root)`, **Save**.
4. Wait about a minute. Your app is at `https://<your-github-username>.github.io/ml-drill/`.

`.nojekyll` and `.gitignore` start with a dot, so the GitHub upload page may hide them —
`.nojekyll` matters only if a filename ever starts with an underscore, which none here do. Skip it if it won't upload.

## Install it on your phone

Open the URL on the phone, then:

- **iPhone (Safari — it must be Safari, not Chrome):** Share button → *Add to Home Screen*.
- **Android (Chrome):** the *Install app* prompt appears on its own, or menu → *Add to Home screen*.

It then opens fullscreen with no browser chrome, keeps your progress, and works with no signal.

## Turning on AI grading for written answers

Written answers are self-graded against a rubric by default — that needs nothing.
To have a model grade them instead, open **Settings** in the app and pick a provider:

| provider | where to get a key | free? |
|---|---|---|
| `gemini` | https://aistudio.google.com/apikey | yes, generous free tier |
| `openai` | https://platform.openai.com/api-keys | no, pay per use |
| `anthropic` | https://console.anthropic.com/settings/keys | no, pay per use |

The key is stored in your browser's `localStorage` on that device only. It is never in this repo
and never sent anywhere except to the provider you picked. **Do not commit a key into this repo** —
it would be public.

## Updating the questions

The bank lives inside `index.html` as a JSON array assigned to `const QUESTIONS`.
Edit it there, or regenerate `index.html` from `questions.json` if you kept the build script.
After you push a change, the app picks it up on the *second* launch — the service worker serves the
cached copy first and refreshes in the background. Bump `VERSION` in `sw.js` to force it sooner.
