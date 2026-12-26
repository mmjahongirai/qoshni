# Backend deployment (production foundation)

This describes how to run the QO'SHNI FastAPI backend on a container host.
It does **not** cover database creation or migrations: those are separate,
explicitly approved steps.

## Image

`backend/Dockerfile` builds a provider-neutral image (Python 3.12, the same
version CI tests with). Build context is the `backend` directory.

- Entrypoint: `uvicorn app.main:app`, listening on `$PORT` (default `8000`).
- The container never runs `alembic upgrade` on startup.
- Runs as a non-root user.

Any host that builds a Dockerfile works (for example Render or Railway
"Docker" services). Point the service at `backend/Dockerfile` with
`backend` as the root/context directory.

## Render (chosen host)

`render.yaml` at the repository root is a Render Blueprint for one Docker
web service, `qoshni-backend` (Frankfurt, free plan, health check
`/api/v1/health`, rebuilds only on `backend/**` changes). It sets the
non-secret production variables and lets Render generate
`QOSHNI_AUTH_SECRET_DIGEST_KEY`. `QOSHNI_DATABASE_URL` is declared with
`sync: false`: its value is entered in the dashboard.

To deploy (done by the account owner in the Render dashboard):

1. New → Blueprint → connect the GitHub repository and pick the branch.
2. Review the `qoshni-backend` service and apply.
3. Check `https://<service>.onrender.com/api/v1/health` returns `"status": "ok"`.

The free plan sleeps when idle; pick a paid plan before real traffic.

## Health check

`GET /api/v1/health` (also `GET /health`) returns
`{"status": "ok", "service": "...", "version": "..."}`.

It does not touch the database, so it passes before a database is attached.
Configure the platform health check path as `/api/v1/health`.

`GET /api/v1/health/ready` also asks the database and returns 503 when it does
not answer. Its `release` field is the running commit, so it shows whether a
deploy went live. `.github/workflows/uptime.yml` calls it, and the site, every
10 minutes; GitHub e-mails the repository owner when a run fails. GitHub turns
scheduled workflows off in a public repository after 60 days without activity.

## Crash reports

`QOSHNI_SENTRY_DSN` holds the address of a Sentry project; without it nothing is
sent. Set the server's in Render and the app's in Vercel (Production), each with its
own Sentry project. The app's address is compiled into the site, so it needs a new
build and is not a secret.

Reports hold the error type, the place in the code, the release and, from the server,
the route template and `request_id`. They leave out requests, variables and users.
Server error texts stay in the server log: search it for the `request_id`. App error
texts lose their digits and quoted parts. A process sends at most 30 reports an hour,
an app run at most 10. In Sentry also turn on **Prevent Storing of IP Addresses**.

## Request limits

Active whenever `QOSHNI_ENVIRONMENT` is not `development`. A refused request
gets 429, code `rate_limited`, and `Retry-After`.

| Variable | Default | Counts |
|---|---|---|
| `QOSHNI_RATE_LIMIT_OTP_REQUESTS_PER_IP` | 30 | Code requests per address, 15 minutes |
| `QOSHNI_RATE_LIMIT_OTP_VERIFIES_PER_IP` | 100 | Code checks per address, 15 minutes |
| `QOSHNI_RATE_LIMIT_WRITES_PER_IP` | 600 | Changes per address, 1 minute |
| `QOSHNI_RATE_LIMIT_WRITES_PER_TOKEN` | 60 | Changes per signed-in session, 1 minute |
| `QOSHNI_AUTH_OTP_SMS_MAX_PER_HOUR` | 300 | Sign-in SMS for all numbers together |

- Many phones share one address at a mobile operator; keep address limits loose.
- `QOSHNI_CLIENT_IP_HEADER` must be `cf-connecting-ip` on Render. Without it the
  address comes from `X-Forwarded-For`, which the caller can make up.
- Payme and Click callbacks are never limited.
- All but the SMS total live in memory: they restart with the process, and a
  second instance would count separately (move them to Redis then).
- While the SMS total is used up nobody new can sign in; the log says
  `Sign-in SMS stopped`.

## Errors in the log

