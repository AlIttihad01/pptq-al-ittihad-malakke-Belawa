# BANK MINI MSA AL-ITTIHAD — Android TWA preparation

This folder is reserved for the Android Trusted Web Activity (TWA) wrapper.
The live website and its financial database are not modified by this preparation.

## Verified application settings

- Web app: https://alittihad01.github.io/pptq-al-ittihad-malakke-Belawa/bank-mini.html
- Web manifest: https://alittihad01.github.io/pptq-al-ittihad-malakke-Belawa/manifest.json
- App name: BANK MINI MSA AL-ITTIHAD
- Short name: BANK MINI MSA
- Proposed Android application ID: id.msa.bankmini
- Language: id-ID
- Display: standalone
- Orientation: portrait

## Build prerequisites

Install Android Studio and, in SDK Manager > SDK Tools, install **Android SDK Command-line Tools (latest)**. Confirm the SDK directory contains the cmdline-tools component. Use a supported JDK 17 installation and configure Bubblewrap to use that exact JDK and Android SDK path.

The previous Windows setup check found:
- Temurin JDK 17 was installed and worked in the CMD session where JAVA_HOME/PATH were set.
- Android SDK path: `C:\Users\WIN11\AppData\Local\Android\Sdk`
- Android SDK Command-line Tools directory was missing at the time of the check.
- Bubblewrap doctor reported an Android SDK configuration problem.

## Next local build sequence

From a Windows Command Prompt, after installing the missing SDK tools and confirming the paths:

```bat
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "PATH=%JAVA_HOME%\bin;%PATH%"
bubblewrap updateConfig --jdkPath "%JAVA_HOME%"
bubblewrap updateConfig --androidSdkPath "C:\Users\WIN11\AppData\Local\Android\Sdk"
bubblewrap doctor
```

Only continue after `bubblewrap doctor` reports no blocking JDK/SDK errors. Then initialize from the live manifest:

```bat
mkdir bank-mini-android
cd bank-mini-android
bubblewrap init --manifest=https://alittihad01.github.io/pptq-al-ittihad-malakke-Belawa/manifest.json
```

Review the generated application ID, start URL, host, launcher icon, version, and signing configuration before building. Do not share or commit the private signing keystore or passwords.

```bat
bubblewrap build
```

The expected release artifact is an Android App Bundle (.aab). A successful command and a generated AAB file must be verified before calling the build complete.

## Release blockers / owner actions

1. Create and verify a Google Play Console **Organization** developer account. Do not use a Personal account as a workaround for a financial app.
2. Complete the organization's legal identity and D-U-N-S requirements.
3. Complete the Play Console financial-features declaration and any required financial-services documentation.
4. Publish and review the final privacy policy. The current site policy is a draft and must be completed with the actual data practices and a monitored contact channel.
5. Create the Play Console app record, complete Data safety, app access instructions, content rating, target audience, and store listing.
6. Configure Digital Asset Links at `/.well-known/assetlinks.json` using the final package ID and SHA-256 certificate fingerprint. Obtain the correct fingerprint for the certificate used by the installed Play App Signing configuration.
7. Upload the verified AAB to an internal testing track, test sign-in and all critical workflows, then submit for Google review.

## Safety notes

- Never put service-role keys, passwords, signing keystores, or private keys in this repository.
- Never test using real customer transactions or change balances during packaging checks.
- The current web manifest uses SVG icons. Confirm Bubblewrap's generated launcher assets and replace them with proper Android PNG launcher assets if its validation requires PNG.
- This README is a preparation record, not a completed Android project, AAB, Play Store submission, or approval.


## Automation limitation confirmed

The official Bubblewrap CLI currently requires an interactive `init` wizard. It asks the operator to confirm application details and signing-key configuration. There is no supported silent/non-interactive init mode in the CLI at this time. The generated `twa-manifest.json` and Android project are prerequisites for `bubblewrap build`.

The build can be automated after the project and signing key have been created, by supplying the keystore passwords as protected environment variables. Never place those passwords or the keystore in GitHub source files. The official CLI build produces both `app-release-signed.apk` and `app-release-bundle.aab`.

For that reason, this repository does not contain a fabricated signing key, placeholder keystore, or falsely completed Android project. The GitHub Actions preflight workflow checks the PWA source and attempts Bubblewrap's PWA quality validation; it is not an Android signing/build workflow.


## Windows helper prepared

A prefilled TWA configuration is available in `twa-manifest.json`. The helper `BUILD-ANDROID.bat` runs Bubblewrap's non-interactive `update` step (using the prepared manifest) and then `build`. This avoids the interactive `init` wizard while retaining the same generated-project workflow.

Before running it:
1. Install Android SDK Command-line Tools (latest) through Android Studio > SDK Manager > SDK Tools.
2. Put the private file `bank-mini-msa-release.keystore` in this `android-wrapper` folder. It is ignored by Git and must never be committed.
3. Open Command Prompt and run `BUILD-ANDROID.bat` from this folder.
4. Enter the signing password only into Bubblewrap's local prompt. Do not paste it into chat or GitHub.

The script expects Temurin JDK 17 at the previously verified Windows path and Android SDK at the standard user SDK path. If your installation differs, the script needs its paths adjusted. The expected output is `app-release-bundle.aab`; check that the file actually exists before treating the build as complete.

The manifest uses the current PWA host, start URL, app ID `id.msa.bankmini`, and the existing 512px SVG app icon. The SVG icon must still pass Bubblewrap's icon validation during project generation/build; if it does not, replace it with a PNG of at least 512x512 pixels and update `iconUrl`.


### Corrected Bubblewrap command paths

Bubblewrap's `--manifest` option for both `update` and `build` expects the **directory containing** `twa-manifest.json`, not the JSON file path. The Windows helper now passes the `android-wrapper` directory. This matches the current Bubblewrap CLI reference.

The helper first runs `bubblewrap update` to generate the Android project from the prepared TWA manifest, then runs `bubblewrap build`. Bubblewrap will request the keystore and key passwords locally. Do not put those values in this repository or send them in chat.
