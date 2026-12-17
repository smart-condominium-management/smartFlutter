# Smart Condominium — Flutter API Integration Reference

> **Source of truth:** Smart Condominium Management System Prototype API & Integration Contract v1.2 (11 December 2026), which supersedes v1.1 (26 November 2026). The generated `openapi/openapi.json` is canonical and supersedes even v1.2 on conflict (v1.2 §1.1).
> **Scope:** Flutter Resident Mobile (`flutter-resident`). Anything not specified in the contract or `openapi.json` must be confirmed with the Backend lead via a `CONTRACT CHANGE` request before implementation (v1.2 §1.2).
> **Repository status note:** `openapi/openapi.json` is referenced in Contract v1.2 §1.1 and §26 but is not yet present in this Flutter repository.
---

## 1. Confirmed Contract Specifications

### 1.1 Base URLs and Transport Conventions (Sections 4, 5.1, 12.1)

| Item | Value | Notes |
| --- | --- | --- |
| Local REST base URL | `http://localhost:4000/api/v1` | REST lives under `/api/v1` |
| Shared dev REST base URL | `https://smart-backend-d003.onrender.com/api/v1` | `[backend-host]` set in Week 1 |
| Socket.IO origin | Same host as REST (`API_ORIGIN`, without `/api/v1`) | Path: `/socket.io` |

### 1.2 Standard Request Headers (Sections 5.1, 6, 7.3, 9.2)

| Header | Value / Format | Applies To |
| --- | --- | --- |
| `Content-Type` | `application/json` (or `multipart/form-data` for file uploads) | All requests with a body |
| `Accept` | `application/json` | All REST requests |
| `Authorization` | `Bearer <accessToken>` | All endpoints **except** `/public/*`, `POST /auth/login`, `POST /auth/register`, `POST /auth/refresh` |
| `X-Client-App` | `flutter-resident` | Resident app calls; server enforces role-to-app match (`RESIDENT` only; admin roles receive `403 ROLE_NOT_ALLOWED`) |
| `Accept-Language` | `am`, `om`, or `en` in requests (lowercase accepted); responses return uppercase `AM`/`OM`/`EN` in `language`/`originalLang`/`availableLanguages` fields (v1.2 §5.1) | Default content language when no `lang` query parameter is sent |
| `Idempotency-Key` | UUID v4 string | Recommended on `POST /payments`, `POST /equbs/:id/join-requests`, `POST /iddirs/:id/claims` (24-hour replay window on `/payments`) |

### 1.3 Data & Formatting Rules (Sections 5.2, 5.3, 5.4)

- **Property & enum casing:** JSON keys are `camelCase`; enum values are `UPPER_SNAKE_CASE`.
- **IDs:** UUID v4 strings.
- **Money:** 2-decimal string in `ETB` (e.g., `"1500.00"`). Never use floating-point numbers.
- **Timestamps:** ISO 8601 UTC (e.g., `"2027-01-10T08:30:00.000Z"`), displayed in `Africa/Addis_Ababa` (UTC+3). Dates for schedules are sent as UTC timestamps; monthly periods use `"YYYY-MM"` (e.g., `"2027-01"`).
- **Phone numbers:** E.164 format (`+2519XXXXXXXX` or `+2517XXXXXXXX`).
- **Trilingual content:** Authors send text in `originalLang` (`am`, `om`, `en`). Read responses include `language`, `fallbackUsed`, and `availableLanguages`.
- **Pagination:** List endpoints accept `?page=1&limit=20` (max `50`) and return:
  ```json
  {
    "data": [],
    "meta": { "page": 1, "limit": 20, "total": 57, "totalPages": 3 }
  }
  ```

---

### 1.4 Authentication, Token Rotation & Tenant Isolation (Sections 7.1–7.5)

- **Token lifetimes & storage:**
  - `accessToken`: 15 minutes (`expiresIn: 900`). Carries `sub`, `roles`, `condoId`, and `unitId`.
  - `refreshToken`: 7 days, stored in `flutter_secure_storage` alongside `accessToken`.
- **Rotation & reuse detection:**
  - `POST /auth/refresh` rotates the refresh token (revokes the old token and returns new tokens).
  - Reusing a revoked refresh token returns `401 UNAUTHORIZED` and revokes **all** sessions for that user.
