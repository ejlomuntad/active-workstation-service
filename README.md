# Active Workstation Service (AWS)

![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS-lightgrey)
![License](https://img.shields.io/badge/license-MIT-green)

A lightweight, cross-platform utility designed to maintain system activity and prevent unintended sleep, screen locking, or session timeouts.

---

## 🚀 Overview
**Active Workstation Service** provides a non-intrusive way to keep your workstation "Active." This is ideal for long-running processes, data transfers, or maintaining presence during extended tasks. 

Unlike "mouse jiggler" hardware, this utility uses native software commands to signal user presence to the operating system.

---

## 💻 Operating Systems

### 🪟 Windows (PowerShell)
**File:** `ActiveService-Windows.ps1`

The Windows module utilizes a PowerShell loop to interface with the `WScript.Shell` COM object. Every 60 seconds, it sends a virtual **F15** keypress signal. 
* **How it works:** Because F15 is a non-mapped key on standard keyboards, it effectively resets the Windows idle timer and prevents 'Away' status in communication apps (like Teams or Slack) without performing any visible action or interfering with your typing.

#### **To Run:**
1. Open PowerShell or Git Bash.
2. Navigate to the repository folder.
3. Execute:
   ```powershell
   powershell.exe -ExecutionPolicy Bypass -File ".\ActiveService-Windows.ps1"

### 🍎 macOS (Shell Script)
**File:** `ActiveService-macOS.sh`

The macOS module leverages the native `caffeinate` utility, a built-in Apple power management framework.
* **How it works:** By executing with the `-id` flags, the script creates a 'system assertion' that prevents the CPU from idling and the display from dimming. This is the most stable and "Apple-approved" method to maintain activity.

#### **To Run:**
1. Open Terminal.
2. Navigate to the repository folder.
3. Give the script permission to run:
   ```Bash
   chmod +x ActiveService-macOS.sh
4. Execute:
   ```Bash
   ./ActiveService-macOS.sh

---
## ⚙️ Technical Comparison

| Feature | Windows Method | macOS Method |
| :--- | :--- | :--- |
| **Primary Tool** | PowerShell (WScript.Shell) | `caffeinate` (Native CLI) |
| **Signal Type** | Virtual Keypress (F15) | Power Management Assertion |
| **Default Interval** | Every 60 Seconds | Continuous (Process-based) |
| **Stealth Level** | High (Virtual Signal) | High (Native System Process) |
| **Impact** | Prevents Idle/Lock | Prevents Idle/Display Sleep |

---
## 🛡️ Disclaimer
For Productivity Use Only. This tool is intended to prevent system sleep during long tasks. Users should ensure usage complies with their organization's internal IT and security policies.

---
## ⚖️ License
This project is licensed under the MIT License - see the LICENSE file for details.