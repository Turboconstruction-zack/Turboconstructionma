# Push to GitHub (one-time setup)

Repo: https://github.com/Turboconstruction-zack/Turboconstructionma

## Step 1 — Add SSH key to GitHub (2 minutes)

1. Sign in to GitHub as **Turboconstruction-zack**
2. Open **Settings → SSH and GPG keys → New SSH key**
3. Title: `MacBook Turbo Construction`
4. Key type: **Authentication Key**
5. Paste the **entire** public key from Terminal:

```bash
cat ~/.ssh/turbo_construction_github.pub
```

6. Click **Add SSH key**

## Step 2 — Push the site

```bash
cd "/Users/zacharydieujuste/Desktop/Turbo Construction/Turbo Construction Developer"
chmod +x push-to-github.sh
./push-to-github.sh
```

Or manually:

```bash
git push -u origin main
```

## If SSH test fails first

```bash
ssh -i ~/.ssh/turbo_construction_github -T git@github.com
```

You should see: `Hi Turboconstruction-zack! You've successfully authenticated...`

## Do not use

- Your GitHub **password** for `git push` (not supported)
- Account **zodzod11** (no access to this repo)

## HTTPS + token (alternative)

If you prefer HTTPS instead of SSH:

1. Create a **Personal access token (classic)** with `repo` scope on Turboconstruction-zack
2. Run `git push -u origin main`
3. Username: `Turboconstruction-zack`
4. Password: paste the **token**
