function Get-PasswordExpiry {
    [CmdletBinding()]
    param(
        [int]$WarnDays = 14
    )

    # Commented out for mock testing
    # Import-Module ActiveDirectory -ErrorAction Stop

    $today = Get-Date

    Get-ADUser -Filter * -Properties "msDS-UserPasswordExpiryTimeComputed","PasswordNeverExpires","PasswordLastSet" |
        Where-Object { $_.Enabled -eq $true -and $_.PasswordNeverExpires -eq $false } |
        Select-Object Name, SamAccountName,
            @{Name='PasswordExpiry';
              Expression = {
                  if ($_. "msDS-UserPasswordExpiryTimeComputed") {
                      [datetime]::FromFileTime($_."msDS-UserPasswordExpiryTimeComputed")
                  } else { $null }
              }},
            @{Name='DaysToExpire';
              Expression = {
                  if ($_. "msDS-UserPasswordExpiryTimeComputed") {
                      ([datetime]::FromFileTime($_."msDS-UserPasswordExpiryTimeComputed") - $today).Days
                  } else { $null }
              }},
            PasswordNeverExpires,
            PasswordLastSet |
        Where-Object { $_.DaysToExpire -ne $null -and $_.DaysToExpire -le $WarnDays }
}

Export-ModuleMember -Function Get-PasswordExpiry
