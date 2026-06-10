# BUDO

**Version 1.0**  
**Developer:** mkgirl  

**BUDO** is a Windows analog of `sudo` written in pure Batch. It allows you to run any command with elevated (Administrator) privileges directly from a non-elevated Command Prompt without triggering a UAC prompt.

---

## How It Works

BUDO leverages the Windows Task Scheduler (`schtasks`) to execute commands with the highest privileges (`/RL HIGHEST`). Since the Task Scheduler service already possesses sufficient authority, the command runs silently in the background without interrupting your workflow — no UAC popup, no prompt.

---

## Installation

### 1. Install

Run **`install.cmd`** as **Administrator**:

```
Right-click → Run as administrator
```

This will:
- Add the BUDO directory to the system `PATH` environment variable
- Register BUDO in the Windows startup (`HKCU\Software\Microsoft\Windows\CurrentVersion\Run`)

After installation, **restart your Command Prompt** (or log off and back on) for the PATH changes to take effect.

### 2. Uninstall

Run **`uninstall.cmd`** as **Administrator** to:
- Remove BUDO from the system `PATH`
- Remove BUDO from startup
- Clean up any leftover scheduled tasks

---

## Usage

Once installed, open any Command Prompt and use:

```
BUDO <command>
```

### Examples

```cmd
BUDO ipconfig /all
BUDO net start wuauserv
BUDO powershell -Command "Get-Service"
BUDO winget install firefox
BUDO reg add "HKLM\..." /v Example /d 1 /f
```

> **Note:** BUDO works with any executable or command that the built-in `cmd /c` can interpret.

---

## File Structure

```
BUDO\
├── BUDO.cmd        # Main program — executes commands as Administrator
├── install.cmd     # Installs BUDO to startup and system PATH
├── uninstall.cmd   # Removes BUDO from startup and system PATH
└── Readme.md       # This documentation
```

---

## Requirements

- Windows 7 / 8 / 10 / 11
- Administrator access (required for installation only)

---

## License

Free to use, modify, and distribute.
