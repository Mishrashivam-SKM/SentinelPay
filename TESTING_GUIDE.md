# SentinelPay AI: End-to-End Testing Guide

This guide will walk you through setting up your environment (including the Android SDK) and testing the complete SentinelPay AI application flow.

---

## Part 1: Android SDK Setup

I checked your system, and the Android SDK is not located in the standard macOS directory (`~/Library/Android/sdk`) nor is it available in your path. 

To "put" the Android SDK on your Mac and build the APK, follow these steps:

### The Easiest Method (Recommended)
1. Download and install [Android Studio for Mac](https://developer.android.com/studio).
2. Open Android Studio. On the first launch, the **Android Studio Setup Wizard** will automatically download and install the Android SDK to `~/Library/Android/sdk`.
3. Accept the SDK licenses when prompted.
4. Open your terminal and add the SDK to your path by appending this to your `~/.zshrc` file:
   ```bash
   export ANDROID_HOME=$HOME/Library/Android/sdk
   export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
   export PATH=$PATH:$ANDROID_HOME/platform-tools
   ```
5. Run `source ~/.zshrc` and then you can successfully run `flutter build apk`.

---

## Part 2: End-to-End (E2E) App Testing

Once you run `flutter run` on a physical device or emulator, verify the application by executing the following flow.

### 1. First Launch & Authentication
- **Action**: Launch the app.
- **Expected**: 
  - The Splash screen appears briefly.
  - You are redirected to the **Onboarding Screen** (only on the very first launch).
  - Tapping "Get Started" takes you to the **Auth Screen**.
- **Action**: Authenticate using your device's biometrics (or the fallback PIN).
- **Expected**: You are successfully routed to the **Dashboard**.

### 2. Dashboard Verification
- **Action**: Inspect the Dashboard.
- **Expected**:
  - The local database auto-seeded 15 `AnalysisSession` records.
  - The statistics cards (Safe vs Flagged transactions) accurately reflect the seeded data.
  - Device Trust and Community Alerts display **"Unavailable"** (this is intentional, verifying our anti-fabrication rule).

### 3. QR Scanner Flow
- **Action**: Tap the **Scan QR** FAB (Floating Action Button) on the Dashboard.
- **Expected**: 
  - The camera opens smoothly (requires physical device; emulators will show a mocked camera feed).
  - The Torch/Flashlight toggle reflects your hardware capabilities.
- **Action**: Point the camera at a valid UPI QR code, OR tap the **"Enter UPI ID manually"** button and enter `test@bank`.
- **Expected**: The app parses the UPI payload, freezes the camera feed, displays a "Processing Intelligence..." lock screen, and routes to the **Analysis Page**.

### 4. Premium AI Analysis Experience
- **Action**: Watch the Analysis Page render.
- **Expected**:
  - The UI uses a "Progressive Reveal" (staggered animations) to load the intelligence layers one by one.
  - The Animated Risk Gauge fills up smoothly based on the engine's output.
  - The Risk Factor Chips and Explainability Cards translate the raw feature vector into human-readable text.
- **Action**: Tap the **"X"** (Close) button in the top left.
- **Expected**: You are safely routed back to the Dashboard.

### 5. Transaction History Replay
- **Action**: Navigate to the **History** tab via the bottom navigation bar.
- **Expected**: A timeline of the 15 seeded transactions is displayed.
- **Action**: Use the search bar or the filter chips ("Flagged", "Safe") to filter the list.
- **Expected**: The list filters instantly.
- **Action**: Tap on any transaction card in the list.
- **Expected**: The app routes you back to the Analysis Page to **replay** the exact AI analysis for that historical session.

### 6. Community Intelligence
- **Action**: Navigate to the **Community** tab.
- **Expected**:
  - Educational Fraud Awareness cards are displayed beautifully.
  - The local (mocked) feed of recent scam alerts is visible.
- **Action**: Tap **"Report Suspicious QR"**.
- **Expected**: A reporting modal/flow is triggered (mock implementation).

---

### Quality Gate Check
If all of the above steps execute without errors, red screens, or console exceptions, SentinelPay AI has successfully passed the End-to-End user flow validation.
