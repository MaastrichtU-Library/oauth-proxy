# DSRI oauth-proxy: official OpenShift oauth-proxy + DSRI login and error pages.
# Base image matches the PROD cluster version (OKD 4.21).
FROM quay.io/openshift/origin-oauth-proxy:4.21

# DSRI login and error pages.
# Used in the templates with: --custom-templates-dir=/pages
COPY --chmod=644 pages/ /pages/

# Settings that are the same for every app
ENTRYPOINT ["/usr/bin/oauth-proxy", \
  "--http-address=:4180", \
  "--https-address=", \
  "--provider=openshift", \
  "--cookie-secret-file=/cookie/secret", \
  "--cookie-expire=24h", \
  "--custom-templates-dir=/pages", \
  "--skip-provider-button"]