# ---------------------------
# MOCK ACTIVE DIRECTORY CMDS
# ---------------------------

function Search-ADAccount {
    param(
        [switch]$AccountInactive,
        [timespan]$TimeSpan,
        [switch]$UsersOnly,
        [switch]$ComputersOnly,
        [switch]$LockedOut
    )

    if ($LockedOut) {
        return @(
            [pscustomobject]@{
                Name = "LockedUser1"
                SamAccountName = "locked1"
                Enabled = $true
                LastLogonDate = (Get-Date).AddDays(-1)
            }
        )
    }

    if ($UsersOnly) {
        return @(
            [pscustomobject]@{
                Name = "TestUser1"
                SamAccountName = "testuser1"
                Enabled = $true
                LastLogonDate = (Get-Date).AddDays(-120)
            }
        )
    }

    if ($ComputersOnly) {
        return @(
            [pscustomobject]@{
                Name = "TestComputer1"
                SamAccountName = "TESTPC01$"
                Enabled = $false
                LastLogonDate = (Get-Date).AddDays(-200)
            }
        )
    }

    return @()
}

function Get-ADUser {
    param([string]$Filter, [string[]]$Properties)

    @(
        [pscustomobject]@{
            Name = "Alice"
            SamAccountName = "alice"
            Enabled = $true
            PasswordNeverExpires = $false
            PasswordLastSet = (Get-Date).AddDays(-20)
            'msDS-UserPasswordExpiryTimeComputed' = ([datetime]::Now.AddDays(5)).ToFileTime()
        },
        [pscustomobject]@{
            Name = "Bob"
            SamAccountName = "bob"
            Enabled = $true
            PasswordNeverExpires = $false
            PasswordLastSet = (Get-Date).AddDays(-40)
            'msDS-UserPasswordExpiryTimeComputed' = ([datetime]::Now.AddDays(2)).ToFileTime()
        }
    )
}

function Get-ADGroupMember {
    param([string]$Identity, [switch]$Recursive)

    @(
        [pscustomobject]@{
            Name = "AdminUser"
            SamAccountName = "adminuser"
            ObjectClass = "User"
        }
    )
}

function Get-ADGroup {
    param([string]$Filter)

    @(
        [pscustomobject]@{
            Name = "EmptyGroup"
            SamAccountName = "EmptyGroup"
            GroupScope = "Global"
            GroupCategory = "Security"
        },
        [pscustomobject]@{
            Name = "Domain Admins"
            SamAccountName = "Domain Admins"
            GroupScope = "Global"
            GroupCategory = "Security"
        }
    )
}


Import-Module "$PSScriptRoot\Modules\Get-StaleAccounts.psm1" -Force
Import-Module "$PSScriptRoot\Modules\Get-PasswordExpiry.psm1" -Force
Import-Module "$PSScriptRoot\Modules\Get-PrivilegedUsers.psm1" -Force
Import-Module "$PSScriptRoot\Modules\Get-LockedOutUsers.psm1" -Force
Import-Module "$PSScriptRoot\Modules\Get-GroupAudit.psm1" -Force
Import-Module "$PSScriptRoot\Modules\Export-Report.psm1" -Force

$stale      = Get-StaleAccounts -InactiveDays 90
$pwdExpiry  = Get-PasswordExpiry -WarnDays 14
$priv       = Get-PrivilegedUsers
$locked     = Get-LockedOutUsers
$groupAudit = Get-GroupAudit

Export-ADHealthReport `
    -StaleAccounts $stale `
    -PasswordExpiry $pwdExpiry `
    -PrivilegedUsers $priv `
    -LockedOutUsers $locked `
    -GroupAudit $groupAudit `
    -OutputPath ".\Reports\AD-Audit-Report.html"
