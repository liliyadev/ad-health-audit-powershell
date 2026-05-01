function Get-LockedOutUsers {
    [CmdletBinding()]
    param()

    #Import-Module ActiveDirectory -ErrorAction Stop

    Search-ADAccount -LockedOut -UsersOnly -ErrorAction SilentlyContinue |
        Select-Object Name, SamAccountName, LockedOut, LastLogonDate
}

Export-ModuleMember -Function Get-LockedOutUsers
