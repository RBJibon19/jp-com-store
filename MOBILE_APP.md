# JP.com Android + iPhone app

This branch adds a Capacitor wrapper around the existing JP.com storefront. It keeps the current GitHub Pages website and the existing Supabase project as the source of products, images, admin access, and orders.

## App identity

- Display name: JP.com
- App ID: com.jpcom.store
- Web source: the existing root index.html
- Capacitor web output: www/
- Platforms: Android and iOS

## Requirements

Use Node.js 24 or newer. Android builds require Android Studio and an Android SDK. iOS builds require macOS, Xcode, and Xcode Command Line Tools.

## First-time setup

```bash
npm install
npm run build:web
npx cap add android
npx cap add ios
npx cap sync
```

## Open native projects

```bash
npx cap open android
npx cap open ios
```

Run and test Android from Android Studio. Run and test iPhone from Xcode on a Mac.

## Updating the app after changing the store website

```bash
npm run cap:sync
```

The mobile app copies the current root index.html into www before syncing. Keep the existing Supabase URL, publishable key, tables, storage bucket, and policies unchanged.

## Release notes

A signed Android APK/AAB and a signed iOS IPA require platform-specific release signing. iOS builds require Apple signing credentials and provisioning; App Store distribution also requires an Apple Developer account. Never commit signing certificates, private keys, passwords, or service-role secrets to this repository.
