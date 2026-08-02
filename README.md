# ☁️ Increase Microsoft 365 OneDrive Storage Quota to 5 TB via PowerShell

## 📌 Problem Statement
When a user reaches their default **1 TB OneDrive storage capacity**, Microsoft 365 allows Global or SharePoint Administrators to expand the user's storage limit up to **5 TB (5,242,880 MB)** for qualifying plans (such as Office 365 E3/E5, Microsoft 365 E3/E5, etc.).

This repository provides an automated PowerShell solution to pre-provision OneDrive sites, connect to SharePoint Online Admin Center, and safely expand individual user OneDrive quotas.

---

## 🛠️ Prerequisites
* **Permissions:** Global Administrator or SharePoint Administrator role.
* **PowerShell Module:** `Microsoft.Online.SharePoint.PowerShell`
* **Licensing:** Enterprise plans supporting >1 TB OneDrive capacity per user.

---

## 📂 Repository Structure
```text
.
├── README.md                          # Project Overview & Execution Guide
└── Expand-OneDriveStorage.ps1         # Interactive PowerShell Automation Script
```

---

## 🚀 Execution Guide

### Option 1: Using the Interactive Script (Recommended)
1. **Download or Clone** this repository to your local machine.
2. Open **PowerShell** as **Administrator**.
3. Navigate to the project directory and run the script:
   ```powershell
   .\Expand-OneDriveStorage.ps1
   ```
4. Enter your **Tenant Name** and **Target User Email** when prompted. 
   > 💡 *The script automatically handles module installation, site URL formatting, site provisioning, and quota expansion.*

---

### Option 2: Manual Step-by-Step Execution

#### Step 1: Install Module & Connect
Run PowerShell as Administrator and execute:
```powershell
# Install SharePoint Online Management Shell
Install-Module -Name Microsoft.Online.SharePoint.PowerShell -Force

# Connect to SharePoint Admin Center
Connect-SPOService -Url "https://<YOUR_TENANT>-admin.sharepoint.com"
```

#### Step 2: Pre-provision Personal Site (Optional)
If the user has never accessed their OneDrive before, force-provision the site:
```powershell
Request-SPOPersonalSite -UserEmails "user@yourdomain.com" -NoWait
```

#### Step 3: Set Storage Quota to 5 TB
Set the storage quota to **5 TB** (`5242880 MB`) with a warning threshold of **4.75 TB** (`4980736 MB`):
```powershell
# URL Format: https://<TENANT>-my.sharepoint.com/personal/<USER_EMAIL_WITH_UNDERSCORES>
$OneDriveSiteUrl = "https://yourdomain-my.sharepoint.com/personal/john_doe_yourdomain_com"

Set-SPOSite -Identity $OneDriveSiteUrl -StorageQuota 5242880 -StorageQuotaWarningLevel 4980736
```

#### Step 4: Verify Updated Quota
Confirm the updated limits for the site:
```powershell
Get-SPOSite -Identity $OneDriveSiteUrl | Select-Object Url, StorageQuota, StorageQuotaWarningLevel
```

---

## 📊 Storage Reference Table

| Storage Limit | Quota Value (in MB) | Warning Level (in MB) |
| :--- | :--- | :--- |
| **1 TB (Default)** | `1048576` | `996147` |
| **5 TB (Expanded)** | `5242880` | `4980736` |

---

## 🔐 Security Notice
All domain names and email addresses used in this documentation and script examples are placeholders (`yourdomain.com`, `john_doe`). Always ensure company credentials, tenant IDs, and live production endpoints are excluded before committing scripts publicly.
