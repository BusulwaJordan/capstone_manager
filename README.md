
# Capstone Manager

A Flutter + Riverpod application to manage capstone projects, participants, assignments, and outcomes. This README documents setup, development, builds, and troubleshooting steps (including mobile networking fixes for SocketException "Failed host lookup").

> Project root: `lib/` contains the app source. The app uses Supabase for backend services via `supabase_flutter`.

## Table of contents

- [Quick summary](#quick-summary)
- [Prerequisites](#prerequisites)
- [Configuration & secrets](#configuration--secrets)
- [Project structure](#project-structure)
- [Local development (run & debug)](#local-development-run--debug)
- [Builds (APK / AAB / iOS)](#builds-apk--aab--ios)
- [Common issues & troubleshooting](#common-issues--troubleshooting)
	- [SocketException: Failed host lookup (DNS) — mobile networking error](#socketexception-failed-host-lookup-dns---mobile-networking-error)
- [Testing & static analysis](#testing--static-analysis)
- [Style, formatting & recommended tools](#style-formatting--recommended-tools)
- [Key files and where to look](#key-files-and-where-to-look)
- [Contributing](#contributing)
- [License & contact](#license--contact)

## Quick summary

- Flutter app using Riverpod for state management.
- Supabase backend configured in `lib/core/constants/app_constants.dart` (supabase URL & anon key).
- Core features:
	- Participants management (profile, assign/edit, recent projects)
	- Projects with team assignment and outcomes
	- File uploads to Supabase storage for outcomes

## Prerequisites

- Flutter SDK (stable channel recommended). Verify with:

```powershell
flutter --version
```

- Android SDK (for Android builds) and a configured device/emulator.
- For iOS builds, macOS + Xcode required.
- A Supabase project or remote backend reachable from the test device.

## Configuration & secrets

This project stores Supabase settings in `lib/core/constants/app_constants.dart`. Update those constants with your Supabase project values before running:

- `AppConstants.supabaseUrl` — e.g. `https://<project>.supabase.co`
- `AppConstants.supabaseAnonKey` — the anon/public key

IMPORTANT: Do not commit production keys to a public repository. Use a secrets manager or environment-specific configuration for production.

If you want environment-driven configs, consider `flutter_dotenv` and loading keys via `.env` (excluded from VCS).

## Project structure (high-level)

- `lib/`
	- `main.dart` — app entrypoint; initializes Supabase
	- `core/` — constants, themes, helpers
	- `data/` — datasources and repositories (e.g., `datasources/supabase_client.dart`, `repositories/*`)
	- `features/` — feature folders (participants, projects, presentation, UI pages)
	- `assets/`, platform directories (android/ios/windows/etc.)

## Local development (run & debug)

1. Install dependencies:

```powershell
flutter pub get
```

2. Run static analysis:

```powershell
flutter analyze
```

3. Launch on a connected device or emulator:

```powershell
# list devices
flutter devices

# run on default device
flutter run

# or run on a specific device id
flutter run -d <device-id>
```

Notes on networking (important for debugging): see Troubleshooting below if you get `SocketException: Failed host lookup`.

## Builds (APK / AAB / iOS)

Build release APK (single APK):

```powershell
flutter build apk --release
```

Build split-per-ABI APKs:

```powershell
flutter build apk --split-per-abi
```

Build AAB (Android App Bundle):

```powershell
flutter build appbundle --release
```

Disabling icon font tree-shaking (not usually recommended):

```powershell
flutter build apk --release --no-tree-shake-icons
```

iOS release builds require Xcode/macOS:

```bash
# on macOS
flutter build ipa
```

## Common issues & troubleshooting

### SocketException: Failed host lookup (DNS) — mobile networking error

Symptoms: On a real device or emulator, the app throws a `ClientException` with an inner `SocketException` and message like `Failed host lookup: 'yluaocbyudebfyelxioo.supabase.co'` or similar.

Possible causes & fixes (ordered by likelihood):

1. Missing Android INTERNET permission (Android)
	 - Manifest must include `<uses-permission android:name="android.permission.INTERNET" />` in `android/app/src/main/AndroidManifest.xml`.
	 - This repo includes that permission. If you forked or reverted, re-add it.

2. Host unreachable / DNS issues
	 - Try opening the Supabase URL in the device browser. If it fails there, device/network/DNS is the issue (Wi‑Fi, VPN, captive portal).
	 - Switch networks (Wi‑Fi vs mobile data) or disable VPN.

3. Using `localhost` or 127.0.0.1 in app config
	 - `localhost` on the device refers to the device itself, not your development machine.
	 - For Android emulator, use `10.0.2.2` (Android emulator) or `10.0.3.2` (Genymotion) to reach host machine services.
	 - For a real device, use your machine's LAN IP (e.g., `192.168.1.100`) and ensure your backend binds to `0.0.0.0` and is reachable.

4. Supabase URL mis-typed or not HTTPS
	 - Confirm `lib/core/constants/app_constants.dart` contains your correct Supabase URL and it starts with `https://`.

5. Network security or App Transport Security (iOS)
	 - For non-HTTPS endpoints on iOS, add ATS exceptions in `ios/Runner/Info.plist` (prefer migrating to HTTPS instead).

Debug steps to reproduce and collect logs:

- Add this small helper and trigger it from the app (temporary debug button). It performs DNS lookup + HTTP GET and prints results to the console:

```dart
import 'dart:io';
import 'package:http/http.dart' as http;

Future<void> debugNetwork() async {
	final host = 'yluaocbyudebfyelxioo.supabase.co';
	try {
		print('Resolving $host...');
		final list = await InternetAddress.lookup(host);
		print('Resolved: $list');

		final url = Uri.parse('https://$host');
		print('HTTP GET $url ...');
		final res = await http.get(url);
		print('HTTP status: ${res.statusCode}');
		print('Body (short): ${res.body.substring(0, res.body.length.clamp(0, 200))}');
	} on SocketException catch (e) {
		print('SocketException: $e');
	} catch (e, st) {
		print('Other error: $e\n$st');
	}
}
```

Run the app on the target device and check the console logs; paste the logs here if you'd like help interpreting them.

### Other runtime issues

- If you see a runtime cast error like `type 'null' is not a subtype of type 'String' in type cast` in the Projects -> Team tab, this project normalizes snake_case Supabase responses into camelCase before calling generated model `fromJson` code (see `lib/data/repositories/project_repository.dart`). If you add custom queries to Supabase, ensure keys match model expectations or normalize them similarly.

## Testing & static analysis

- Run unit/widget tests (if present):

```powershell
flutter test
```

- Lint / analyze:

```powershell
flutter analyze
```

- Format & fix imports:

```powershell
dart format .
```

## Style, formatting & recommended tools

- Follow Dart/Flutter best practices and the project's `analysis_options.yaml`.
- Recommended: VS Code or Android Studio with Flutter & Dart plugins.
- Consider adding pre-commit hooks to run `dart format` and `flutter analyze`.

## Key files and where to look (developer notes)

- `lib/main.dart` — app entry; initializes Supabase via `lib/data/datasources/supabase_client.dart`.
- `lib/core/constants/app_constants.dart` — Supabase URL & anon key.
- `lib/data/datasources/supabase_client.dart` — wraps `supabase_flutter` initialization.
- `lib/data/repositories/*.dart` — API calls to Supabase (e.g., `project_repository.dart` normalizes snake_case to camelCase keys for model parsing).
- `lib/features/participants/presentation/pages/participant_detail_page.dart` — participant profile UI, assign/edit flows, recent projects.
- `lib/features/projects/presentation/pages/project_detail_page.dart` — project detail page; Team tab displays assigned participants.

If you are debugging networking or models, start in these files.

## Contributing

- Fork the repository and open a pull request.
- Run `flutter analyze` and `flutter test` before submitting a PR.
- Add tests for new features where applicable.

## License & contact

- This project does not include a license file in the repository snapshot. Add `LICENSE` with the license you want (MIT, Apache-2.0, etc.).

- Questions / issues: open GitHub issues on the repository or contact the maintainers listed in the repo metadata.

---

If you want, I can:
- Add the debug network button to a safe debug-only route and run it on your connected device, capture logs, and interpret the failure.
- Convert `lib/core/constants/app_constants.dart` to use a safer environment-driven approach (e.g., `flutter_dotenv`) and show how to keep secrets out of source control.
- Add a short CONTRIBUTING.md and a license file.

Tell me which of the above you'd like me to do next.