A crash answers 500 with a `request_id`, also sent as `X-Request-ID`; search the
Render log for it. Requests slower than `QOSHNI_SLOW_REQUEST_MS` (1500) and 5xx
answers get one line. Lines hold the route template, not the real path, and SQL
errors hide their values, so phone numbers stay out.

## Backup and restore

From `backend/`, with `QOSHNI_DATABASE_URL` set:

    python -m app.jobs.database_backup save <private folder>

This only reads, in one snapshot. The file holds phone numbers and addresses in
readable form: keep it out of the repository, which is public.

To restore, create an empty database, run `alembic upgrade` to the revision in
the file's `manifest.json`, set `QOSHNI_RESTORE_DATABASE_URL` and run:

    python -m app.jobs.database_backup restore <file.zip>

It refuses the live database and any database that already has accounts, and
keeps nothing unless every row count matches. CI saves and restores a small
database on every backend change. Photos and documents live in object storage
and are not in the file.

`save <folder> --keep 30` also deletes all but the 30 newest files.
`scripts/daily_backup.ps1` does this for Windows Task Scheduler. It runs from a private
folder outside the repository, beside a copy of `app/jobs/database_backup.py`, so a
change of branch cannot stop it. It tries three times, writes `log.txt` and shows a
message on the screen when no backup could be saved. One computer holds these files:
its disk is a single point of failure.

## Environment variables

Set these in the hosting platform's secret/env settings. Never commit values.

### Required for a production process to start

| Variable | Value | Notes |
|---|---|---|
| `QOSHNI_ENVIRONMENT` | `production` | Enables production validation. |
| `QOSHNI_MALWARE_SCANNER_PROVIDER` | `clamav` | Startup fails in production without it. The scanner is only contacted when a document is uploaded. |

### Required before the matching features are used

| Variable | Secret | Notes |
|---|---|---|
| `QOSHNI_DATABASE_URL` (alias `DATABASE_URL`) | yes | PostgreSQL URL, e.g. `postgresql+psycopg://...`. Leave unset to run without a database: health works, data endpoints fail. Use the provider's pooled URL for the app and a direct/session URL for migrations. |
| `QOSHNI_AUTH_SECRET_DIGEST_KEY` | yes | Server-only HMAC key for OTP and refresh-token digests. Generate per environment. |
| `QOSHNI_MALWARE_SCANNER_HOST` / `_PORT` / `_TIMEOUT_SECONDS` | no | Self-hosted ClamAV address. |
| `QOSHNI_OBJECT_STORAGE_PROVIDER` (`s3`), `_BUCKET`, `_REGION`, `_ENDPOINT` | no | Private bucket for product photos and onboarding documents. `local` is rejected in production. |
| `QOSHNI_OBJECT_STORAGE_ACCESS_KEY_ID`, `QOSHNI_OBJECT_STORAGE_SECRET_ACCESS_KEY` | yes | Bucket credentials. |

### Test sign-in accounts (before an SMS gateway exists)

| Variable | Secret | Notes |
|---|---|---|
| `QOSHNI_AUTH_TEST_OTP_PHONES` | no | Up to 10 comma-separated E.164 numbers. Only these numbers skip SMS. |
| `QOSHNI_AUTH_TEST_OTP_CODE` | yes | Fixed code for those numbers, exactly `QOSHNI_AUTH_OTP_CODE_LENGTH` digits. Required when numbers are set. |

Every other number still needs the SMS provider. Rate limits and the attempt
lock still apply to test numbers. Use these accounts for pre-launch testing and
App Store / Play review only, keep no real data in them, and remove the
variables (or rotate the code) once SMS is live.

### Online payment (Payme, Click)

Off by default. The money goes straight to each shop's own Payme or Click
account, so every shop needs its own merchant contract; the platform never
holds it. Keys live only in the Render dashboard:

| Variable | Secret | Notes |
|---|---|---|
| `QOSHNI_ONLINE_PAYMENTS_ENABLED` | no | `true` offers online payment. Turning it off stops new payments; ones already begun can still finish. |
| `QOSHNI_ONLINE_PAYMENT_MERCHANTS` | yes | JSON list, one entry per shop and provider, see below. Keep an entry while its payments may still be refunded. |
| `QOSHNI_ONLINE_PAYMENT_RETURN_URL` | no | Page the buyer returns to, e.g. the site's address. |
| `QOSHNI_PAYME_CHECKOUT_URL` | no | `https://test.paycom.uz` for the Payme sandbox. |

