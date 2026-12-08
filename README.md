# Android Performance Optimization & Multi-Profile Cleanup Guide

A comprehensive case study and technical log detailing how I diagnosed battery drain, investigated hidden user profiles, removed redundant clone spaces, and optimized background process management using ADB shell commands.

---

## 📋 Table of Contents
1. [Overview](#-overview)
2. [User Profiles Discovery & Cleanup](#-user-profiles-discovery--cleanup)
3. [Storage & Memory Insights](#-storage--memory-insights)
4. [Battery Diagnostics & Wake Lock Analysis](#-battery-diagnostics--wake-lock-analysis)
5. [Background App Optimization (ADB Shell)](#-background-app-optimization-adb-shell)
6. [Key Commands Used Reference](#-key-commands-used-reference)

---

## 🔍 1. User Profiles Discovery & Cleanup

### The Discovery
Upon inspecting the device's multi-user setup, we found 3 distinct user spaces active on the system:
* **`User 0` (Primary Admin):** Main user profile (`Suresh Subbu`).
* **`User 10` (Guest):** Temporary scratchpad profile.
* **`User 999` (XSpace):** Clone profile active for ~394 days, hosting 19 cloned apps and background services.

### The Action
* Removed the Guest profile.
* Completely purged **XSpace (`User 999`)** and all its container data to halt background cross-profile CPU contention and battery drain.

---

## 💾 2. Storage & Memory Insights

* **Total Internal Storage:** 224.07 GB
* **Used Space:** 150.93 GB (67.4%)
* **Available Space:** **73.14 GB free**
* **RAM Status:** ~4.1 GB available out of 10.93 GB Total RAM (Zero low-memory thrashing).
* **Storage Recovered:** Wiping the XSpace clone container freed up isolated app caches and user data, improving overall file system efficiency.

---

## 🔋 3. Battery Diagnostics & Wake Lock Analysis

By querying system power managers and wake locks (`dumpsys power`), we discovered background resource hogs:
* **Google Play Services (`gms`):** Frequent background syncs (`CMWakeLock`).
* **Messaging Apps:** WhatsApp & Telegram push notification wake locks (`WakeLockHolder`).
* **Social Media:** Instagram frequently acquiring video playback wake locks (`GrootPlayer`) during idle feed/reel scrolling.

---

## 🚀 4. Background App Optimization (ADB Shell)

To drastically improve standby battery life without breaking essential functionality, we throttled heavy background tasks for non-essential apps while maintaining a strict **Safe/Protected List**.

### ✅ Protected Apps (Exempted from Restriction)
* **Messaging:** WhatsApp (`com.whatsapp`)
* **Payments & Finance:** PhonePe, Paytm, Google Pay, FundsIndia, SBI, Angel One, LIC, Cred, Groww
* **Shopping:** Amazon, Meesho
* **Tools & Automation:** Termux, AShell, Shizuku, MacroDroid, Google Opinion Rewards (`com.google.android.apps.paidtasks`)

### ⚡ Optimized Apps (Restricted Background Activity)
Social media, AI tools, video players, and utilities had their background execution disabled and were pushed into the strict `RESTRICTED` standby bucket.

---

## 🛠️ 5. Key Commands Used Reference

Here are the exact ADB / shell commands utilized throughout this optimization process:

### Check User Profiles