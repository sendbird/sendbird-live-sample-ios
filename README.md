# [Sendbird Live](https://sendbird.com/docs/live) Sample for iOS

[![Platform](https://img.shields.io/badge/Platform-iOS-orange.svg)](https://github.com/sendbird/sendbird-live-sample-ios)
[![Language](https://img.shields.io/badge/Language-Swift-orange.svg)](https://github.com/sendbird/sendbird-live-sample-ios)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This repository provides a working sample of Live Event Streaming using Sendbird Live SDK.

In this repository, you can find implementation guide for `video` live event type.

### Video Live
To see the video live event sample, open the `VideoLive.xcodeproj` file. 

## Configure guest login

Enter the App ID of a Live-enabled test application and a user ID on the sign-in screen. If you enter an access token, skip this section.

**Guest login is off by default for new Sendbird applications.** Enable it only for a test application when signing in without a token. Never enable it in production for this sample.

| Setting | Default | For sign-in without a token |
| --- | --- | --- |
| Access token permission | Deny login | Read & Write |

Use a test user ID that has never been issued an access or session token. Users who have been issued a token still need one to sign in.

### Option 1. Use the Sendbird CLI

Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` below with your organization ID and the same test App ID you used in the sample. Check both IDs before running any command. If an AI assistant is helping, it should explain which settings it needs to change and ask for your approval first.

To preview the change, replace `--yes` with `--dry-run`.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 0 --yes
```

### Option 2. Use the Sendbird Dashboard

Select your test application in the [Sendbird Dashboard](https://dashboard.sendbird.com) and go to **Settings > Application > Security**. Under **Access token permission**, select **Read & Write** and click **Save**.

### After testing

Restore the previous access token permission. To return to the default, select **Deny login** and click **Save**, or run this command for the same test application.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 2 --yes
```

--- 

To learn more about Sendbird Live, please visit our [docs page](https://sendbird.com/docs/live/sdk/v1/ios/getting-started/start-your-first-live). 
