# Network Intelligence Pakistan (MVP)

## 1. Put it online (free)
Unzip. On a computer, drag the `nip` folder onto https://app.netlify.com/drop (sign in to keep the site).

## 2. Turn on comparisons
Create a free project at https://supabase.com, run `schema.sql` in its SQL Editor, put the project URL and anon key in `config.js`, then upload the folder again.

## 3. Install on iPhone
Open the link in Safari, tap Share, then Add to Home Screen.

## Before a public launch
- Check Cloudflare's terms for using speed.cloudflare.com as a test server; its support for third-party apps is not guaranteed.
- Anyone can submit fake results with the public key. Add rate limiting and bot checks before trusting comparisons.
- Add a privacy policy: results, city and a random device ID are stored.

## Not built yet
Accounts, map, community reports, achievements, recommendations, admin panel, ads. Uses plain HTML/JS instead of React, so there is no build step.
live
