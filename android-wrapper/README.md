# BANK MINI MSA AL-ITTIHAD — Android TWA release preparation

This directory contains the Android Trusted Web Activity configuration and Windows helper scripts. The live website and financial database are not modified by Android packaging.

## Application identity

- Web app: https://alittihad01.github.io/pptq-al-ittihad-malakke-Belawa/bank-mini.html
- Web manifest: https://alittihad01.github.io/pptq-al-ittihad-malakke-Belawa/manifest.json
- App name: BANK MINI MSA AL-ITTIHAD
- Android application ID: `id.msa.bankmini`
- Display: standalone; orientation: portrait
- TWA configuration: [twa-manifest.json](twa-manifest.json)

## What has been checked

- GitHub Pages publishes the app and Digital Asset Links endpoint.
- The PWA manifest and TWA package ID, host, start URL, and app name pass the repository preflight.
- The current published icon assets are SVG. Android launcher PNG compatibility is still a release check and must be resolved if Bubblewrap rejects the SVG.
- The Digital Asset Links JSON is reachable, but its fingerprint is NOT verified against the final signing certificate.

## Local build prerequisites

Previously observed on the Windows 11 computer:
- Temurin JDK 17: `C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot`
- Android SDK: `C:\Users\WIN11\AppData\Local\Android\Sdk`
- Node.js and npm were installed.
- Bubblewrap was installed.
- Android SDK Command-line Tools (latest) had not been confirmed and Bubblewrap doctor had previously reported an SDK configuration error.

Install Android Studio and, in SDK Manager > SDK Tools, install **Android SDK Command-line Tools (latest)** and **Android SDK Platform-Tools**. Then run `CEK-ANDROID.bat`. Do not build while Bubblewrap doctor reports blocking JDK/SDK errors.

## Signing key security

The private signing key is intentionally not stored in GitHub. The folder's `.gitignore` excludes `*.keystore`, `*.jks`, and signing notes.

Create the release keystore locally with the alias `bank-mini-msa`, and keep at least two secure offline backups. Never send the keystore or passwords in chat, email, or GitHub. Never create a replacement key casually after publishing; losing the original signing key can block future updates unless Play App Signing recovery is available.

Run `CEK-SIGNING.bat` to display the certificate SHA-256 fingerprint after the keystore exists. This is a local command; the password is entered only into the keytool prompt.

**Important:** the fingerprint currently in `../.well-known/assetlinks.json` is unverified. Do not assume it matches. After Play Console is configured, use the SHA-256 fingerprint for the actual Play App Signing certificate in Digital Asset Links. The upload certificate and Play app-signing certificate can be different.

## Build

1. Confirm JDK 17, Android SDK Command-line Tools (latest), and Platform-Tools.
2. Create the private release keystore locally with alias `bank-mini-msa`.
3. Run `CEK-ANDROID.bat` and resolve all blocking errors.
4. Run `CEK-SIGNING.bat` and retain the certificate details securely.
5. Run `BUILD-ANDROID.bat`. Enter passwords only into the local Bubblewrap prompts.
6. Confirm that `app-release-bundle.aab` exists and has non-zero size. The helper now performs this check.

The expected output is `app-release-bundle.aab` in this directory. A file's existence alone does not prove Play policy compliance or a successful store review.

## Remaining owner / policy work before Play submission

- Complete the legal entity for the organization that will own and operate the financial service.
- Obtain a D-U-N-S number and create a Google Play Console Organization account using matching legal details.
- Verify that the organization is legally authorized to provide the savings/financing services described in the app. Do not imply that the service is a licensed bank unless that status is documented.
- Finalize the privacy policy with actual data practices, retention/deletion process, and an active official contact channel.
- Complete the Financial features declaration, Data safety, app access/demo credentials, target audience, content rating, and store listing accurately.
- Use the correct Play App Signing SHA-256 fingerprint in Digital Asset Links.
- Test login, account access, savings balances, transaction history, top-up verification, and financing requests using test accounts and non-production data.
- Upload to an internal testing track and resolve review feedback before production release.

## Honest status

This repository is prepared for the next local Android build attempt. It does not yet contain a verified release keystore, a verified AAB, a confirmed Play App Signing fingerprint, a completed Play Console Organization account, or Play approval. Do not describe the app as ready to upload until these checks are completed.
