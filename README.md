# admin-portal

Admin portal for [lorenzo.loconsole.eu](https://lorenzo.loconsole.eu), live at [admin.loconsole.eu](https://admin.loconsole.eu).

It writes to the [personal-site](https://github.com/suntan6z/personal-site) repository. Local mode edits a sibling checkout of that repo.

```bash
# expected layout
#   github/admin-portal
#   github/personal-site   (with themes/trotter checked out)

npm install
npm run dev        # http://localhost:5180
npm test
npm run test:integration
```

`SITE_ROOT` overrides the site path. Secrets, deployment and recovery: [DEPLOY.md](DEPLOY.md).
