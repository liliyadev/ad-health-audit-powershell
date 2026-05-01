function Get-PrivilegedUsers {
    [CmdletBinding()]
    param(
        [string[]]$Groups = @(
            'Domain Admins',
            'Enterprise Admins',
            'Schema Admins',
            'Administrators',
            'Account Operators'
        )
    )

    #Import-Module ActiveDirectory -ErrorAction Stop

    $results = foreach ($group in $Groups) {
        try {
            Get-ADGroupMember -Identity $group -Recursive -ErrorAction Stop |
                Select-Object Name, SamAccountName, ObjectClass,
                    @{Name='Group';Expression={$group}}
        } catch {
            Write-Verbose "Group '$group' not found or not accessible."
        }
    }

    $results
}

Export-ModuleMember -Function Get-PrivilegedUsers