- **401 / 403 client handling:**
  - On `401 TOKEN_EXPIRED`: call `POST /auth/refresh` once, persist the new tokens, reconnect Socket.IO with the new `accessToken`, and retry the failed request once.
  - On `401 UNAUTHORIZED` (or failed refresh): clear stored tokens and navigate to login.
  - On `403 PASSWORD_CHANGE_REQUIRED`: force `POST /auth/change-password` before any other API call.
  - On `403 ACCOUNT_NOT_VERIFIED`: show committee verification pending state; on `403 ACCOUNT_SUSPENDED` or `403 ROLE_NOT_ALLOWED`, display the corresponding localized guidance.
- **Tenant isolation:** Backend derives `condoId` from the verified token only. Cross-condominium record access returns `404 NOT_FOUND` (never `403`).

### 1.4.1 Roles and Resident Permissions (Sections 6, 6.1)

| Role | Client App | Notes |
| --- | --- | --- |
| `RESIDENT` | `flutter-resident` (Flutter) | Own balance, payments, Equb/Iddir membership and claims, room listings, lost & found, reports, announcements, notifications. Public promotions require no login. |
| `CONDO_ADMIN` | `react-web` (React) | Administers own condominium only; rejected (`403 ROLE_NOT_ALLOWED`) on `flutter-resident`. |
| `SUPER_ADMIN` | `react-web` (React) | Platform-level admin; rejected (`403 ROLE_NOT_ALLOWED`) on `flutter-resident`. |
| `GUARD` | Planned | Role exists in enum; no endpoints in prototype v1.1. |

**Resident-specific permission rules (Section 6.1):**
- **Equb join approval (`POST /equbs/:id/join-requests/:memberId/decision`):** Allowed for `RESIDENT` **only if creator of that Equb** (or `CONDO_ADMIN` of own condo).
- **Iddir claim approval (`PATCH /iddirs/:id/claims/:claimId`):** Allowed for `RESIDENT` **only if Iddir leader** (or `CONDO_ADMIN` of own condo).
- **Disallowed for `RESIDENT`:** Registering a condominium, verifying residents, approving payments, publishing announcements, submitting/reviewing promotions, or viewing another condominium's data.

---

### 1.5 Registration & Auth Endpoints (Sections 7.1, 7.3)

| Method | Path | Auth | Request / Query | Response / Errors |
| --- | --- | --- | --- | --- |
| `GET` | `/public/condos/:code/units` | Public | Path param `:code` (e.g. `CND-AYT-4821`) | Blocks and units for registration dropdowns (no residents returned) |
| `POST` | `/auth/register` | Public | `{ condoCode, fullName, phoneNumber, password, faydaId, email, unitId, frontIdUrl, backIdUrl }` | `201`: `{ id, status: "PENDING_ACTIVATION", message }`<br>Errors: `CONDO_CODE_INVALID` (400), `PHONE_ALREADY_REGISTERED` (409), `FAYDA_ALREADY_REGISTERED` (409) |
| `POST` | `/auth/login` | Public (`X-Client-App: flutter-resident`) | `{ phoneNumber, password }` | `200`: `{ accessToken, refreshToken, expiresIn, mustChangePassword, user: { id, fullName, roles, preferredLanguage, condo: { id, name, code }, unit: { id, label } } }`<br>Errors: `INVALID_CREDENTIALS` (401), `ROLE_NOT_ALLOWED` (403), `ACCOUNT_NOT_VERIFIED` (403), `ACCOUNT_SUSPENDED` (403), `RATE_LIMITED` (429; 5 failures / 15 min per phone) |
| `POST` | `/auth/refresh` | Public | `{ refreshToken }` | `200`: new token pair (rotates refresh token). Reuse -> `401 UNAUTHORIZED` |
| `POST` | `/auth/logout` | Bearer | `{ refreshToken }` | `204` (no content) |
| `GET` | `/auth/me` | Bearer | — | `200`: same `user` object as login |
| `POST` | `/auth/change-password` | Bearer | `{ currentPassword, newPassword }` | Clears `mustChangePassword` (required before any other call when `mustChangePassword` is `true`, otherwise `403 PASSWORD_CHANGE_REQUIRED`) |

