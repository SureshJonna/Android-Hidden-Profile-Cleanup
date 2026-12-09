# Android Hidden Profile Cleanup

## Discovering and Removing Unwanted Android User Profiles Using ADB

An Android device can contain multiple user profiles beyond the primary owner profile. Some may be created by guest mode, manufacturer features, or application-cloning environments.

This investigation began with an unexpected discovery: an additional Android user profile, identified as **XSpace (User 999)**, had reportedly existed on the device for approximately **394 days** without being noticed.

The investigation identified three user profiles, including the primary owner, a Guest profile, and XSpace. The XSpace environment reportedly contained 19 cloned applications.

Using Android Debug Bridge (ADB), the additional profiles were investigated and removed. The device was subsequently checked for remaining packages associated with the removed XSpace user.

This repository documents the discovery, investigation, removal process, verification commands, and supporting battery and background-activity observations.

---

## 🧰 Tools & Environment Used

### Primary Interface
- Android Debug Bridge (`adb shell`).

### Execution Environments / Terminal Applications
- Termux.
- AShell.

### Privileged Bridge
- Shizuku (`moe.shizuku.privileged.api`).

### Automation
- MacroDroid (`com.arlosoft.macrodroid`).

### Core Android System Tools
- Package Manager (`pm`).
- Activity Manager (`am`).
- System Diagnostics (`dumpsys`).

### Operating Environment
- Android device.
- Windows computer.
- Android SDK Platform Tools.

**Technical clarification:** This section identifies the tools and environment associated with the investigation. It does not imply that every command was executed through every listed application. ADB, Shizuku, Termux, and AShell have different roles and are not interchangeable.

---

## 1. The Unexpected Discovery

The investigation revealed that the Android device had more than one user profile.

The initial discovery was significant because the XSpace profile had reportedly remained on the device for approximately 394 days.

The investigation identified:

- A primary Android owner profile.
- An additional Guest profile.
- An XSpace profile associated with application cloning.

The XSpace profile reportedly contained 19 cloned applications operating within its separate user environment.

The investigation focused on identifying these profiles, understanding their presence, and removing the unwanted profiles without affecting the primary owner profile.

---

## 2. What Was Found

### Android user profiles

| User ID | Profile | Description | Action |
|---|---|---|---|
| 0 | Primary User | Main device owner profile (`Suresh Subbu`) | Retained |
| 10 | Guest | Additional Guest profile | Removed |
| 999 | XSpace | Application-cloning environment | Removed |

**Important:** Android user IDs can vary between devices. The IDs above represent the findings from this particular investigation.

### XSpace findings

| Observation | Recorded finding |
|---|---|
| User ID | 999 |
| Environment | XSpace |
| Reported existence | Approximately 394 days |
| Cloned applications | 19 |
| Removal method | ADB `pm remove-user` |
| Post-removal package verification | No packages listed for User 999 |

The 394-day duration and the count of 19 cloned applications are recorded investigation findings. They are not values independently established by the basic `pm list users` command.

---

## 3. ADB Investigation Prerequisites

The investigation used Android Debug Bridge (ADB) to communicate with the device and execute Android shell commands.

### Requirements

- An Android device.
- A Windows computer.
- A USB data cable.
- Android SDK Platform Tools.
- USB debugging enabled on the Android device.

### Enable USB debugging

1. Open Android Settings.
2. Navigate to About Phone.
3. Locate the Build Number.
4. Tap Build Number seven times to enable Developer Options.
5. Return to Settings.
6. Open Developer Options.
7. Enable USB Debugging.
8. Connect the phone to the computer.
9. Authorise the computer when the USB debugging prompt appears.

### Verify the ADB connection

Open Command Prompt or PowerShell on Windows and execute:

```bash
adb devices
```

The connected device should appear in the output.

Enter the Android shell:

```bash
adb shell
```

The subsequent Android commands can be executed inside this shell.

---

## 4. Step-by-Step Android Profile Discovery

### Step 1: List all Android user profiles

Execute:

```bash
pm list users
```

This command lists the Android user profiles currently registered on the device.

Example of the relevant information:

```text
Users:
    UserInfo{0:Owner:...} running
    UserInfo{10:Guest:...}
    UserInfo{999:XSpace:...}
```

The actual output and profile names may differ depending on the Android version and device manufacturer.

