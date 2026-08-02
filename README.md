Markdown# ☁️ Increase Microsoft 365 OneDrive Storage Quota to 5 TB via PowerShell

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

🚀 Execution Guide Option 1: Using the Interactive Script (Recommended)Download or clone this repository.Open PowerShell as Administrator.Run the script:PowerShell.\Expand-OneDriveStorage.ps1
Enter your Tenant Name and Target User Email when prompted. The script will handle site URL formatting, module installation, site provisioning, and quota expansion automatically.Option 2: Manual Step-by-Step ExecutionStep 1: Install Module & ConnectPowerShellInstall-Module -Name Microsoft.Online.SharePoint.PowerShell -Force
Connect-SPOService -Url "https://<YOUR_TENANT>-admin.sharepoint.com"
Step 2: Pre-provision Personal Site (Optional)If the user's OneDrive site has not been initialized yet:PowerShellRequest-SPOPersonalSite -UserEmails "user@yourdomain.com" -NoWait
Step 3: Set Storage Quota to 5 TBSet the storage quota to 5 TB (5242880 MB) and warning threshold to 4.75 TB (4980736 MB):PowerShell# URL Format: https://<TENANT>[-my.sharepoint.com/personal/](https://-my.sharepoint.com/personal/)<USER_EMAIL_WITH_UNDERSCORES>
$OneDriveSiteUrl = "[https://yourdomain-my.sharepoint.com/personal/john_doe_yourdomain_com](https://yourdomain-my.sharepoint.com/personal/john_doe_yourdomain_com)"

Set-SPOSite -Identity $OneDriveSiteUrl -StorageQuota 5242880 -StorageQuotaWarningLevel 4980736
Step 4: Verify Updated QuotaPowerShellGet-SPOSite -Identity $OneDriveSiteUrl | Select-Object Url, StorageQuota, StorageQuotaWarningLevel
📊 Storage Reference TableStorage LimitQuota Value (in MB)Warning Level (in MB)1 TB (Default)10485769961475 TB (Expanded)52428804980736