> **Fayda privacy rule (Section 7.1):** `faydaId` is never returned by any endpoint after registration (only last 4 digits masked in admin views).

---

### 1.6 Response & Error Format (Sections 5.5, 20)

- **Success:** Single objects are returned directly (no wrapper envelope). Creation returns `201`, state actions return `200` with the updated object, logout returns `204`. AI fallbacks return HTTP `200`/`201` with `aiStatus` or `triageStatus` set to `"FALLBACK"`.
- **Error shape:** Every error uses:
  ```json
  {
    "error": {
      "code": "VALIDATION_ERROR",
      "message": "Developer-readable message",
      "details": [
        { "field": "amount", "issue": "must be greater than 0" }
      ]
    }
  }
  ```
- **Display rule:** Flutter must map `error.code` to localized UI text and **never** display `error.message` directly to end users.

#### Documented Error Codes (Section 20)

| HTTP | `error.code` | Meaning | Expected Client Behavior |
| --- | --- | --- | --- |
| `400` | `VALIDATION_ERROR` | Body or query invalid | Highlight fields in `error.details` |
| `400` | `CONDO_CODE_INVALID` | Registration code not found | Prompt to verify code with committee |
| `401` | `INVALID_CREDENTIALS` | Wrong phone or password | Show invalid credentials message |
| `401` | `UNAUTHORIZED` | Missing, invalid, or reused token | Log out and navigate to login |
| `401` | `TOKEN_EXPIRED` | Access token expired | Refresh once, then retry |
| `403` | `ROLE_NOT_ALLOWED` | Role not allowed in `flutter-resident` | Explain which app to use |
| `403` | `ACCOUNT_NOT_VERIFIED` | Resident pending committee verification | Show "Waiting for committee verification" |
| `403` | `ACCOUNT_SUSPENDED` | Account suspended | Show contact message |
| `403` | `PASSWORD_CHANGE_REQUIRED` | Temporary password must be changed | Open change-password screen |
| `403` | `FORBIDDEN` | Not allowed for role or ownership | Show "Not allowed" |
| `404` | `NOT_FOUND` | Missing or belongs to another condo | Show "Not found" |
| `409` | `DUPLICATE_REFERENCE` | Payment reference already used in condo | Prompt resident to check reference |
| `409` | `PHONE_ALREADY_REGISTERED` | Phone number already registered | Suggest logging in |
| `409` | `FAYDA_ALREADY_REGISTERED` | Fayda ID already registered | Direct resident to contact committee |
| `409` | `INVALID_STATE` | Action invalid for current status | Refresh the item |
| `409` | `EQUB_MIN_MEMBERS` | Not enough approved members to start | Show required member count |
| `409` | `ALREADY_PROCESSED` | Iddir dues or draw already run for this period or round | Show existing result |
| `413` | `PAYLOAD_TOO_LARGE` | File above 5 MB | Prompt to choose a smaller photo |
| `415` | `UNSUPPORTED_MEDIA_TYPE` | File is not JPEG or PNG | Prompt to choose JPEG or PNG |
| `429` | `RATE_LIMITED` | Too many requests | Wait, then retry |
| `500` | `INTERNAL_ERROR` | Unexpected server error | Show generic retry message |

---

### 1.7 Socket.IO Connection & Events (Sections 12.1–12.4)

- **Connection:**
  - Authenticated: `io(API_ORIGIN, { path: "/socket.io", auth: { token: accessToken } })`
  - Public page (no login): `io(API_ORIGIN, { path: "/socket.io", auth: {} })` (joins `public` room only)
- **Lifecycle rules:**
  - Invalid/expired tokens fail handshake with `connect_error` (`UNAUTHORIZED`).
  - Reconnect with the new `accessToken` after token refresh.
  - On every reconnect, refetch active REST lists (events are not guaranteed; REST + `/notifications` are the source of truth).
  - Every event payload carries an `id` field; clients must deduplicate by ignoring already-processed event `id`s.
- **Server-assigned rooms:** `public`, `condo:{condoId}`, `condo:{condoId}:admins`, `user:{userId}`, `super:admins`.

#### Resident-Relevant Socket Events (Section 12.3)

