# Balance website on Cloudflare Pages

This branch mirrors the public static build used at ctrlbalance.com after the December 10, 2026 migration. It is an archival branch, not an automatic deployment. It does not change the iOS app, DNS, or Cloudflare configuration.

From the repository root, run `bash cloudflare/build-pages.sh` (optionally specify a new output path as its argument). The default output is `cloudflare/pages-dist`. The output contains only the static website and its assets, with a custom 404 page. Do not upload the repository root.

The contact form is deliberately disabled in this build because the former API integration is unavailable. The contact page and privacy policy remain public. Cloudflare serves extensionless HTML routes, which the translator supports alongside the original filenames.