```json
[
  {"provider": "payme", "business_id": "<uuid>", "merchant_id": "<cash desk id>", "secret_key": "<key>"},
  {"provider": "click", "business_id": "<uuid>", "merchant_id": "<id>", "service_id": "<id>", "secret_key": "<key>"}
]
```

Addresses to give the providers (`<server>` is the backend address):

- Payme endpoint: `<server>/api/v1/payments/providers/payme/webhook`, account field `order_id`.
- Click Prepare: `<server>/api/v1/payments/providers/click/prepare`
- Click Complete: `<server>/api/v1/payments/providers/click/complete`

Before switching on: pass the Payme sandbox (with its test key) and Click's
test payment, and settle fiscal receipts. Payme's `detail` needs the national
product code (IKPU) of every item, which the catalog does not store yet. A
refund is made in the shop's Payme or Click cabinet; Payme reports it here,
Click may not.

### SMS sign-in codes (Eskiz.uz)

Off by default (`none`): only the test numbers above can sign in. To send real
codes, set these on Render (secrets in the dashboard, never in `render.yaml`):

| Variable | Secret | Notes |
|---|---|---|
| `QOSHNI_OTP_SMS_PROVIDER` | no | `eskiz` to send SMS; `none` (default) sends nothing. |
| `QOSHNI_ESKIZ_EMAIL` | no | Eskiz cabinet login. Required with `eskiz`. |
| `QOSHNI_ESKIZ_PASSWORD` | yes | Eskiz cabinet password. Required with `eskiz`. |
| `QOSHNI_ESKIZ_SENDER` | no | `from` value: approved alpha name, or `4546` (default). |
| `QOSHNI_OTP_SMS_TEMPLATE` | no | SMS text with `{code}` exactly once. Must match the template **approved in the Eskiz cabinet** character for character, or Eskiz refuses it. Default: `QO'SHNI: kirish kodingiz {code}. Kodni hech kimga aytmang.` |

Before switching on: approve the template in Eskiz, top up the balance, then
sign in once with a real (non-test) number. Only `+998` numbers are sent. A
refused or failed send closes the challenge and the app shows "service
unavailable"; the code, text, token and password are never logged. The process
refuses to start if `eskiz` is set without credentials or with a template that
lacks `{code}`.

### CORS (browser frontends)

| Variable | Example | Notes |
|---|---|---|
| `QOSHNI_CORS_ALLOWED_ORIGINS` | `https://app.example.com,https://admin.example.com` | Comma-separated exact origins (`scheme://host[:port]`, no path, no trailing slash, no `*`). Production accepts only `https://`. Empty (default) disables CORS. |
| `QOSHNI_CORS_ALLOWED_ORIGIN_REGEX` | `^https://qoshni(-[a-z0-9-]+)?-jahongir-ai\.vercel\.app$` | Optional anchored regex for preview deployments. Must start with `^https://` and end with `$`. |

Credentials (cookies) are not allowed: the API uses bearer tokens. Allowed
request headers: `Authorization`, `Content-Type`, `Idempotency-Key`,
`X-Correlation-ID`.

### Optional (safe defaults)

`QOSHNI_APP_NAME`, `QOSHNI_SERVICE_NAME`, `QOSHNI_APP_VERSION`,
`QOSHNI_API_V1_PREFIX`, `QOSHNI_DATABASE_POOL_SIZE`,
`QOSHNI_DATABASE_MAX_OVERFLOW`, `QOSHNI_DATABASE_POOL_TIMEOUT`,
`QOSHNI_DATABASE_POOL_RECYCLE`, `QOSHNI_DATABASE_ECHO` (keep `false`),
`QOSHNI_AUTH_*` TTL and limit settings.

### Feature switches — keep off

| Variable | Keep | Why |
|---|---|---|
| `QOSHNI_RESERVATION_MAINTENANCE_ENABLED` | `false` | Separate worker process; not deployed. |

## Demo catalog (pre-launch only)