| Event | Room | Triggered By | Flutter Client Action |
| --- | --- | --- | --- |
| `payment:approved` / `payment:rejected` | `user:{id}` | Admin decision | Show snackbar, refresh balance |
| `announcement:published` | `condo:{id}` | Admin publishes notice | Update feed card; show red banner if `URGENT` |
| `report:created` / `report:updated` | `condo:{id}:admins` / `user:{id}` | Report filed or changed | Admin toast; resident update |
| `equb:join_requested` | `user:{ownerId}` | Resident requests to join Equb | Update Equb owner badge/requests |
| `equb:join_decided` | `user:{memberId}` | Equb owner/admin approves or rejects | Notify member |
| `equb:round_opened` / `equb:round_drawn` / `equb:payout_ready` | `condo:{id}` | Equb round lifecycle | Refresh Equb screen; show winner notice |
| `iddir:join_requested` | `user:{leaderId}` | Resident requests to join Iddir | Update Iddir leader badge |
| `iddir:claim_updated` | `user:{claimantId}` | Leader/admin updates claim status | Notify claimant |
| `room:listed` / `room:updated` | `condo:{id}` | Room listing created or updated | Refresh room list |
| `lostfound:created` / `lostfound:updated` | `condo:{id}` | Lost & found item posted or updated | Refresh lost & found feed |
| `chat:message` | `user:{receiverId}` | Lost & found chat message sent | Append chat bubble, update unread badge |
| `promotion:published` | `public` & `condo:{id}` (for condo-scope) | Promotion goes `ACTIVE` | Update promotion card |

*(Admin-only events defined in the contract: `payment:created`, `resident:pending`, `report:created`, `promotion:submitted`.)*

---

### 1.8 Resident Feature Endpoints (Sections 9, 10.2, 11, 13.3, 14.2, 15, 16, 17.2, 18.1, 22.2)

#### Home, Balance, Charges & Payments
- `GET /residents/me/balance` — Own unit, `ETB` outstanding balance, read-only `treasuryAccount`, and `openCharges`.
- `POST /payments` (`Idempotency-Key` recommended) — Body: `{ referenceNumber, amount, method }` (`method`: `CBE | TELEBIRR | CASH | BANK_TRANSFER | OTHER`). Returns `201` (`status: "PENDING"`).
- `GET /payments/me?status=PENDING|APPROVED|REJECTED` — Own payments, newest first.
- `GET /charges/me?type=EQUB_CONTRIBUTION|IDDIR_DUE` — Resident's charges filtered by charge type.

#### Announcements
- `GET /announcements?lang=am|om|en&type=&pinned=` — Paginated condominium announcements with trilingual fallback and `summary`.
- `POST /announcements/:id/read` — Mark announcement read.

