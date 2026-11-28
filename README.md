# Accessible Dictionary 9.0 – mod

Modified build of the offline Bangla/English **Accessible Dictionary** APK
(`com.programextended.www.accessibledictionaryoffline`, versionName 9.0).

## What changed

- **One search instead of four.** The four mode buttons (Bn→En, En→Bn, Bn→Bn, En→En)
  are gone. Search auto-detects the script of the typed text and queries:
  - Bengali → `bn_to_bn` + `bn_to_eng`
  - Latin   → `en_to_bn` + `en_to_en`
- **Context-menu search** via `ACTION_PROCESS_TEXT` (and `ACTION_SEND`):
  selecting a word in any app → **Search Dictionary** opens a small floating
  popup with the word, meaning and a short definition, a **✕ close** icon and an
  **Open in app** button. Nothing is sent anywhere; queries are local SQLite.
- **Launcher opens All Results directly** (the old start/tips screen and splash
  delay are skipped).
- **Faster start:** the startup network call was removed; splash delay reduced
  from ~2.5 s to ~0.3 s.
- **UI cleanup:** flat 4 dp bordered search field, same green/white identity.

## APK

`apk/AccessibleDictionary-9.0-mod.apk`

```
SHA-256  86bd6382ac52986b5b98e63fdceb97ff1002c21559074f3ed1e80c893070eafc
CRC32    CC9A0686
```

Signing certificate (self-signed, debug-style):

```
CN=Accessible Dictionary Mod, O=Mod, C=BD
SHA-256 9a1d7648299d7436fcaf05308bb8e293f1fc8b73aee61e3023d4cd1d3bb94251
```

Install note: the signature differs from the store/APKPure build, so uninstall
the existing app first (in-app favorites/history are stored privately and will
be lost).

## Source layout

`src/` mirrors the apktool project tree and contains only the files that were
changed/added. Apply them over a fresh decode of the original APK.

Changed/added files:

- `AndroidManifest.xml` – adds `ProcessTextActivity` (`PROCESS_TEXT` + `SEND`,
  `text/plain`), label `Search Dictionary`.
- `smali/.../ProcessTextActivity.smali` – reads the selected text, queries the
  offline DB, shows the popup.
- `smali/.../DictionaryMainActivity.smali` – null-guards the removed buttons.
- `smali/.../DictionaryMainActivity$a.smali` – startup network call removed,
  local DB init kept.
- `smali/.../splash/SplashActivity.smali` – faster splash, launches All Results.
- `res/layout*/activity_main.xml`, `activity_check_dictionary.xml` – cleaned UI.
- `res/layout/dialog_quick.xml`, `res/drawable/bg_popup.xml` – popup.
- `res/values/styles_quick.xml` – floating dialog theme.

## Build

Requirements: `java`, `apktool` jar, Android build-tools (`zipalign`,
`apksigner`) and a keystore.

```bash
# original APK from APKPure:
#   "Accessible+Dictionary+_+অভিগম্_9.0_APKPure.apk"
APKTOOL_JAR=/path/to/apktool_2.11.1.jar \
ORIG_APK=/path/to/original.apk \
KEYSTORE=/path/to/ks.jks KS_PASS=pass KEY_PASS=pass KEY_ALIAS=key \
./build.sh
```

`build.sh` decodes the original APK, overlays `src/`, rebuilds, zipaligns and
signs to `dist/AccessibleDictionary-9.0-mod.apk`.

## Disclaimer

Unofficial modification for personal use. The original application and its
dictionary data belong to their respective authors. This repo contains only the
patch files and a built APK, not the original assets/database.
