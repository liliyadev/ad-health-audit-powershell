function Get-GroupAudit {
    [CmdletBinding()]
    param(
        [string[]]$SensitiveGroups = @(
            'Domain Admins',
            'Enterprise Admins',
            'Schema Admins',
            'Administrators'
        )
    )

    #Import-Module ActiveDirectory -ErrorAction Stop

    $allGroups = Get-ADGroup -Filter * -ErrorAction SilentlyContinue |
        Select-Object Name, SamAccountName, GroupScope, GroupCategory

    $orphanedGroups = foreach ($group in $allGroups) {
        $members = Get-ADGroupMember -Identity $group.SamAccountName -ErrorAction SilentlyContinue
        if (-not $members) {
            [PSCustomObject]@{
                Name        = $group.Name
                SamAccountName = $group.SamAccountName
                GroupScope  = $group.GroupScope
                GroupCategory = $group.GroupCategory
                MemberCount = 0
                Type        = 'OrphanedGroup'
            }
        }
    }

    $sensitiveMembership = foreach ($group in $SensitiveGroups) {
        try {
            Get-ADGroupMember -Identity $group -Recursive -ErrorAction Stop |
                Select-Object Name, SamAccountName, ObjectClass,
                    @{Name='Group';Expression={$group}},
                    @{Name='Type';Expression={'SensitiveGroupMember'}}
        } catch {
            Write-Verbose "Sensitive group '$group' not found."
        }
    }

    $orphanedGroups + $sensitiveMembership
}

Export-ModuleMember -Function Get-GroupAudit