#### Maintenance Reports (Vision AI Triage)
- `POST /reports` (`multipart/form-data`) — Fields: `title` (3–100 chars, req), `description` (5–1000 chars, req), `originalLang` (`am|om|en`, req), `unitId` (opt, defaults to resident's unit), `image` (file, JPEG/PNG, <= 5 MB, >= 300 px short side, req; Flutter compresses the image first per Section 23.4). Returns `201` with `id`, `title`, `status` (`REPORTED`), `priority`, `category`, `aiCategory`, `aiPriority`, `aiConfidence`, `aiReason`, `triageStatus` (`DONE | FALLBACK`), `photoUrl`. When `triageStatus` is `FALLBACK`, UI displays `"Under review"` (Section 11.2 A4-5).
- `GET /reports/me` — Resident's own maintenance reports.
- `POST /reports/:id/responses` — Post a follow-up message on a report.

#### Equb
- `POST /equbs` — Create Equb (`name` in >=1 language, `cycleDays` 1..365, `amount`, `maxMembers` 2..100; starting requires `minMembers` >= 2).
- `GET /equbs?status=OPEN|ACTIVE|COMPLETED` — Browse Equbs in own condominium.
- `GET /equbs/:id` — Equb details, my status, next draw date, members count.
- `POST /equbs/:id/join-requests` (`Idempotency-Key` recommended) — Request to join.
- `GET /equbs/:id/rounds` — List rounds (`roundNo`, `status`, `dueDate`, `contributionsPaid`, `candidateCount`, `winner`, `payoutAmount`, `drawSeedHash`).
- *(Equb owner / admin actions available to creator)*:
  - `GET /equbs/:id/join-requests` (pending requests)
  - `POST /equbs/:id/join-requests/:memberId/decision` (`{ decision: "APPROVE" | "REJECT" }`)
  - `POST /equbs/:id/start` (requires >= `minMembers` approved members; locks membership and opens round 1)
  - `POST /equbs/:id/rounds/:roundNo/draw` (only when `COLLECTING`)
  - `POST /equbs/:id/cancel` (before completion; contributions become refundable manually)
  - `POST /disbursements/:id/mark-paid` (simulated payout; records reference and `paidAt`)

#### Iddir
- `GET /iddirs` — List Iddirs in own condominium.
- `POST /iddirs/:id/join-requests` — Request to join.
- `POST /iddirs/:id/claims` (`APPROVED` members only; `Idempotency-Key` recommended) — Submit claim (`FUNERAL | ILLNESS | EMERGENCY | OTHER`, amount requested, reason, optional document).
- `GET /iddirs/:id/claims?status=` — List own claims (or all claims if Iddir leader).
- *(Iddir leader / admin actions if appointed leader)*:
  - `POST /iddirs/:id/join-requests/:memberId/decision` (`APPROVE` or `REJECT`)
  - `POST /iddirs/:id/dues/generate` (`{ period: "YYYY-MM" }`; idempotent per period)
  - `PATCH /iddirs/:id/claims/:claimId` (`{ status: "UNDER_REVIEW" | "APPROVED" | "REJECTED", amountApproved, adminNote }`)
  - `POST /disbursements/:id/mark-paid` (simulated payment; claim becomes `PAID`)

#### Free Room Locator
- `POST /rooms` — Create listing (`model`: `STUDIO | ONE_BEDROOM | TWO_BEDROOM | THREE_BEDROOM`, `price`, block/floor text, photos, contact phone, language fields).
- `GET /rooms?status=&model=&lang=` — Browse same-condominium listings.
- `PATCH /rooms/:id` — Owner updates listing or status (`AVAILABLE | RESERVED | RENTED | WITHDRAWN`).

#### Lost and Found & Chat
- `POST /lost-found` — Report `LOST` or `FOUND` item (`category`, language fields, location, date, photo).
- `GET /lost-found?type=&status=&lang=` — Browse same-condominium feed.
- `PATCH /lost-found/:id` — Reporter updates status (`OPEN | MATCHED | CLAIMED | ARCHIVED`).
- `POST /lost-found/:id/claim` — Start chat with reporter.
- `GET /lost-found/:id/messages` / `POST /lost-found/:id/messages` — Chat messages (`TEXT` or `PHOTO`) between reporter and claimant.

#### Public Promotions (No Login Required)
- `GET /public/promotions?lang=&category=&page=` — Public list of `ACTIVE` promotions (excludes business phone/email; shows website link only).
- `GET /public/promotions/:id` — Promotion detail with all three languages.
- `POST /public/promotions/:id/view` — Increment view counter (rate limited per IP).
- `POST /public/promotions/:id/click` — Increment click counter (rate limited per IP).

#### Notifications
- `GET /notifications?page=&unreadOnly=` — Current user's notifications, newest first.
- `PATCH /notifications/:id/read` — Mark notification read.
- `POST /notifications/read-all` — Mark all notifications read.

### 1.9 Shared Enumerations (Section 19)

Define these exact `UPPER_SNAKE_CASE` values as Dart enums on mobile:

| Enum | Documented Values |
| --- | --- |
| `Role` | `RESIDENT`, `CONDO_ADMIN`, `GUARD`, `SUPER_ADMIN` |
| `UserStatus` | `PENDING_ACTIVATION`, `ACTIVE`, `SUSPENDED` |
| `Language` | `AM`, `OM`, `EN` |
| `CondoStatus` | `ACTIVE`, `SUSPENDED` |
| `AnnouncementType` | `GENERAL`, `SHOP_ALERT`, `EMERGENCY`, `EVENT`, `MOURNING`, `CELEBRATION` |
| `AiStatus` | `PENDING`, `OK`, `FALLBACK` |
| `RoomModel` | `STUDIO`, `ONE_BEDROOM`, `TWO_BEDROOM`, `THREE_BEDROOM` |
| `RoomListingStatus` | `AVAILABLE`, `RESERVED`, `RENTED`, `WITHDRAWN` |
| `EqubStatus` | `OPEN`, `ACTIVE`, `COMPLETED`, `CANCELLED` |
| `EqubMemberStatus` | `REQUESTED`, `APPROVED`, `REJECTED`, `LEFT`, `SUSPENDED` |
| `EqubRoundStatus` | `SCHEDULED`, `COLLECTING`, `DRAWN`, `PAID_OUT`, `CANCELLED` |
| `IddirStatus` | `ACTIVE`, `INACTIVE` |
| `IddirMemberStatus` | `REQUESTED`, `APPROVED`, `REJECTED`, `LEFT`, `SUSPENDED` |
| `IddirClaimType` | `FUNERAL`, `ILLNESS`, `EMERGENCY`, `OTHER` |
| `IddirClaimStatus` | `SUBMITTED`, `UNDER_REVIEW`, `APPROVED`, `REJECTED`, `PAID` |
| `ChargeType` | `EQUB_CONTRIBUTION`, `IDDIR_DUE`, `GUARD_FEE`, `SERVICE_CHARGE`, `OTHER` |
| `ChargeStatus` | `OPEN`, `PARTIAL`, `PAID`, `WAIVED` |
| `PaymentStatus` | `PENDING`, `APPROVED`, `REJECTED` |
| `PaymentMethod` | `CBE`, `TELEBIRR`, `CASH`, `BANK_TRANSFER`, `OTHER` |
| `DisbursementType` / `DisbursementStatus` | `EQUB_PAYOUT`, `IDDIR_CLAIM` / `PENDING`, `PROCESSING`, `PAID`, `FAILED` |
| `ReportCategory` | `PLUMBING`, `ELECTRICAL`, `STRUCTURAL`, `ELEVATOR`, `CLEANING`, `SECURITY`, `NOISE`, `OTHER` |
| `ReportStatus` | `REPORTED`, `ASSIGNED`, `IN_PROGRESS`, `RESOLVED`, `CLOSED` |
| `ReportPriority` | `LOW`, `MEDIUM`, `HIGH`, `URGENT` |
| `TriageStatus` | `PENDING`, `DONE`, `FALLBACK` |
| `LostFoundType` / `LostFoundCategory` | `LOST`, `FOUND` / `ELECTRONICS`, `DOCUMENTS`, `KEYS`, `CLOTHING`, `JEWELRY`, `OTHER` |
| `LostFoundStatus` | `OPEN`, `MATCHED`, `CLAIMED`, `ARCHIVED` |
| `ChatType` | `TEXT`, `PHOTO` |
| `PromotionScope` | `PLATFORM`, `CONDO` |
| `PromotionCategory` | `SHOP`, `FOOD`, `FASHION`, `ELECTRONICS`, `SERVICE`, `PRODUCT`, `EVENT`, `OTHER` |
| `PromotionStatus` | `PENDING_REVIEW`, `APPROVED`, `REJECTED`, `ACTIVE`, `EXPIRED`, `CANCELLED` |
| `PromotionPaymentStatus` | `UNPAID`, `PAID`, `REFUNDED` |
| `PaymentProvider` | `MANUAL`, `SIMULATOR`, `SHAPA` |
| `LedgerAccount` | `TREASURY_CASH`, `PLATFORM_CASH`, `RESIDENT_RECEIVABLE`, `EQUB_PAYABLE`, `IDDIR_PAYABLE`, `PROMOTION_REVENUE` |
| `NotificationType` | `PAYMENT_CREATED`, `PAYMENT_APPROVED`, `PAYMENT_REJECTED`, `ANNOUNCEMENT_PUBLISHED`, `PROBLEM_CREATED`, `PROBLEM_UPDATED`, `EQUB_JOIN_REQUESTED`, `EQUB_JOIN_DECIDED`, `EQUB_ROUND_DRAWN`, `IDDIR_JOIN_REQUESTED`, `IDDIR_CLAIM_UPDATED`, `LOST_FOUND_CREATED`, `ROOM_LISTING_CREATED`, `PROMOTION_PUBLISHED` |

---

## 2. Unresolved Assumptions & Open Questions (Section 27 + Contract Gaps)

Per Section 27, the items below still require confirmation from their designated owners (until changed via `CONTRACT CHANGE`, the contract applies as written):

| ID | Topic | Current Assumption | Owner to Confirm |
| --- | --- | --- | --- |
| `A-1` | Resident registration | Residents self-register with a condo code; committee verifies. Committee can also create residents directly with a temporary password. | Backend lead with committee |
| `A-2` | Rooms and units | Residency is by block, floor, and unit. Rentals are separate listings visible only to the same condominium. | React and Flutter leads |
| `A-3` | Equb rounds | Rounds equal the number of approved members at start; each member wins once. | Backend lead with an Equb leader |
| `A-4` | Equb late payment | Payout equals contributions actually paid by the draw. Unpaid contributions stay as debts; penalties not included. | Equb leader (open question) |
| `A-5` | Equb draw timing | Draw happens at the due date automatically, or earlier when the owner runs it. | Equb leader |
| `A-6` | Iddir approval | The Iddir leader alone approves claims; no committee vote. | Iddir leader |
| `A-7` | Promotion price | Flat fee per promotion, paid by bank transfer and recorded manually. | Platform owner |
| `A-8` | Promotion visibility | Platform-scope promotions are public; condo-scope promotions are visible on the public page too, marked by condominium. | Platform owner |
| `A-9` | Platform cash | Platform never holds resident money. Payouts and payments are simulated. | Platform owner |
| `A-10` | Languages | Amharic, Afan Oromo, and English only. Tigrinya is not in this version. | Team |
| `A-11` | Loza Setegn | Not assigned in this plan. | Team lead |

### Additional Spec Details to Obtain from `openapi.yaml` / Backend Lead
- **`openapi.yaml` missing from repository** — Referenced in Contract Sections 1.1, 24.1, and 26.1 as the machine-readable specification and mock source, not yet available in this repository.
- **Shared dev `[backend-host]`** (Section 5.1) — placeholder pending Week 1 deployment URL.
- **Pre-registration ID & feature file-upload mechanism** — `POST /reports` is explicitly documented as `multipart/form-data` (`image` file), whereas `POST /auth/register` (`frontIdUrl`, `backIdUrl` shown as `<uploaded id>`), `POST /rooms` (`photos`), `POST /iddirs/:id/claims` (optional document), `POST /lost-found` (`photo`), and `POST /lost-found/:id/messages` (`PHOTO`) do not document whether files use inline `multipart/form-data` or a separate `/uploads` endpoint.
- **Missing field-level request/response JSON schemas** for summary-table and partially specified endpoints:
  - `GET /public/condos/:code/units` (exact block/unit JSON structure and error code on invalid code)
  - `POST /auth/refresh` (exact response JSON keys beyond new tokens)
  - `POST /auth/change-password` (exact response body)
  - `GET /charges/me`, `GET /announcements`, `GET /reports/me`, `POST /reports/:id/responses`
  - `POST /equbs`, `GET /equbs`, `GET /equbs/:id`, `POST /equbs/:id/join-requests`, `GET /equbs/:id/join-requests`, `POST /equbs/:id/start`, `POST /equbs/:id/rounds/:roundNo/draw`, `POST /equbs/:id/cancel`, `POST /disbursements/:id/mark-paid`
  - `GET /iddirs`, `POST /iddirs/:id/join-requests`, `POST /iddirs/:id/join-requests/:memberId/decision`, `POST /iddirs/:id/dues/generate`, `POST /iddirs/:id/claims`, `GET /iddirs/:id/claims`, `PATCH /iddirs/:id/claims/:claimId`
  - `POST /rooms`, `GET /rooms`, `PATCH /rooms/:id`
  - `POST /lost-found`, `GET /lost-found`, `PATCH /lost-found/:id`, `POST /lost-found/:id/claim`, `GET /lost-found/:id/messages`, `POST /lost-found/:id/messages`
  - `GET /public/promotions`, `GET /public/promotions/:id`, `POST /public/promotions/:id/view`, `POST /public/promotions/:id/click`
  - `GET /notifications`, `PATCH /notifications/:id/read`, `POST /notifications/read-all`
  - Exact Socket.IO payload fields for events other than `payment:created` (Section 12.4).
