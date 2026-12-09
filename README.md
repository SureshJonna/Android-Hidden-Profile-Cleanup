
# Android Hidden Profile Cleanup

## Discovering and Removing Unwanted Android User Profiles Using ADB

A personal Android investigation that uncovered additional user profiles I wasn't aware of, including an XSpace clone environment that had reportedly remained on my phone for approximately **394 days** and contained **19 cloned applications**.

This project documents the complete investigation: discovering the additional profiles, identifying their user IDs, examining the clone environment, removing unwanted profiles using Android Debug Bridge (ADB), and verifying the cleanup.

The investigation also included storage analysis, battery diagnostics, wake-lock inspection, and selective background application optimization.

---

## 📋 Table of Contents

1. [The Unexpected Discovery](#-1-the-unexpected-discovery)
2. [What Was Found](#-2-what-was-found)
3. [ADB Investigation Prerequisites](#-3-adb-investigation-prerequisites)
4. [Step-by-Step Profile Discovery](#-4-step-by-step-profile-discovery)
5. [Investigating the XSpace Profile](#-5-investigating-the-xspace-profile)
6. [Removing the Unwanted Profiles](#-6-removing-the-unwanted-profiles)
7. [Verifying Profile Removal](#-7-verifying-profile-removal)
8. [Storage and Memory Findings](#-8-storage-and-memory-findings)
9. [Battery and Wake-Lock Investigation](#-9-battery-and-wake-lock-investigation)
10. [Background Application Optimization](#-10-background-application-optimization)
11. [Complete ADB Commands Reference](#-11-complete-adb-commands-reference)
12. [Final Outcome](#-12-final-outcome)

---

## 🔍 1. The Unexpected Discovery

The investigation began with a closer examination of the Android device's user configuration.

I initially expected to find only my primary Android user profile. However, querying the system through ADB revealed something unexpected: the device had three distinct user spaces.

The most surprising discovery was an additional XSpace profile identified as **User 999**.

According to the investigation records, this clone environment had been present for approximately **394 days**, without my awareness of its continued existence.

It contained **19 cloned applications** and associated background services.

### The questions that triggered the investigation

- Why were additional user profiles present on my device?
- What was the purpose of the XSpace environment?
- Which applications were installed inside the clone profile?
- Could these additional environments retain independent application data and background processes?
- Were they consuming unnecessary storage or other system resources?
- Could the unwanted profiles be safely removed without affecting my primary Android environment?

The objective was to investigate first, understand what was present, and then remove the unnecessary profiles.

---

## 📱 2. What Was Found

The initial investigation identified three distinct Android user spaces.

| User ID | Profile | Investigation Finding |
|---|---|---|
| `0` | Primary User | Main Android environment (`Suresh Subbu`) |
| `10` | Guest | Additional Guest profile |
| `999` | XSpace | Clone environment containing 19 cloned applications |

### Most Significant Finding

| Finding | Recorded Information |
|---|---|
| Hidden profile | XSpace |
| Android User ID | `999` |
| Reported duration | Approximately 394 days |
| Cloned applications | 19 |
| Additional profile | Guest (`User 10`) |
| Primary profile | User 0 |

**The key discovery:** My phone had an additional clone environment that I had not been aware of for approximately 394 days.

---

## 🛠️ 3. ADB Investigation Prerequisites

The investigation used Android Debug Bridge (ADB) to communicate with the Android operating system.

### Requirements

- An Android phone.
- A computer with ADB Platform Tools installed.
- USB debugging enabled on the phone.
- A USB connection between the phone and computer.
- Authorization of the computer when prompted by Android.

### Establish the connection

Connect the phone to the computer and execute:

```bash
adb devices
```

The connected device should appear with the status:

```text
device
```

If the device appears as `unauthorized`, unlock the phone and approve the USB debugging authorization prompt.

### Open the Android shell

```bash
adb shell
```

The following commands can then be executed inside the Android shell.

**Note:** If executing commands through an ADB shell directly, do not prepend `adb shell` to every command.

---

## 🔎 4. Step-by-Step Profile Discovery

This section documents the commands used to identify the additional Android user profiles.

### Step 1: List All Android User Profiles

Execute:

```bash
pm list users
```

This command lists the Android user profiles registered on the device.

The investigation revealed three user IDs:

- User 0 — Primary User
- User 10 — Guest
- User 999 — XSpace

### Step 2: Inspect Detailed User Information

Execute:

```bash
cmd user list -v
```

This provides additional information about the registered Android users.

The objective was to inspect the user configuration and identify the additional profiles.

### Step 3: Identify the Unwanted Profiles

The investigation identified:

| User ID | Identification |
|---|---|
| `0` | Primary Android environment |
| `10` | Guest environment |
| `999` | XSpace clone environment |

The XSpace profile was selected for further investigation because of its reported age and 19 cloned applications.

---

## 🕵️ 5. Investigating the XSpace Profile

The XSpace environment was the central finding of this investigation.

It was associated with Android User ID `999` and contained a separate collection of cloned applications.

### Recorded Findings

- The profile had reportedly existed for approximately 394 days.
- It contained 19 cloned applications.
- It maintained an isolated application environment.
- Its associated application data and background services were investigated.

### Why Additional Profiles Matter

Android supports multiple user environments.

Depending on the device implementation, additional profiles can maintain separate application installations, application data, and settings.

An unused environment may continue to occupy storage even when it is not part of normal everyday usage.

The purpose of this investigation was to identify the additional environments and determine whether they were still required.

---

## 🗑️ 6. Removing the Unwanted Profiles

After identifying the additional profiles, I proceeded with removing the unwanted Guest and XSpace environments.

Android's Package Manager provides the `pm remove-user` command for removing user profiles.

### Step 1: Remove the Guest Profile

The Guest profile was identified as User ID `10`.

Execute:

```bash
pm remove-user 10
```

This requests removal of the Guest user profile and its associated user data.

### Step 2: Remove the XSpace Profile

The XSpace environment was identified as User ID `999`.

Execute:

```bash
pm remove-user 999
```

This requests removal of the XSpace user profile and its associated user data.

### Important Safety Warning

Removing an Android user profile is a destructive operation.

Before executing either command:

- Verify the user ID using `pm list users`.
- Confirm that the profile is no longer required.
- Never remove User 0, which is the primary user in this investigation.
- Understand that associated application data and settings may be permanently deleted.

The commands above document the specific user IDs identified during this investigation. They should not be blindly copied to another device without checking its user configuration.

---

## ✅ 7. Verifying Profile Removal

After requesting removal of the unwanted profiles, the next step was to inspect the remaining Android users.

### Step 1: List the Remaining Users

Execute:

```bash
pm list users
```

### Step 2: Inspect Detailed User Information

Execute:

```bash
cmd user list -v
```

### Expected Verification Result

The intended outcome was:

| User ID | Expected Status |
|---|---|
| `0` | Retained |
| `10` | Removed |
| `999` | Removed |

The primary user environment should remain intact.

**Verification principle:** Do not assume that a removal command succeeded simply because it was executed. Check the resulting user list.

---

## 💾 8. Storage and Memory Findings

The device inspection also recorded the following storage and RAM information.

| Metric | Recorded Value |
|---|---:|
| Total Internal Storage | 224.07 GB |
| Used Storage | 150.93 GB |
| Storage Utilization | 67.4% |
| Available Storage | 73.14 GB |
| Total RAM | 10.93 GB |
| Available RAM | Approximately 4.1 GB |

### Storage Observations

Removing the XSpace environment eliminated its isolated application data and associated caches.

The investigation also recorded 73.14 GB of available internal storage.

**Important:** This is the recorded available storage, not a separately measured amount of storage recovered through profile deletion.

---

## 🔋 9. Battery and Wake-Lock Investigation

After investigating the additional profiles, I examined background power activity to understand which applications and services were acquiring wake locks.

### Step 1: Inspect Battery Information

Execute:

```bash
dumpsys battery
```

This displays Android battery information, including battery status and temperature.

### Step 2: Inspect Wake Locks

Execute:

```bash
dumpsys power | grep -iE \
"mWakeLock|mHolding|WakeLock"
```

This filters the power diagnostic output for wake-lock-related information.

### Observed Background Activity

| Application / Service | Recorded Observation |
|---|---|
| Google Play Services (`gms`) | Background synchronization and `CMWakeLock` |
| WhatsApp | Push notification wake-lock activity |
| Telegram | Push notification wake-lock activity |
| Instagram | Video playback wake locks (`GrootPlayer`) |

These findings helped identify background activity requiring further examination.

A wake lock is not automatically evidence of unnecessary battery consumption. The application's purpose and the duration of the activity must also be considered.

---

## ⚙️ 10. Background Application Optimization

Following the investigation, selective background execution restrictions were applied to non-essential applications.

The objective was to reduce unnecessary background activity while protecting important messaging, financial, shopping, and automation applications.

### Protected Applications

These applications were included in the protected list.

**Messaging**

- WhatsApp (`com.whatsapp`)

**Payments and Finance**

- PhonePe
- Paytm
- Google Pay
- FundsIndia
- SBI
- Angel One
- LIC
- CRED
- Groww

**Shopping**

- Amazon
- Meesho

**Tools and Automation**

- Termux
- AShell
- Shizuku
- MacroDroid
- Google Opinion Rewards (`com.google.android.apps.paidtasks`)

### Restrict Background Execution

Replace `<package_name>` with the actual package name.

```bash
cmd appops set <package_name> \
RUN_ANY_IN_BACKGROUND ignore
```

### Assign the Restricted Standby Bucket

```bash
am set-standby-bucket \
<package_name> RESTRICTED
```

### Protect Google Opinion Rewards

Allow background execution:

```bash
cmd appops set \
com.google.android.apps.paidtasks \
RUN_ANY_IN_BACKGROUND allow
```

Assign the ACTIVE standby bucket:

```bash
am set-standby-bucket \
com.google.android.apps.paidtasks ACTIVE
```

Add it to the Device Idle whitelist:

```bash
dumpsys deviceidle whitelist \
+com.google.android.apps.paidtasks
```

**Note:** Background restrictions can affect notifications and synchronization. Test important applications after applying restrictions.

---

## 📚 11. Complete ADB Commands Reference

The following is a consolidated reference of the commands documented in this investigation.

### A. Device Connection

```bash
adb devices
```

### B. Open Android Shell

```bash
adb shell
```

### C. Discover Android Users

```bash
pm list users
```

```bash
cmd user list -v
```

### D. Remove Unwanted Profiles

```bash
pm remove-user 10
```

```bash
pm remove-user 999
```

### E. Verify Profile Removal

```bash
pm list users
```

```bash
cmd user list -v
```

### F. Battery Diagnostics

```bash
dumpsys battery
```

### G. Wake-Lock Inspection

```bash
dumpsys power | grep -iE \
"mWakeLock|mHolding|WakeLock"
```

### H. Background Application Restrictions

```bash
cmd appops set <package_name> \
RUN_ANY_IN_BACKGROUND ignore
```

```bash
am set-standby-bucket \
<package_name> RESTRICTED
```

### I. Application Protection

```bash
cmd appops set \
com.google.android.apps.paidtasks \
RUN_ANY_IN_BACKGROUND allow
```

```bash
am set-standby-bucket \
com.google.android.apps.paidtasks ACTIVE
```

```bash
dumpsys deviceidle whitelist \
+com.google.android.apps.paidtasks
```

---

## 🎯 12. Final Outcome

What started as a routine Android investigation uncovered additional user environments that I had not been aware of for approximately 394 days.

### The Most Significant Discovery

**XSpace — Android User ID 999**

- Reported presence: Approximately 394 days.
- Cloned applications: 19.
- Separate application environment.
- Associated application data and background services.

### Actions Taken

1. Identified all three Android user spaces.
2. Investigated the additional Guest and XSpace profiles.
3. Identified the XSpace clone environment and its 19 cloned applications.
4. Removed the unwanted Guest profile using ADB.
5. Removed the XSpace profile using ADB.
6. Inspected the remaining user configuration.
7. Investigated battery status and wake-lock activity.
8. Applied selective background restrictions to non-essential applications.
9. Maintained a protected list for important applications.

### The Takeaway

The most important part of this exercise was not simply battery optimization.

It was discovering that my Android phone had an additional clone environment that I had not been aware of for approximately **394 days**.

Using a small set of ADB shell commands, I was able to identify the additional user profiles, investigate the XSpace environment, understand what it contained, and initiate its removal.

This project serves as a practical record of Android multi-user investigation, profile management, ADB-based cleanup, and subsequent device optimization.

---

## ⚠️ Technical and Safety Notes

- Android user IDs and profile configurations can differ between devices.
- XSpace implementations may vary by manufacturer and Android version.
- ADB commands should be executed only after inspecting the target device.
- Removing a user profile permanently deletes its associated user data.
- Background restrictions can affect notifications, synchronization, and automation.
- Battery temperature and resource observations are specific to the recorded investigation.
- The reported 394-day duration and 19 cloned applications are findings from this investigation, not values independently calculated by the profile-listing commands.

---

**Project:** Android Hidden Profile Cleanup  
**Platform:** Android  
**Primary Tool:** Android Debug Bridge (ADB)  
**Core Commands:** `pm list users`, `cmd user list -v`, `pm remove-user`  
**Focus:** Hidden Profile Discovery | XSpace Investigation | Android User Management | Profile Removal | Battery Diagnostics | Background Optimization
