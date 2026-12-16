# oauth-proxy

OpenShift oauth-proxy with DSRI login and error pages.

## What's in the image

- Base: `quay.io/openshift/origin-oauth-proxy:4.21` (matches the prod cluster, OKD 4.21)
- `pages/sign_in.html`: DSRI login page ("Log in with your UM account")
- `pages/error.html`: DSRI error page (no access to the project, access denied, other login errors)

The pages are copied to `/pages` in the image. The templates use them with:

```
--custom-templates-dir=/pages
```

## Build and push

```bash
docker build -t ghcr.io/maastrichtu-library/oauth-proxy:4.21 .
docker push ghcr.io/maastrichtu-library/oauth-proxy:4.21
```

Check the pages are in the image:

```bash
docker run --rm --entrypoint ls ghcr.io/maastrichtu-library/oauth-proxy:4.21 -l /pages
```

## After a prod cluster upgrade

1. Check the prod version: `oc get clusterversion`
2. Change the `FROM` tag in the Dockerfile to that version, for example `4.22`
3. Build and push with the new tag, and update `OAUTH_PROXY_IMAGE` in the templates

## Editing the pages

The `{{ }}` parts are filled in by oauth-proxy. Keep the `{{if}}`, `{{else if}}`, `{{else}}` and `{{end}}` lines in `error.html` exactly as they are. The logo is embedded in both pages as base64.
