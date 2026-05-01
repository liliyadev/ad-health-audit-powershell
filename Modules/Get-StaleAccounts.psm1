function Get-StaleAccounts {
    [CmdletBinding()]
    param(
        [int]$InactiveDays = 90
    )

    #Import-Module ActiveDirectory -ErrorAction Stop

    $timeSpan = New-TimeSpan -Days $InactiveDays

    $users = Search-ADAccount -AccountInactive -TimeSpan $timeSpan -UsersOnly -ErrorAction SilentlyContinue |
        Select-Object Name, SamAccountName, Enabled, LastLogonDate,
            @{Name='Type';Expression={'User'}}

    $computers = Search-ADAccount -AccountInactive -TimeSpan $timeSpan -ComputersOnly -ErrorAction SilentlyContinue |
        Select-Object Name, SamAccountName, Enabled, LastLogonDate,
            @{Name='Type';Expression={'Computer'}}

    @($users) + @($computers)
}

Export-ModuleMember -Function Get-StaleAccounts
