AD Health Audit – PowerShell 7 Modular Project

A modular PowerShell 7 automation project that simulates Active Directory health checks using mock cmdlets.

Designed for learning, portfolio demonstration, and interview preparation — no RSAT or domain access required.



Overview

This project generates a full HTML Active Directory Health Report using a clean, module‑based architecture.

Each audit component is implemented as an independent PowerShell module, making the project easy to extend or adapt for real AD environments.



The script uses a mock Active Directory layer, allowing the entire solution to run on any machine without domain connectivity.



Key Features

Modular PowerShell 7 architecture  

Each audit function lives in its own .psm1 module for clarity and maintainability.



Mock Active Directory environment  

Custom mock cmdlets (Search-ADAccount, Get-ADUser, etc.) simulate AD behavior.



HTML reporting  

Generates a consolidated AD Health Report with all audit results.



Separation of concerns



Audit logic in modules



Mock AD layer in the main script



Reporting handled by a dedicated exporter module



Easy to extend  

Swap mock cmdlets with real AD cmdlets to run in production environments.



Audit Modules Included

Get‑StaleAccounts  

Identifies inactive users and computers based on last logon.



Get‑PasswordExpiry  

Lists users with upcoming password expiry.



Get‑PrivilegedUsers  

Enumerates members of sensitive AD groups.



Get‑LockedOutUsers  

Shows currently locked-out accounts.



Get‑GroupAudit  

Audits all AD groups and highlights empty or sensitive groups.



Export‑Report  

Generates the final HTML report.



Project Structure

Code

AD-Health-Audit/

│

├── ADHealthAudit.ps1

├── Reports/

│   └── AD-Audit-Report.html

└── Modules/

&#x20;   ├── Get-StaleAccounts.psm1

&#x20;   ├── Get-PasswordExpiry.psm1

&#x20;   ├── Get-PrivilegedUsers.psm1

&#x20;   ├── Get-LockedOutUsers.psm1

&#x20;   ├── Get-GroupAudit.psm1

&#x20;   └── Export-Report.psm1

How to Run

From the project root:



powershell

. .\\ADHealthAudit.ps1

Dot‑sourcing loads the mock AD functions and modules into the current session.



The script generates:



Code

.\\Reports\\AD-Audit-Report.html

Use Cases

PowerShell portfolio project



Interview demonstration for automation/IT roles



Learning modular scripting patterns



Practicing AD automation without domain access



Template for real AD health checks (swap mock cmdlets for real ones)



Future Enhancements

Add CSV/JSON export options



Add real AD cmdlet support with detection



Add scheduled task automation



Add HTML styling themes

