# Bounded static-page deployment — publication resumed by owner

**Completed on 2026-11-01:** <https://pettrainer.chatty-pal.com/> is public.
Only the dedicated static directory, new vhost/symlink and target certificate
lineage were introduced. HTTPS/redirect/content identity/anchors and target
renewal dry-run passed; all seven existing vhost fingerprints and the three
existing app-container IDs/start times were unchanged. See notes.md for evidence
and limits. The rollback below remains a runbook, not a claim that production
rollback was simulated. No further server changes are pending for this task.

## Authorized intent and exact scope

The owner requested SSH discovery and publication, explicitly chose the correctly spelled **pettrainer.chatty-pal.com** subdomain, approved the reviewed/corrected local plan and copy, and has now explicitly resumed the SSH/publication stage after local verification. This is a public privacy/support page only, not a web app, app-container redeploy or App Store submission. Use the approved bounded deployment below; do not expand to unrelated services or publish the native app.

The earlier VPN/publication deferral was lifted by the owner's explicit instruction to connect and confirmation that the domain points to this server. Read-only preflight confirmed SSH and domain DNS work, targets remain absent, Nginx syntax is valid and the Certbot timer is enabled/active. After the configured Flash Next GPU hostname failed resolution, the owner explicitly chose the current assistant to perform the bounded deployment directly (“zrob to sam”). This is an owner-selected alternative for task 6.5, not a silent provider switch or authorization to change model-routing configuration. Do not change VPN settings automatically.

New remote paths, absent at discovery:

- `/var/www/pettrainer/` — upload only approved public page assets, never the repository, environment files, credentials or app data.
- `/etc/nginx/sites-available/pettrainer.chatty-pal.com.conf`.
- `/etc/nginx/sites-enabled/pettrainer.chatty-pal.com.conf` — symlink to the above.
- Target certificate lineage under `/etc/letsencrypt/live/pettrainer.chatty-pal.com/` and its matching Certbot-managed renewal state; private key/account handling stays inside Certbot/Nginx, never displayed/read by the assistant.

Do not edit existing root/www/cms/other vhosts, application directories, running containers, global Nginx configuration, DNS records, unrelated certificates, accounts or firewall rules. Existing selected root-domain config fingerprint is recorded in notes.md solely to check non-interference.

## Preflight (read-only)

1. Verify local git status and the selected SSH alias with strict known-host checking and noninteractive authentication. Never open private keys, `.env`, secrets, Docker environments or private application data.
2. Recheck that the subdomain A record resolves to the connected server and that no unexpected AAAA/CNAME record sends clients elsewhere. Current A points to the host and no AAAA/CNAME was returned.
3. Recheck all target paths and existing vhost names. If pre-existing content/config/certificate now exists, stop and inspect ownership instead of overwriting it. Record fingerprints/status of existing public root and relevant CMS routes without logging credentials/cookies or personal response bodies.
4. Confirm Nginx configuration is valid before changes; confirm Certbot availability and renewal scheduler metadata without exposing account state. Existing root/www/cms certificate does not cover the new hostname.

## Implementation after approval

1. Implement/review the local static page with effective date, approved public identity/contact and bilingual copy. Verify absence of remote assets, forms, JavaScript tracking and placeholders. Keep CSS inline/local.
2. Upload only approved page bytes into the dedicated new directory with non-executable public file permissions; do not copy the app repository. Retain the local artifact hash for post-deploy comparison.
3. Create and enable only the new HTTP server block for the exact hostname. Serve `/.well-known/acme-challenge/` from the target webroot; other routes may return 404 during certificate bootstrap. Disable directory listing; do not proxy to the existing app. Validate with `nginx -t`, then gracefully reload, never stop/restart Nginx or containers.
4. Confirm the challenge route reaches the intended vhost publicly. Use `certbot certonly --webroot` scoped to the dedicated webroot/hostname/certificate name, noninteractive existing-account handling, and no broad Nginx plugin rewrite. If new account creation/terms acceptance/credentials or DNS changes are required, stop and ask rather than silently granting consent or reading secrets.
5. Enable TLS in the same new vhost with the newly issued certificate paths and existing supported TLS settings. Serve only static page files, explicitly set index.html, keep directory listing off and deny accidental hidden-file access except the challenge path. Do not add site cookies/access analytics; use `access_log off` scoped to this vhost, while disclosing that error/infrastructure metadata may still exist. Keep the HTTP challenge path available and redirect other HTTP requests to the exact HTTPS hostname.
6. Configure the certificate-specific renewal deploy hook to reload Nginx after successful renewal (validate configuration first); do not alter unrelated certificate renewals or global hooks. Verify scheduler/renewal configuration and, if possible, a target-certificate renewal dry run without claiming it succeeded unless run. Avoid logging private key/account contents.
7. Validate Nginx and gracefully reload. Verify public HTTPS certificate hostname/chain, page status/content hash, both privacy anchors and support destination, HTTP redirect and nonexistent-path behaviour; ensure there is no response cookie or unexpected third-party asset. Repeat preflight smoke checks/fingerprints for existing vhosts and confirm no application container was rebuilt/restarted.

## Rollback and failed checks

- Keep a scoped record of every created file/symlink and certificate operation. Never overwrite a newly discovered target or delete unrelated files.
- **Before certificate issuance:** if syntax validation fails, do not reload. Remove only the newly created enabled symlink after checking it still points to the owned config; leave the prior running service untouched. If an already-loaded bootstrap config must be rolled back, disable only the owned new vhost, validate and gracefully reload. Report that no target certificate/renewal state exists; recheck this rather than assuming an unsuccessful issuance created nothing.
- **After certificate issuance (R-2):** do not simply disable the complete vhost while retaining its renewal job. Replace only the owned new config with an HTTP challenge-only server for the exact subdomain and the same webroot. Keep `/.well-known/acme-challenge/` served on port 80, directory listing off, and every other request returning 404 without redirecting to HTTPS or exposing the public page. Remove/disable only the owned subdomain's HTTPS server block, validate syntax and gracefully reload. Existing vhosts, scheduler and unrelated certificate lineages remain unchanged.
- **Retained certificate state:** retain the target lineage, its Certbot-managed webroot renewal configuration and the certificate-specific deploy hook that validates Nginx before a graceful reload. The hook remains valid with the challenge-only config; it must not assume that the TLS/public-page block exists or restore it. Do not revoke/delete certificates, disable scheduled renewals or manually manipulate private keys during this rollback.
- **Post-issuance rollback verification:** place a uniquely named non-secret probe in the owned webroot's challenge directory, verify its exact content through public HTTP on the subdomain, then remove only that probe. Assert non-challenge HTTP returns 404, the page is unavailable on HTTPS, existing public sites remain healthy, and the target renewal/hook/scheduler state is recorded. Run a target-lineage renewal dry run when access permits; report any not-run/failing check and do not claim the rollback renewal path verified merely because Nginx accepted the config.
- If the challenge-only state cannot be safely established, stop, preserve existing services and report the retained target-specific state for an owner decision. Do not silently abandon a broken renewal job, change the shared scheduler, perform broad Certbot cleanup or reset app storage. Keep owned page/config files for diagnosis unless their narrow removal is separately needed.
- Publication is complete only after valid public HTTPS and the exact content/destination checks pass. Report any renewal/device/native-link checks still pending; page deployment is not native app release readiness.
