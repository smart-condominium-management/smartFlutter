# Smart Condominium — Flutter API Integration Checklist

> **Authoritative sources:** Smart Condominium Management System Prototype API & Integration Contract v1.1 (26 November 2026) and [FLUTTER_API_REFERENCE.md](FLUTTER_API_REFERENCE.md).  
> **Allowed statuses:** `NOT STARTED` | `IN PROGRESS` | `BLOCKED` | `VERIFIED`  
> **Verification rule:** Items are marked `VERIFIED` only when actually tested/executed with observed passing output.

---

## 1. Authentication and Registration

| Item | Status | Notes |
| --- | --- | --- |
| Lookup blocks & units via `GET /public/condos/:code/units` | `BLOCKED` | Exact response JSON schema & invalid-code behavior pending `openapi.yaml` / Backend confirmation |
| Self-register resident via `POST /auth/register` (`PENDING_ACTIVATION`) | `BLOCKED` | Depends on ID photo upload mechanism (`frontIdUrl`, `backIdUrl`) confirmation |
| Resident login via `POST /auth/login` with `X-Client-App: flutter-resident` | `NOT STARTED` | Login UI & repository not implemented yet (Foundation stage) |
| Load current user via `GET /auth/me` | `NOT STARTED` | Pending auth feature implementation |
| Temporary password flow via `POST /auth/change-password` (`mustChangePassword` / `403 PASSWORD_CHANGE_REQUIRED`) | `IN PROGRESS` | Session interceptor hook (`onPasswordChangeRequired`) implemented; UI & API integration pending |
| Logout via `POST /auth/logout` (`204`, clears `flutter_secure_storage`) | `NOT STARTED` | Pending auth feature implementation |
| Handle `403 ACCOUNT_NOT_VERIFIED`, `403 ACCOUNT_SUSPENDED`, `403 ROLE_NOT_ALLOWED`, `429 RATE_LIMITED` | `IN PROGRESS` | Error codes mapped in `AppErrorLocalizer` and `AuthInterceptor`; UI screens & live API tests pending |

---

## 2. API Client and Headers

| Item | Status | Notes |
| --- | --- | --- |
| Configure `/api/v1` base path and `--dart-define` (`API_BASE_URL`, `API_BASE_PATH`) | `IN PROGRESS` | Implemented in `ApiConstants` with `http://localhost:4000` local default; runtime integration against live API pending |
| Attach `X-Client-App: flutter-resident` on requests | `IN PROGRESS` | Implemented in `HeadersInterceptor`; unit test written, execution blocked on host by WDAC |
| Attach dynamic `Accept-Language` (`am`, `om`, `en`) from `localeProvider` | `IN PROGRESS` | Implemented in `HeadersInterceptor`; unit test written, execution blocked on host by WDAC |
| Omit `Authorization` on `/public/*`, `/auth/login`, `/auth/register`, `/auth/refresh` | `IN PROGRESS` | Implemented in `AuthInterceptor`; unit test written, execution blocked on host by WDAC |
| Attach UUID v4 `Idempotency-Key` on `POST /payments` (recommended) | `IN PROGRESS` | Implemented in `HeadersInterceptor` + `DioClient.idempotencyOptions`; unit test written, execution blocked on host by WDAC |
| Attach UUID v4 `Idempotency-Key` on `POST /equbs/:id/join-requests` and `POST /iddirs/:id/claims` (recommended) | `IN PROGRESS` | Implemented in `HeadersInterceptor`; unit test written, execution blocked on host by WDAC |
| Obtain shared dev `[backend-host]` URL (Contract Section 5.1) | `BLOCKED` | Placeholder in contract; awaiting Backend lead Week 1 URL |

---

## 3. Token Storage and Refresh

| Item | Status | Notes |
| --- | --- | --- |
| Store `accessToken` and `refreshToken` in `flutter_secure_storage` | `IN PROGRESS` | `SecureStorageService` and `StorageKeys` implemented; live token flow not yet tested |
| Single-flight refresh-token rotation via `POST /auth/refresh` on `401 TOKEN_EXPIRED` | `IN PROGRESS` | Implemented in `AuthInterceptor`; unit test written, execution blocked on host by WDAC |
| Persist both newly rotated `accessToken` and `refreshToken` | `IN PROGRESS` | Implemented in `AuthInterceptor`; awaiting test execution & live backend test |
| Retry failed request at most once (`_retriedAfterRefresh`) | `IN PROGRESS` | Loop guard implemented in `AuthInterceptor`; unit test written, execution blocked on host by WDAC |
| Clear tokens & session on `401 UNAUTHORIZED` or failed refresh | `IN PROGRESS` | Implemented in `AuthInterceptor` (`authSessionProvider`); awaiting test execution |

