# learn-azure-bicep-actions

Companion repo for **Learn Azure, Level 2: deploy Bicep with GitHub Actions** on [vikigandhi.com](https://vikigandhi.com/blog/azure/).

- `main.bicep`: a storage account and a free (F1) web app
- `.github/workflows/deploy.yml`: what-if on every pull request, deploy on every push to `main`

GitHub signs in to Azure with OpenID Connect, so no password or key is stored here.
