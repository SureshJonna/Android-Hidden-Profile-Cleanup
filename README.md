
# Android Hidden Profile Cleanup

A technical case study documenting the discovery and removal of hidden Android user profiles, cleanup of redundant clone environments, battery diagnostics, wake-lock analysis, and background application optimization using ADB shell commands.

---

## 📋 Table of Contents

1. [Overview](#overview)
2. [User Profiles Discovery & Cleanup](#user-profiles-discovery--cleanup)
3. [Storage & Memory Insights](#storage--memory-insights)
4. [Battery Diagnostics & Wake Lock Analysis](#battery-diagnostics--wake-lock-analysis)
5. [Background App Optimization](#background-app-optimization-adb-shell)
6. [ADB Commands Reference](#adb-commands-reference)
7. [Conclusion](#conclusion)
8. [Important Notes](#important-notes)

---

## 🔍 1. User Profiles Discovery & Cleanup

### The Discovery

Inspection of the Android multi-user environment revealed three distinct user spaces:

| User ID | Profile | Description |
|---|---|---|
| `User 0` | Primary Admin | Main user profile (`Suresh Subbu`) |
| `User 10` | Guest | Temporary scratchpad profile |
| `User 999` | XSpace | Clone profile active for approximately 394 days |

The XSpace profile contained **19 cloned applications** and associated background services.

### Cleanup Actions

- Removed the unused Guest profile (`User 10`).
- Completely removed the XSpace profile (`User 999`).
- Eliminated the associated isolated application data and container environment.

**Objective:** Reduce unnecessary background activity, resource consumption, and potential standby battery drain.

---

## 💾 2. Storage & Memory Insights

The following figures were recorded during the device inspection.

| Metric | Recorded Value |
|---|---:|
| Total Internal Storage | 224.07 GB |
| Used Storage | 150.93 GB |
| Storage Utilization | 67.4% |
| Available Storage | **73.14 GB** |
| Total RAM | 10.93 GB |
| Available RAM | Approximately 4.1 GB |

### Storage Cleanup

Removing the XSpace clone environment eliminated its isolated application data and caches.

The cleanup improved available storage and reduced unnecessary duplication of application environments.

---

## 🔋 3. Battery Diagnostics & Wake Lock Analysis

Android system diagnostics were examined using `dumpsys power` and related commands.

The investigation identified several applications and services associated with background wake-lock activity.

### Observed Background Activity

| Application / Service | Observed Activity |
|---|---|
| Google Play Services (`gms`) | Background synchronization and `CMWakeLock` |
| WhatsApp | Push notification wake-lock activity |
| Telegram | Push notification wake-lock activity |
| Instagram | Video playback wake locks (`GrootPlayer`) |

### Diagnostic Objective

Identify applications acquiring wake locks during periods of inactivity and determine which background activities could be restricted without affecting essential functionality.

---

## 🚀 4. Background App Optimization (ADB Shell)

Background execution restrictions were applied selectively to non-essential applications.

A protected application list was maintained to preserve important messaging, payment, financial, shopping, and automation functionality.

### ✅ Protected Applications

These applications were exempted from the intended background restrictions.

**Messaging**

- WhatsApp (`com.whatsapp`)

**Payments & Finance**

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

**Tools & Automation**

- Termux
- AShell
- Shizuku
- MacroDroid
- Google Opinion Rewards (`com.google.android.apps.paidtasks`)

### ⚡ Optimized Applications

Background execution was restricted for selected non-essential applications, including:

- Social media applications
- AI tools
- Video players
- Utilities

The applications were assigned the Android `RESTRICTED` standby bucket where applicable.

**Optimization strategy:** Restrict unnecessary background execution while preserving essential notifications, payment workflows, and automation services.

---

## 🛠️ 5. ADB Commands Reference

The following commands were used during the investigation and optimization process.

### 5.1 Check Android User Profiles

List all available Android user profiles:

```bash
pm list users
```

Display detailed user information:

```bash
cmd user list -v
```

### 5.2 Remove Unused User Profiles

Remove the Guest profile:

```bash
pm remove-user 10
```

Remove the XSpace clone profile:

```bash
pm remove-user 999
```

**Warning:** Removing an Android user profile permanently deletes its associated user data. Verify the user ID before executing these commands.

### 5.3 Analyze Battery Status and Wake Locks

Check battery information:

```bash
dumpsys battery
```

Inspect active and historical wake-lock information:

```bash
dumpsys power | grep -iE \
"mWakeLock|mHolding|WakeLock"
```

### 5.4 Restrict Background Application Activity

Replace `<package_name>` with the actual Android application package name.

Disable unrestricted background execution:

```bash
cmd appops set <package_name> \
RUN_ANY_IN_BACKGROUND ignore
```

Assign the application to the restricted standby bucket:

```bash
am set-standby-bucket \
<package_name> RESTRICTED
```

### 5.5 Whitelist Important Applications

Example: Google Opinion Rewards.

Allow background execution:

```bash
cmd appops set \
com.google.android.apps.paidtasks \
RUN_ANY_IN_BACKGROUND allow
```

Assign the application to the ACTIVE standby bucket:

```bash
am set-standby-bucket \
com.google.android.apps.paidtasks ACTIVE
```

Add the application to the Device Idle whitelist:

```bash
dumpsys deviceidle whitelist \
+com.google.android.apps.paidtasks
```

---

## 💡 6. Conclusion

The investigation and cleanup focused on three areas:

1. **Profile Cleanup:** Removed unused Guest and XSpace user profiles.
2. **Battery Diagnostics:** Investigated background wake locks and application activity.
3. **Background Optimization:** Applied selective execution restrictions while maintaining a protected application list.

The recorded outcome included:

- Removal of redundant clone environments.
- Approximately 73.14 GB of available internal storage.
- Approximately 4.1 GB of available RAM.
- Recorded battery temperature of approximately **30.5°C**.
- Preservation of essential payment, financial, messaging, and automation workflows.

The exercise demonstrates how Android's built-in multi-user management, power diagnostics, AppOps, and standby bucket controls can be used to investigate and manage background resource consumption.

---

## ⚠️ 7. Important Notes

- ADB commands may behave differently depending on the Android version and device manufacturer.
- Application package names must be verified before applying restrictions.
- Excessive background restrictions can delay notifications and interrupt synchronization.
- Always maintain a protected list for applications that require reliable background operation.
- Removing a user profile is destructive. Verify the target profile before executing removal commands.

---

**Documentation:** Android ADB Shell | Multi-User Management | Battery Diagnostics | Background Process Optimization