---

## 4. Error Handling and Localization

| Item | Status | Notes |
| --- | --- | --- |
| Parse `{ error: { code, message, details } }` into `AppException` (`errorCode`, `details`) | `IN PROGRESS` | Implemented in `ErrorMappingInterceptor` & `AppException`; unit test written, execution blocked on host by WDAC |
| Never display backend `error.message` directly to users | `IN PROGRESS` | Enforced via `AppErrorLocalizer`; unit test written, execution blocked on host by WDAC |
| Localize all 21 documented Section 20 error codes (`en`, `am`, `om`) | `IN PROGRESS` | ARB entries & `AppErrorLocalizer` implemented; `flutter gen-l10n` passed, runtime widget/unit tests pending |
| Generate `AppLocalizations` (`en`, `am`, `om`) via `flutter gen-l10n` | `VERIFIED` | `flutter gen-l10n` ran and succeeded (`0` errors) |
| Static analysis (`flutter analyze`) & formatting (`dart format`) | `VERIFIED` | `dart format` and `flutter analyze` ran with `0` issues |

---

## 5. Socket.IO

| Item | Status | Notes |
| --- | --- | --- |
| Configure Socket.IO origin (`API_ORIGIN`, without `/api/v1`) and path `/socket.io` | `IN PROGRESS` | Implemented in `ApiConstants` & `SocketService`; live handshake not yet tested |
| Authenticated handshake (`auth: { token: accessToken }`) & public handshake (`auth: {}`) | `IN PROGRESS` | Implemented in `SocketService.connect`; live server test pending |
| Handle handshake rejection (`connect_error` `UNAUTHORIZED`) | `IN PROGRESS` | Hook implemented in `SocketService`; live server test pending |
| Reconnect Socket.IO with new token after refresh rotation | `IN PROGRESS` | `dioClientProvider` wired to `socketService.reconnectWithToken`; live test pending |
| Refetch active REST lists on reconnect (`addReconnectListener`) | `IN PROGRESS` | Hook implemented in `SocketService`; feature screens pending |
| Event deduplication using documented `payload['id']` | `IN PROGRESS` | `SocketEventDeduplicator` implemented; unit test written, execution blocked on host by WDAC |
| Verify real-time payloads for all resident events beyond `payment:created` | `BLOCKED` | Only `payment:created` has a sample JSON payload in Section 12.4; other event shapes pending `openapi.yaml` / Backend confirmation |

---

## 6. Feature Endpoint Integration

| Feature / Endpoint Group | Status | Notes |
| --- | --- | --- |
| Home balance & treasury (`GET /residents/me/balance`) | `NOT STARTED` | Foundation only; screen & repository not started |
| Payments (`POST /payments`, `GET /payments/me`) | `NOT STARTED` | Foundation only; screen & repository not started |
| Resident charges (`GET /charges/me?type=...`) | `BLOCKED` | Full response schema pending `openapi.yaml` / Backend confirmation |
| Announcements (`GET /announcements`, `POST /announcements/:id/read`) | `BLOCKED` | Full response schema & filter details pending `openapi.yaml` |
| Maintenance reports (`POST /reports`, `GET /reports/me`, `POST /reports/:id/responses`) | `BLOCKED` | `POST /reports` schema confirmed; `GET /reports/me` & `/responses` schemas pending `openapi.yaml` |
| Equb (`POST /equbs`, `GET /equbs`, `GET /equbs/:id`, join, start, rounds, draw, cancel, mark-paid) | `BLOCKED` | `GET /equbs/:id/rounds` sample present; full request/response schemas & Section 27 `A-3`–`A-5` pending |
| Iddir (`GET /iddirs`, join, claims, leader actions, dues, mark-paid) | `BLOCKED` | Full request/response schemas & Section 27 `A-6` pending |
| Free room locator (`POST /rooms`, `GET /rooms`, `PATCH /rooms/:id`) | `BLOCKED` | Full request/response schemas & photo upload mechanism pending `openapi.yaml` |
| Lost & found and chat (`POST/GET/PATCH /lost-found*`, `/messages`) | `BLOCKED` | Full request/response schemas & photo upload mechanism pending `openapi.yaml` |
| Public promotions (`GET /public/promotions*`, `/view`, `/click`) | `BLOCKED` | Full response schemas & Section 27 `A-7`–`A-8` pending |
| Notifications (`GET /notifications`, `PATCH /notifications/:id/read`, `POST /notifications/read-all`) | `BLOCKED` | Full response schemas pending `openapi.yaml` |

---

## 7. File Uploads

