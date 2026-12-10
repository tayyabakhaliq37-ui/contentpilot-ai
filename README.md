# ContentPilot AI — EEIT

Cloudflare Worker deployment for the ContentPilot AI app.

## Deploy with Cloudflare Workers Builds

1. In Cloudflare, open **Workers & Pages** → **Create application** → **GitHub**.
2. Connect the GitHub account and choose `tayyabakhaliq37-ui/contentpilot-ai`, branch `main`.
3. Keep the root directory as `/`. Leave the build command empty. Use the default deploy command `npx wrangler deploy`.
4. The Worker name must be `contentpilot-ai` (it must match `wrangler.jsonc`).
5. Select **Save and Deploy**.

The site is served from `public/index.html`; the API is served at `/api/index`.

## Add runtime secrets

After the first deployment, open the Worker → **Settings** → **Variables and Secrets** and add these as secrets:

- `GEMINI_API_KEY` — key from Google AI Studio
- `SUPABASE_URL` — Supabase project URL
- `SUPABASE_SERVICE_KEY` — Supabase secret key (never expose in browser or GitHub)
- `ACCESS_KEY` — create a separate long random password for protecting this app's API

Save and redeploy if Cloudflare prompts you.

## Connect the app

1. Open the deployed `https://contentpilot-ai.<your-subdomain>.workers.dev` address.
2. Go to **Institute settings** → **AI backend connection**.
3. Leave Backend address blank because the app and API share the same site.
4. Enter the exact `ACCESS_KEY` you saved in Cloudflare, then select **Save and reconnect**.

## Daily generation

The Wrangler configuration schedules the Worker at 19:00 UTC (12:00 AM Pakistan time) and 19:30 UTC as a backup. The job skips the second run if today's post already exists.

## Notes

- Never commit API keys or secrets to GitHub.
- Gemini and Supabase free-tier limits and provider terms can change.
- The app must pass live health, AI generation, database persistence, and scheduled-job checks before it is considered production-ready.
