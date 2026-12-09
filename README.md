# Android Hidden Profile Cleanup

## Discovering and Removing Unwanted Android User Profiles Using Local ADB, AShell & Shizuku

An Android device can contain multiple user profiles beyond the primary owner profile. Some may be created by Guest mode, manufacturer features, or application-cloning environments.

This investigation began with an unexpected discovery: an additional Android user profile, identified as **XSpace (User 999)**, had reportedly existed on the device for approximately **394 days** without being noticed.

The investigation identified three user profiles, including the primary owner, a Guest profile, and XSpace. The XSpace environment reportedly contained 19 cloned applications.

Using Android Debug Bridge (ADB)-level shell commands directly on the phone, the additional profiles were investigated and removed. The device was subsequently checked for remaining packages associated with the removed XSpace user.

The entire process was performed locally on the Android phone using **AShell and Shizuku**, without connecting the phone to a computer.

This repository documents the discovery, investigation, removal process, verification commands, on-device execution environment, and supporting battery and background-activity observations.

---

## 🧰 Tools & Environment Used

The entire investigation and optimisation process was performed locally on the Android phone.

No computer, USB cable, or external PC-hosted ADB session was used.

### 1. Primary Command Interface

**AShell (`in.hridayan.ashell`)**

- Served as the on-device terminal interface.
- Connected to Shizuku for privileged command execution.
- Used to enter and execute Android shell commands directly on the phone.
- Used for commands including `pm list users`, `pm remove-user`, `dumpsys battery`, and `dumpsys power`.

### 2. Privileged Execution Bridge

**Shizuku (`moe.shizuku.privileged.api`)**

- Provided AShell with ADB-level shell privileges without requiring full device root.
- Used Android Wireless Debugging to start its privileged service.
- Enabled supported applications to execute commands with the permissions available to the ADB shell user.
- Made local device administration possible without connecting the phone to a computer.

**Important:** Shizuku provides ADB-level privileges, not unrestricted root access. Commands remain subject to Android's permission and security restrictions.

### 3. Protected Terminal Application

**Termux (`com.termux`)**

- Identified as an essential power-user application.
- Protected from the background restrictions applied during optimisation.
- Preserved as an environment for terminal sessions, Linux utilities, and scripts.

### 4. Protected Automation Application

**MacroDroid (`com.arlosoft.macrodroid`)**

- Identified as an essential automation application.
- Protected from background restrictions.
- Preserved to avoid disrupting configured macros, triggers, and automated tasks.

### 5. Other Protected Applications

**AShell** (`in.hridayan.ashell`) and **Shizuku** (`moe.shizuku.privileged.api`) were also included in the protected application list to preserve the command-execution environment.

### 6. Android System Tools

The following built-in Android utilities were used:

- Package Manager (`pm`) — Android user and application package management.
- Activity Manager (`am`) — Application standby-bucket management.
- System Diagnostics (`dumpsys`) — Battery, power, and wake-lock inspection.

### Execution Architecture

The workflow was:

```text
Android Wireless Debugging
          |
          v
Shizuku Privileged Service
          |
          v
AShell Terminal Interface
          |
          v
Android Shell Commands
          |
          v
Package, User, Battery
and Power Management
```

All operations were performed locally on the Android device.

**Tool-role distinction:**

- AShell was the command interface.
- Shizuku provided the privileged execution bridge.
- Termux and MacroDroid were protected applications.
- `pm`, `am`, and `dumpsys` were Android system utilities.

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

## 3. On-Device ADB Investigation Prerequisites

This investigation used local ADB-level command execution through AShell and Shizuku. A computer and USB connection were not required.

### Requirements

- An Android device running a compatible Android version.
- Developer Options enabled.
- Wireless Debugging support.
- Shizuku installed and configured.
- AShell installed and configured to use Shizuku.

### Step 1: Enable Developer Options

