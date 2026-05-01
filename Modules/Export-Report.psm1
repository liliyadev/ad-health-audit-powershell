function Export-ADHealthReport {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [array]$StaleAccounts,

        [Parameter(Mandatory)]
        [array]$PasswordExpiry,

        [Parameter(Mandatory)]
        [array]$PrivilegedUsers,

        [Parameter(Mandatory)]
        [array]$LockedOutUsers,

        [Parameter(Mandatory)]
        [array]$GroupAudit,

        [string]$OutputPath = ".\Reports\AD-Audit-Report.html"
    )

    if (-not (Test-Path (Split-Path $OutputPath))) {
        New-Item -ItemType Directory -Path (Split-Path $OutputPath) -Force | Out-Null
    }

    $htmlHead = @"
<style>
body { font-family: Segoe UI, Arial, sans-serif; font-size: 12px; }
h1, h2 { color: #2F5597; }
table { border-collapse: collapse; width: 100%; margin-bottom: 20px; }
th, td { border: 1px solid #ddd; padding: 6px; }
th { background-color: #f2f2f2; text-align: left; }
.section { margin-bottom: 30px; }
</style>
"@

    $sections = @()

    $sections += "<div class='section'><h2>Stale Accounts</h2>" +
        ($StaleAccounts | ConvertTo-Html -Fragment) + "</div>"

    $sections += "<div class='section'><h2>Password Expiry (Within Threshold)</h2>" +
        ($PasswordExpiry | ConvertTo-Html -Fragment) + "</div>"

    $sections += "<div class='section'><h2>Privileged Users</h2>" +
        ($PrivilegedUsers | ConvertTo-Html -Fragment) + "</div>"

    $sections += "<div class='section'><h2>Locked-Out Users</h2>" +
        ($LockedOutUsers | ConvertTo-Html -Fragment) + "</div>"

    $sections += "<div class='section'><h2>Group Audit (Orphaned & Sensitive)</h2>" +
        ($GroupAudit | ConvertTo-Html -Fragment) + "</div>"

    $fullHtml = ConvertTo-Html -Title "Active Directory Health & Security Audit" `
        -Head $htmlHead `
        -Body ($sections -join "`n")

    $fullHtml | Out-File -FilePath $OutputPath -Encoding UTF8

    Write-Verbose "Report exported to $OutputPath"
    Get-Item $OutputPath
}

Export-ModuleMember -Function Export-ADHealthReport
