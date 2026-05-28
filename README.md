# Elements of Digital Java Skills Development

Static site for EDJSD converted from HTML to PHP.

## What this repo contains
- `index.php`, `about.php`, `contact.php`, `program.php`
- `css/`, `js/`, `img/`

## How to publish to GitHub
1. Create a new empty repository on GitHub (via https://github.com/new). Do not initialize with a README.
2. In this project folder on your machine open PowerShell and run the included script:

```powershell
.\push_to_github.ps1
```

3. When prompted, paste the HTTPS repo URL (e.g. `https://github.com/username/repo.git`).

Alternatively, run these commands manually from the project root:

```powershell
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/username/repo.git
git push -u origin main
```

## Notes
- The PowerShell script requires `git` to be installed and available in `PATH` and will attempt to push to the remote you provide.
- Replace `username/repo.git` with your repository URL.

---

If you want, I can initialize the repo here and create a remote on your behalf (you'll need to provide a GitHub token), or guide you through the GitHub UI steps.