### Step 2: Obtain additional user information

Execute:

```bash
cmd user list -v
```

This provides additional information about registered Android users.

Compare the results with the output of:

```bash
pm list users
```

### Step 3: Identify the primary profile

The primary owner profile is generally User 0.

Do not attempt to remove User 0 as part of this cleanup process.

Confirm the user IDs before proceeding.

### Step 4: Identify unwanted profiles

In this investigation, the additional profiles identified were:

- User 10 — Guest.
- User 999 — XSpace.

The investigation proceeded with the removal of these two profiles.

---

## 5. Investigating the XSpace Profile

XSpace was the most significant discovery during the investigation.

The profile had reportedly existed for approximately 394 days and contained 19 cloned applications.

Application-cloning environments can maintain a separate application space associated with an Android user profile. Applications installed within such an environment may have separate application data from their counterparts in the primary profile.

### Recorded XSpace findings

- Android user ID: 999.
- Profile name: XSpace.
- Reported existence: Approximately 394 days.
- Cloned applications: 19.

### Why XSpace was removed

The purpose of the cleanup was to eliminate the unwanted secondary application environment rather than individually uninstalling its cloned applications.

Instead of attempting to remove all 19 cloned applications separately, the investigation removed the associated Android user profile.

### XSpace removal outcome

Removing XSpace (User 999) removed the cloned application packages associated with that Android user.

The post-removal verification command was:

```bash
pm list packages --user 999
```

The command returned no application packages.

This indicates that no application packages remained associated with User 999.

**Verification limitation:** An empty package listing confirms that no packages were listed for the removed user. It does not independently establish that every residual file or data directory was physically erased from all device storage locations.

---

## 6. Removing Unwanted Android Profiles

**Warning:** Removing an Android user profile is a destructive operation. Applications and data associated with that profile may become inaccessible or be deleted.

Verify the user IDs carefully before executing these commands.

### Step 1: Remove the Guest profile

Execute:

```bash
pm remove-user 10
```

This requests the removal of Android User 10.

### Step 2: Remove the XSpace profile

Execute:

```bash
pm remove-user 999
```

This requests the removal of Android User 999.

### Important precautions

- Never remove User 0 as part of this procedure.
- Confirm the user IDs using `pm list users`.
- Do not assume that User 10 or User 999 represents the same profile on another device.
- Removing a user can remove its associated applications and data.
- Back up important information before removing a profile.
- Do not interrupt the removal process unnecessarily.

---

## 7. Verifying Profile Removal

After executing the removal commands, verify the current Android user list.

### Step 1: List registered users again

```bash
pm list users
```

The removed profiles should no longer appear in the output.

### Step 2: Check detailed user information

```bash
cmd user list -v
```

Review the output to confirm that the unwanted profiles are no longer registered.

### Step 3: Check packages associated with XSpace

```bash
pm list packages --user 999
```

The investigation recorded an empty result after removal.

This confirms that no application packages were listed for User 999.

### Verification summary

| Verification | Command | Recorded result |
|---|---|---|
| Android user list | `pm list users` | Unwanted profiles removed |
| Detailed user list | `cmd user list -v` | Unwanted profiles no longer listed |
| XSpace application packages | `pm list packages --user 999` | Empty result |

---

## 8. Storage and Memory Observations

The device's storage and RAM statistics were recorded during the investigation.

### Storage statistics

| Metric | Recorded value |
|---|---:|
| Total storage | 224.07 GB |
| Used storage | 150.93 GB |
| Available storage | 73.14 GB |
| Storage utilisation | 67.4% |

### RAM statistics

| Metric | Recorded value |
|---|---:|
| Total RAM | 10.93 GB |
| Available RAM | Approximately 4.1 GB |

These are recorded device observations.

**Important:** The 73.14 GB figure represents available storage, not the amount of storage recovered by removing Guest or XSpace. The investigation did not establish an exact storage-recovery figure attributable to profile removal.

---

## 9. Battery and Wake-Lock Investigation

The profile cleanup was accompanied by an investigation into background activity and battery-related observations.

Android applications and system services can acquire wake locks to keep the device or parts of its hardware active.

Wake locks are not automatically evidence of malicious activity. They can be required for legitimate background operations.

### Recorded wake-lock observations

