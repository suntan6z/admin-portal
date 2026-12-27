# hugo-admin

Admin portal for [lorenzo.loconsole.eu](https://lorenzo.loconsole.eu), live at [admin.loconsole.eu](https://admin.loconsole.eu).

It writes to the [hugo-site](https://github.com/suntan6z/hugo-site) repository. Local mode edits a sibling checkout of that repo.

```bash
# expected layout
#   github/hugo-admin
#   github/hugo-site   (with themes/hugo-theme checked out)

npm install
npm run dev        # http://localhost:5180
npm test
npm run test:integration
```

`SITE_ROOT` overrides the site path. Secrets, deployment and recovery: [DEPLOY.md](DEPLOY.md).
