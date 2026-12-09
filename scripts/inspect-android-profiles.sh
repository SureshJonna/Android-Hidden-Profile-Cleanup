#!/system/bin/sh
#
# Android Hidden Profile Cleanup
# Read-only diagnostic commands for use in an Android shell session.
#
# Execution environment documented by this project:
# Android Wireless Debugging -> Shizuku -> AShell
#
# SAFETY:
# - This script only performs inspection commands.
# - It does not remove Android users or change app restrictions.
# - Review each command before running it on your device.
# - Run through an AShell session connected to Shizuku.
#

echo "=== Registered Android users ==="
pm list users

echo
echo "=== Detailed Android user information ==="
cmd user list -v

echo
echo "=== Packages listed for XSpace user ID 999 ==="
pm list packages --user 999

echo
echo "=== Battery information ==="
dumpsys battery

echo
echo "=== Wake-lock and power information ==="
dumpsys power | grep -iE "mWakeLock|mHolding|WakeLock"

# If grep is unavailable in the shell environment, run:
# dumpsys power

# DESTRUCTIVE OPERATIONS ARE INTENTIONALLY NOT INCLUDED.
# Do not run pm remove-user unless you have verified the user ID,
# backed up required data, and intentionally chosen to remove that profile.
