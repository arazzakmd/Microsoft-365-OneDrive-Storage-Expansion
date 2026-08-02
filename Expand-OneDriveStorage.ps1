<#
.SYNOPSIS
    Connects to SharePoint Online Service and increases a user's OneDrive storage quota to 5 TB.

.DESCRIPTION
    This script automates the process of connecting to SharePoint Online PowerShell Admin Center,
    optionally pre-provisioning a personal site, and expanding the targeted user's OneDrive 
    storage limit to 5 TB (5,242,880 MB).

.NOTES
    Prerequisites:
    - SharePoint Online Management Shell (`Microsoft.Online.SharePoint.PowerShell`)
    - Global Administrator or SharePoint Administrator Role
#>

# Step 1: Ensure SharePoint Online Module is Installed
if (-not (Get-Module -ListAvailable -Name Microsoft.Online.SharePoint.PowerShell)) {
    Write-Host "Installing SharePoint Online PowerShell Module..." -ForegroundColor Yellow
    Install-Module -Name Microsoft.Online.SharePoint.PowerShell -Force -Scope CurrentUser
}

# Step 2: Input Tenant & User Information
$TenantName = Read-Host -Prompt "Enter your tenant name (e.g., if domain is contoso.com, enter 'contoso')"
$UserEmail  = Read-Host -Prompt "Enter the targeted user email (e.g., user@contoso.com)"

# Construct URLs automatically based on input
$AdminUrl     = "https://$TenantName-admin.sharepoint.com"
$FormattedEmail = $UserEmail.Replace('@', '_').Replace('.', '_')
$OneDriveSiteUrl = "https://$TenantName-my.sharepoint.com/personal/$FormattedEmail"

# Step 3: Connect to SharePoint Online
Write-Host "Connecting to SharePoint Online Admin Center..." -ForegroundColor Cyan
Connect-SPOService -Url $AdminUrl

# Step 4: Pre-provision OneDrive Personal Site (Optional Check)
$Provision = Read-Host -Prompt "Do you want to pre-provision the user's OneDrive site first? (Y/N)"
if ($Provision -eq 'Y' -or $Provision -eq 'y') {
    Write-Host "Sending OneDrive site provision request for $UserEmail..." -ForegroundColor Yellow
    Request-SPOPersonalSite -UserEmails $UserEmail -NoWait
}

# Step 5: Update OneDrive Storage Quota to 5 TB (5,242,880 MB)
Write-Host "Updating OneDrive storage quota to 5 TB for site: $OneDriveSiteUrl" -ForegroundColor Cyan
Set-SPOSite -Identity $OneDriveSiteUrl -StorageQuota 5242880 -StorageQuotaWarningLevel 4980736

# Step 6: Verify and Display Result
Write-Host "`n--- Verification & Current Status ---" -ForegroundColor Green
Get-SPOSite -Identity $OneDriveSiteUrl | Select-Object Url, StorageQuota, StorageQuotaWarningLevel | Format-List

Write-Host "OneDrive Storage expansion completed successfully!" -ForegroundColor Green