| Item | Status | Notes |
| --- | --- | --- |
| `FormData` / `multipart/form-data` support in `DioClient.postMultipart` (no forced JSON content type) | `IN PROGRESS` | Implemented in `DioClient` & `HeadersInterceptor`; unit test written, execution blocked on host by WDAC |
| Maintenance photo upload (`POST /reports`, JPEG/PNG, <= 5 MB, >= 300 px short side, client compression) | `NOT STARTED` | Image compression & UI integration not implemented yet |
| Pre-registration ID photo upload (`frontIdUrl`, `backIdUrl` on `POST /auth/register`) | `BLOCKED` | Upload endpoint/mechanism not specified in Contract v1.1 |
| Room photos (`POST /rooms`), Lost & Found photo (`POST /lost-found`, `/messages`), Iddir claim document (`POST /iddirs/:id/claims`) | `BLOCKED` | Upload endpoint/multipart format not specified in Contract v1.1 |

---

## 8. Testing and Acceptance Criteria

| Item | Status | Notes |
| --- | --- | --- |
| Web production compilation (`flutter build web --no-tree-shake-icons`) | `VERIFIED` | Compiled cleanly (`build\web`, exit code `0`) |
| Automated unit & widget tests (`flutter test`: `dio_client_test.dart`, `error_localizer_test.dart`, `widget_test.dart`) | `BLOCKED` | Blocked on current Windows host because WDAC blocks `flutter_tester.exe`; needs execution on unrestricted host/CI |
| Contract Acceptance Tests `A1-1`–`A1-9` (Auth, tenant isolation, token refresh/reuse) | `NOT STARTED` | Pending feature implementation & dev API |
| Contract Acceptance Tests `A2-1`–`A2-7` (Home balance & payments) | `NOT STARTED` | Pending feature implementation & dev API |
| Contract Acceptance Tests `A3-1`–`A3-5` (Trilingual announcements) | `NOT STARTED` | Pending feature implementation & dev API |
| Contract Acceptance Tests `A4-1`–`A4-5` (Maintenance Vision AI triage & `FALLBACK` UI) | `NOT STARTED` | Pending feature implementation & dev API |
| Contract Acceptance Tests `A13-1`–`A13-8` (Equb lifecycle) | `NOT STARTED` | Pending feature implementation & dev API |
| Contract Acceptance Tests `A14-1`–`A14-5` (Iddir dues & claims) | `NOT STARTED` | Pending feature implementation & dev API |
| Room locator, Lost & Found chat, and Public Promotions acceptance checks (Sections 15, 16, `A17-1`–`A17-4`) | `NOT STARTED` | Pending feature implementation & dev API |

---

## 9. Unresolved Backend Questions (Contract Section 27 & Missing Artifacts)

| ID / Topic | Question / Assumption to Confirm | Owner | Status |
| --- | --- | --- | --- |
| `openapi.yaml` | Machine-readable OpenAPI spec & Prism mock server not yet in repository (Sections 1.1, 24.1, 26.1) | Backend lead | `BLOCKED` |
| Shared dev URL | Deployed `[backend-host]` for `https://[backend-host]/api/v1` (Section 5.1) | Backend lead | `BLOCKED` |
| File upload endpoint | Mechanism to obtain `frontIdUrl` / `backIdUrl` (Section 7.1) and upload room/lost-found/Iddir claim files | Backend lead | `BLOCKED` |
| `A-1` | Self-registration with condo code + committee verification + committee temporary password creation | Backend lead with committee | `BLOCKED` |
| `A-2` | Residency by block/floor/unit; rentals as separate listings visible only to same condominium | React & Flutter leads | `BLOCKED` |
| `A-3` | Equb rounds equal approved members at start; each member wins once | Backend lead with Equb leader | `BLOCKED` |
| `A-4` | Equb payout equals contributions actually paid by draw; unpaid stay as debts; no penalties | Equb leader | `BLOCKED` |
| `A-5` | Equb draw runs at due date automatically, or earlier when owner runs it | Equb leader | `BLOCKED` |
| `A-6` | Iddir leader alone approves claims; no committee vote | Iddir leader | `BLOCKED` |
| `A-7` | Flat fee per promotion, paid by bank transfer and recorded manually | Platform owner | `BLOCKED` |
| `A-8` | Platform-scope promotions public; condo-scope promotions public too, marked by condominium | Platform owner | `BLOCKED` |
| `A-9` | Platform never holds resident money; payouts and payments are simulated | Platform owner | `BLOCKED` |
| `A-10` | Languages limited to Amharic (`am`), Afan Oromo (`om`), and English (`en`); no Tigrinya in v1.1 | Team | `BLOCKED` |
| `A-11` | Assignment status of Loza Setegn | Team lead | `BLOCKED` |