`python -m app.jobs.seed_demo_catalog --yes-demo-data` (run from `backend/`
with `QOSHNI_DATABASE_URL` set) creates nine verified sample businesses whose
names start with "Namuna", their offerings (same IDs and prices as the Flutter
samples) and 100 units of opening stock per offering, then refreshes the
search index. They are owned by `+998900000002` unless `--owner-phone` says
otherwise. Running it again updates the same rows and never resets stock.

With `QOSHNI_CONSUMER_CATALOG_ENABLED=true`, signed-in users can read a
business's active offerings at
`GET /api/v1/catalog/businesses/{business_stable_id}/items`, and checkout
prices lines from these rows. Render runs with the flag on (see `render.yaml`) since the
demo catalog was seeded. Remove the demo businesses before real
merchants go live.

### Owner order inbox

The demo owner sees orders for each business in the app's business center
(pick the business first; the owner has nine). The API is
`GET /api/v1/business/onboarding/applications/{application_id}/orders`, with
`POST …/orders/{order_id}/acceptance` and `…/rejection`. Accepting sells the
held stock (on-hand and reserved both drop); rejecting returns it. An order
nobody accepts within 15 minutes expires and its stock is released. To sign
in as the owner without SMS, add `+998900000002` to
`QOSHNI_AUTH_TEST_OTP_PHONES`.

### Order notifications

Order events write in-app notifications in the same transaction:

- To the business owner: a new order, or the buyer cancelled it.
- To the buyer: the store accepted or declined the order, or it expired.

The API is `GET /api/v1/notifications` (newest first, with `unread_count`),
`POST /api/v1/notifications/{id}/read` and `POST /api/v1/notifications/read-all`.
Reading the list expires due holds first, so "order expired" notices show up
even while the host was asleep. There is no push or SMS yet; the app shows them
at the top of the notifications screen.

This needs migration `b0a1f0200001` (`user_notifications` table). Run
`alembic upgrade head` against the database **before** deploying this code:
the order endpoints write to the table and fail without it.

### Reviews, reports and moderators

A buyer reviews an order after it was handed over, once. Anyone reads the
published reviews; nobody is told who wrote them. Reports go to a queue that
only moderators see.

A moderator is a user with an active row in `user_platform_role_assignments`
(`role = 'moderator'`, `grant_source = 'operator_control_plane'`). There is no
screen or endpoint that grants it: add the row by hand, like the onboarding
reviewer's, and set `revoked_at` with `revocation_reason` to take it back.

- `GET /api/v1/internal/reports?status=open`, `POST .../reports/{id}/decision`
- `POST /api/v1/internal/reviews/{id}/hide` and `.../restore`
- `GET /api/v1/internal/audit-events`

Every decision needs a reason code and is written to `admin_audit_events`.

### Support and the staff screens

`role = 'support'` answers tickets and looks up people, orders and businesses.
It changes no order and moves no money. A person is found only by the whole
phone number, and each look is written to `admin_audit_events`.

Staff screens are at `/admin` in the web app; the tabs follow the roles that
`GET /api/v1/me/platform-roles` returns.

Staff sign in with their phone and then a code from an authenticator app
(Google Authenticator and the like). Every staff endpoint checks it, except when
`QOSHNI_ENVIRONMENT` is `development`; one confirmation lasts 12 hours.

- The app is connected on the first visit to `/admin`. Until then, whoever holds
  the phone number can connect theirs, so have the person do it right after
  the role is granted.
- Five wrong codes lock the step for 15 minutes.
- Lost phone: delete the person's row in `staff_second_factors` and clear
  `second_factor_at` on their `auth_sessions`; the next visit connects again.
- The keys derive from `QOSHNI_AUTH_SECRET_DIGEST_KEY`. Changing it means
  everyone connects again: empty the table.

## API docs

`/docs`, `/redoc` and `/openapi.json` are served only when
`QOSHNI_ENVIRONMENT` is not `production`. On Render they return 404; run the
backend locally to browse them.

## Known gaps before the web app can call this API

- **CORS needs the frontend origins.** Set `QOSHNI_CORS_ALLOWED_ORIGINS`
  (and optionally the preview regex) to the Vercel domains before the web
  app calls the API.
- **Wallet and payment routes are mounted without a feature flag.** They need
  the Phase 19 tables; until migrations run they return server errors.
- The frontend only calls the API when Vercel builds it with
  `QOSHNI_API_BASE_URL` set.
