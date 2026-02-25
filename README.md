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

### 🍎 macOS (Shell Script) (soon)
**File:** `----`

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
## 🛠️ Easy Setup (No Coding Required)

If you are not a developer and just want to keep your computer awake, follow these simple steps:

### 🪟 For Windows Users
1. **Download:** Click on the `ActiveService-Windows.ps1` file above.
2. **Save to Desktop:** Click the **Download Raw File** button (top right icon that looks like a downward arrow) and save it to your Desktop.
3. **Run:** * Right-click the file on your Desktop.
   * Select **Run with PowerShell**.
   * *If a blue window stays open, it is working!*
4. **Stop:** Simply close the PowerShell window to allow your computer to sleep again.

---

### 🍎 For macOS Users (soon)
1. **Download:** Click on the `----` file above.
2. **Save to Desktop:** Click the **Download Raw File** button and save it to your Desktop.
3. **Set Permissions:** * Open **Terminal** (Press `Cmd + Space` and type "Terminal").
   * Type `chmod +x ` (make sure there is a space after the 'x').
   * Drag the file from your Desktop into the Terminal window and press **Enter**.
4. **Run:** * Drag the file into the Terminal window again and press **Enter**.
5. **Stop:** Press `Ctrl + C` or close the Terminal window.

---

> **💡 Note for everyone:** These scripts work by mimicking activity. As long as the terminal window is open, your computer will stay awake and your status (in apps like Teams or Slack) will remain "Active."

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