| Application or service | Observed wake-lock identifier |
|---|---|
| Google Play Services | `CMWakeLock` |
| WhatsApp | `WakeLockHolder` |
| Telegram | `WakeLockHolder` |
| Instagram | `GrootPlayer` |

These identifiers were observed during the investigation.

Their presence alone does not establish that an application was responsible for excessive battery consumption.

### Inspect battery information

Execute:

```bash
dumpsys battery
```

This displays battery-related information reported by Android.

### Inspect power and wake-lock information

Execute:

```bash
dumpsys power | grep -iE "mWakeLock|mHolding|WakeLock"
```

This filters the power-service output for relevant wake-lock information.

**Note:** The `grep` command is available in many Android shell environments. If it is unavailable, inspect the unfiltered output:

```bash
dumpsys power
```

### Recorded battery temperature

| Metric | Recorded value |
|---|---:|
| Battery temperature | Approximately 30.5°C |

The temperature is a recorded observation, not a continuous temperature measurement.

### Important finding

The investigation did not establish that XSpace alone caused battery drain.

The presence of additional user profiles and cloned applications justified investigating background activity, but a direct causal relationship between XSpace and battery consumption was not demonstrated.

---

## 10. Background Application Optimisation

The investigation also included selective restrictions on background application activity.

Two Android commands were used to restrict background execution and place applications into the Restricted standby bucket.

### Restrict background execution

```bash
cmd appops set <package_name> RUN_ANY_IN_BACKGROUND ignore
```

Replace `<package_name>` with the actual Android package name.

### Set the Restricted standby bucket

```bash
am set-standby-bucket <package_name> RESTRICTED
```

These commands apply restrictions to the specified application.

### Important considerations

- Background restrictions can affect notifications.
- Some applications may delay synchronisation.
- Messaging applications may not behave as expected.
- Financial applications may require background activity for certain functions.
- Essential system applications should not be restricted without understanding their purpose.

The investigation used selective restrictions rather than applying them indiscriminately to every installed application.

---

## 11. Applications Protected from Background Restrictions

The following applications were identified as applications that should remain unrestricted because of their operational importance.

### Communication

WhatsApp.

### Financial and banking applications

PhonePe, Paytm, Google Pay, FundsIndia, SBI, Angel One, LIC, CRED, Groww.

### Shopping

Amazon, Meesho.

### Technical and automation tools

Termux, AShell, Shizuku, MacroDroid.

### Rewards application

Google Opinion Rewards (`com.google.android.apps.paidtasks`).

These applications were treated as protected applications during the background-restriction process.

The list is specific to this investigation and is not a universal Android optimisation recommendation.

---

## 12. Whitelisting Google Opinion Rewards

Google Opinion Rewards was specifically protected from background restrictions.

The following commands were used.

### Step 1: Allow background execution

```bash
cmd appops set com.google.android.apps.paidtasks RUN_ANY_IN_BACKGROUND allow
```

### Step 2: Set the Active standby bucket

```bash
am set-standby-bucket com.google.android.apps.paidtasks ACTIVE
```

### Step 3: Add the application to the Device Idle whitelist

```bash
dumpsys deviceidle whitelist +com.google.android.apps.paidtasks
```

These commands configure the application's background-execution permissions and battery-optimisation treatment.

The Device Idle whitelist is separate from the AppOps setting and standby bucket.

---

## 13. Complete ADB Commands Reference

The following commands consolidate the main operations documented in this investigation.

### Device connection

```bash
adb devices
adb shell
```

### Android profile discovery

```bash
pm list users
cmd user list -v
```

### Remove unwanted profiles

```bash
pm remove-user 10
pm remove-user 999
```

### Verify profile removal

```bash
pm list users
cmd user list -v
```

### Verify XSpace package removal

```bash
pm list packages --user 999
```

### Battery information

```bash
dumpsys battery
```

### Wake-lock inspection

```bash
dumpsys power | grep -iE "mWakeLock|mHolding|WakeLock"
```

### Restrict background execution

```bash
cmd appops set <package_name> RUN_ANY_IN_BACKGROUND ignore
```

### Restrict standby bucket

```bash
am set-standby-bucket <package_name> RESTRICTED
```

### Restore Google Opinion Rewards background execution