1. Open Android Settings.
2. Navigate to About Phone.
3. Locate Build Number.
4. Tap Build Number seven times to enable Developer Options.
5. Return to Settings and open Developer Options.

### Step 2: Enable Wireless Debugging

1. Open Developer Options.
2. Locate Wireless Debugging.
3. Enable Wireless Debugging.

### Step 3: Pair and start Shizuku

1. Open Shizuku.
2. Select the option to start pairing.
3. Open Wireless Debugging settings.
4. Select Pair device with pairing code.
5. Enter the displayed pairing code in the Shizuku notification.
6. Complete the pairing process.
7. Return to Shizuku and start its service using the Wireless Debugging startup option.
8. Confirm that Shizuku reports that its service is running.

### Step 4: Connect AShell to Shizuku

1. Open AShell.
2. Select the Shizuku execution method or local ADB shell option that uses Shizuku.
3. Grant the requested Shizuku permission.
4. Confirm that the terminal is ready to execute commands.

### Step 5: Verify command execution

Execute:

```bash
pm list users
```

If the command returns the registered Android user profiles, the local command-execution environment is working.

**Important technical notes:**

- Shizuku's Wireless Debugging startup method works on Android 11 and above.
- Initial pairing and service startup are separate operations.
- Shizuku may need to be started again after a device reboot.
- AShell's own Wireless Debugging pairing mode and its Shizuku local-shell mode are different execution options. This investigation used AShell with Shizuku.
- Menu labels and setup steps can vary with application versions and Android manufacturers.

---

## 4. Step-by-Step Android Profile Discovery

### Step 1: List all Android user profiles

Open the AShell terminal and execute:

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

All commands below were intended to be executed in the AShell terminal using the Shizuku-backed local shell.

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

The investigation demonstrated how ADB-level shell commands can be used directly on an Android phone to identify additional Android user profiles, investigate unwanted application-cloning environments, remove unnecessary profiles, and verify whether application packages remain associated with a removed user.

The most important finding was the discovery of the previously unnoticed XSpace profile and its reported collection of 19 cloned applications.

The cleanup removed the Guest and XSpace profiles while retaining the primary owner profile.

The entire process was performed locally on the phone using AShell and Shizuku, without requiring a computer or USB connection.

---

## 15. References, Tools & Credits

This investigation used Android's built-in system utilities and tools from the Android developer community.

The following references provide access to the official projects, documentation, and developer resources.

### Shizuku

Shizuku allows supported applications to access system APIs using privileges provided through ADB or root.

- [Official GitHub Repository](https://github.com/RikkaApps/Shizuku)
- [Official Website and User Guide](https://shizuku.rikka.app/)
- [Shizuku Setup Guide](https://shizuku.rikka.app/guide/setup/)

### AShell

AShell was used as the on-device command interface.

- [AShell You Official Website](https://ashellyou.github.io/)
- [AShell You GitHub Repository](https://github.com/DP-Hridayan/aShellYou)
- [Wireless Debugging Setup Guide](https://github.com/DP-Hridayan/aShellYou/wiki/Wireless-Debugging-Setup)
- [Shizuku Setup Guide for AShell](https://github.com/DP-Hridayan/aShellYou/wiki/Shizuku-Setup)

### Termux

Termux is a terminal emulator and Linux environment for Android.

- [Official GitHub Repository](https://github.com/termux/termux-app)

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
9. Disable Wireless Debugging when it is no longer needed.
10. Remember that Shizuku's ADB-level privileges are not equivalent to unrestricted root access.

Use these commands at your own discretion and responsibility.

---

## Repository Summary

**Repository name:** `android-hidden-profile-cleanup`

**Project title:** Android Hidden Profile Cleanup

**Description:** An on-device ADB investigation documenting the discovery and removal of unwanted Android user profiles, including an XSpace environment containing 19 cloned applications, using AShell and Shizuku without a computer, with supporting device diagnostics and background application optimisation.