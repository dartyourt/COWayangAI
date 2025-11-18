# COWayangAI — wayangai (AI models)

Repository for AI models and microservices for the Co-Wayang AI project.


This repository folder is intended to hold AI model development for the project.

Structure:
- data/ (do not commit large datasets) 
- train/ - training scripts & configs
- service/ - inference API (FastAPI) & Dockerfile
- models/ - saved models (ignored by git)

See `CoWayangAI` repo for frontend + integration code.

## How to add this folder to a new GitHub repo

We recommend creating a separate repo for models & service. To push this folder to the GitHub repo `https://github.com/dartyourt/COWayangAI.git` run the script `push-to-remote.cmd` or follow the manual steps:

Windows (cmd.exe):

```
cd wayangai
git init
git add .
git commit -m "Initial commit: wayangai skeleton"
git branch -M main
git remote add origin https://github.com/dartyourt/COWayangAI.git
git push -u origin main
```

If your GitHub account requires a Personal Access Token (PAT) for authentication over HTTPS, follow this form when pushing:

```
git push https://<USERNAME>:<TOKEN>@github.com/dartyourt/COWayangAI.git main
```

Notes:
- Do NOT commit model weights or large datasets. Use DVC/S3/HF for heavy artifacts.
- Add `.gitignore` to avoid committing `models/` and `data/`.

## Next steps (suggested)
- Create training scripts in `train/`.
- Create inference microservice in `service/` (FastAPI). Add `Dockerfile` and `requirements.txt`.
- Use the `push-to-remote.cmd` script for convenience if you want to quickly set the remote and get started.
>>>>>>> 4788d1c (Initial commit: wayangai skeleton)