```bash
cmd appops set com.google.android.apps.paidtasks RUN_ANY_IN_BACKGROUND allow
```

### Restore Google Opinion Rewards standby bucket

```bash
am set-standby-bucket com.google.android.apps.paidtasks ACTIVE
```

### Whitelist Google Opinion Rewards from Device Idle restrictions

```bash
dumpsys deviceidle whitelist +com.google.android.apps.paidtasks
```

---

## 14. Final Outcome

The investigation identified and removed two unwanted Android user profiles.

### Profile cleanup

| Profile | User ID | Final status |
|---|---:|---|
| Primary Owner | 0 | Retained |
| Guest | 10 | Removed |
| XSpace | 999 | Removed |

### XSpace cleanup

The XSpace profile was the most significant discovery.

It had reportedly existed for approximately 394 days and contained 19 cloned applications.

Removing User 999 removed the associated application packages from that user environment.

The subsequent command:

```bash
pm list packages --user 999
```

returned no packages.

No application packages remained listed for the removed XSpace user.

### Supporting device observations

The investigation also documented:

- Total storage of 224.07 GB.
- Used storage of 150.93 GB.
- Available storage of 73.14 GB.
- Total RAM of 10.93 GB.
- Approximately 4.1 GB of available RAM.
- Battery temperature of approximately 30.5°C.
- Wake-lock observations involving Google Play Services, WhatsApp, Telegram, and Instagram.
- Selective background application restrictions.
- Explicit protection of essential applications.

### Overall conclusion

The investigation demonstrated how ADB can be used to identify additional Android user profiles, investigate unwanted application-cloning environments, remove unnecessary profiles, and verify whether application packages remain associated with a removed user.

The most important finding was the discovery of the previously unnoticed XSpace profile and its reported collection of 19 cloned applications.

The cleanup removed the Guest and XSpace profiles while retaining the primary owner profile.

---

## 15. References, Tools & Credits

This investigation used Android's built-in system utilities and tools from the Android developer community.

The following references provide access to the official projects, documentation, and developer resources.

### Shizuku

Shizuku allows supported applications to access system APIs using privileges provided through ADB or root.

- [Official GitHub Repository](https://github.com/RikkaApps/Shizuku)
- [Official Website and User Guide](https://shizuku.rikka.app/)
- [Shizuku Releases](https://github.com/RikkaApps/Shizuku/releases)

### Termux

Termux is a terminal emulator and Linux environment for Android.

- [Official GitHub Repository](https://github.com/termux/termux-app)

### AShell

AShell You provides access to ADB shell commands and other device-management functions on Android.

- [Official Developer Website](https://ashellyou.com/)
- [GitHub Releases and Downloads](https://ashellyou.github.io/)

### MacroDroid

MacroDroid is an Android automation application.

- [Official Website](https://www.macrodroid.com/)

### Android Debug Bridge (ADB)

ADB is Google's command-line tool for communicating with Android devices.

- [Android SDK Platform Tools](https://developer.android.com/tools/releases/platform-tools)
- [ADB Documentation](https://developer.android.com/tools/adb)

### Credits

Thanks to the developers and open-source communities behind these tools for making Android device investigation and management more accessible.

---

## 16. Safety and Technical Disclaimer

This repository documents a device-specific investigation. It is not a universal Android cleanup procedure.

Android behaviour can differ according to:

- Device manufacturer.
- Android version.
- Manufacturer-specific software.
- User-profile implementation.
- Application permissions.
- Battery-management configuration.

The following precautions are essential:

1. Always inspect the Android user list before removing a profile.
2. Confirm the correct user ID before executing `pm remove-user`.
3. Never remove the primary owner profile unintentionally.
4. Back up important information before deleting a user profile.
5. Understand the impact of background restrictions before applying them.
6. Verify the outcome instead of assuming that a command succeeded.
7. Do not interpret an empty package listing as proof that every filesystem remnant has been erased.
8. Do not assume that removing an additional profile will necessarily improve battery life.

Use these commands at your own discretion and responsibility.

---

## Repository Summary

**Repository name:** `android-hidden-profile-cleanup`

**Project title:** Android Hidden Profile Cleanup

**Description:** An ADB-based investigation documenting the discovery and removal of unwanted Android user profiles, including an XSpace environment containing 19 cloned applications, with supporting device diagnostics and background application optimisation.