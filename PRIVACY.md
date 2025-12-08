# Privacy Policy for Vacuum

**Last Updated:** November 29, 2024

## Overview

Vacuum is a macOS menu bar utility designed to help you manage running applications on your Mac. This privacy policy explains how Vacuum handles your data.

## Data Collection

**Vacuum does NOT collect, store, or transmit any personal data.**

Specifically:
- ✅ **No analytics** - We do not track your usage
- ✅ **No crash reports** - No data is sent to external servers
- ✅ **No personal information** - We don't collect names, emails, or any identifiable information
- ✅ **No user accounts** - Vacuum does not require or support user accounts

## Data Usage

Vacuum operates entirely locally on your Mac and performs the following actions:

### Application Information
- **Reads:** The list of currently running applications on your system
- **Purpose:** To display them in the Vacuum interface
- **Storage:** This information is not stored permanently; it's only retrieved in real-time when you open Vacuum

### User Preferences
- **Reads/Writes:** Your app preferences (theme selection, safe list, launch at login settings)
- **Purpose:** To remember your settings between app launches
- **Storage:** Stored locally in macOS UserDefaults on your device only
- **Location:** `~/Library/Preferences/com.oplta.Vacuum.plist`

### Application Termination
- **Action:** Vacuum can quit or force quit applications at your request
- **Purpose:** Core functionality of the app
- **Data Sent:** None - all operations happen locally via macOS system APIs

## Network Usage

Vacuum requests the **Network Client** capability in its entitlements for potential future features (such as checking for updates). **Currently, Vacuum does not make any network connections.**

If future versions include network features (e.g., auto-update checks), this policy will be updated accordingly.

## Third-Party Services

Vacuum does not integrate with any third-party services, analytics platforms, or advertising networks.

## Data Sharing

**We do not share any data because we do not collect any data.**

## Your Rights

Since Vacuum does not collect personal data:
- You have full control over your local preferences
- You can delete all Vacuum data by deleting the app and its preference file
- No data exists on external servers

## Children's Privacy

Vacuum does not knowingly collect information from children. The app is designed for general use and does not require any personal information.

## System Permissions

Vacuum operates within Apple's **App Sandbox** for your security. The app requests:

1. **App Sandbox** - Required for Mac App Store distribution
2. **Network Client** - Reserved for future update checks (currently unused)

Vacuum does not request:
- ❌ Accessibility permissions
- ❌ Screen recording permissions  
- ❌ Full disk access
- ❌ Camera or microphone access

## Changes to This Policy

We may update this Privacy Policy from time to time. Any changes will be posted at:
**https://github.com/oplta/Vacuum/blob/main/PRIVACY.md**

The "Last Updated" date at the top will be revised accordingly.

## Contact

If you have questions about this Privacy Policy, please:
- Open an issue on GitHub: https://github.com/oplta/Vacuum/issues
- Open an issue on GitHub: https://github.com/oplta/Vacuum/issues

## Compliance

Vacuum complies with:
- Apple's App Store Review Guidelines
- Apple's App Sandbox requirements
- macOS security best practices

---

**Summary:** Vacuum is a privacy-first application. All operations are local to your Mac. No data is collected, stored externally, or shared with third parties.
