Describe "HR Automation Project" {

    It "Should contain the employee database" {

        Test-Path "$PSScriptRoot/employees.csv" |
            Should -BeTrue
    }

    It "Should contain the automation script" {

        Test-Path "$PSScriptRoot/Build.ps1" |
            Should -BeTrue
    }
}
Describe "HR Employee Automation" {

    BeforeAll {

        # Copy automation into temporary environment

        Copy-Item "$PSScriptRoot/Build.ps1" `
            -Destination "$TestDrive/Build.ps1"

        # Create fictional testing data

        $testEmployees = @"
EmployeeID,FirstName,LastName,Department,Status
2001,James,Wilson,Engineering,Active
2002,Maria,Garcia,HR,Inactive
2003,,Smith,Finance,Active
2004,Daniel,Lopez,Operations,Active
2004,Carlos,Brown,Finance,Active
ABC1,David,Johnson,Engineering,Active
"@

        # Save temporary employee database

        $testEmployees | Set-Content "$TestDrive/employees.csv"

        # Execute automation

        & "$TestDrive/Build.ps1" *> $null

        # Import the generated report

        $report = Import-Csv "$TestDrive/Practice/HR_Report.csv"

        $root = "$TestDrive/Practice"
    }

    It "Creates folders for active employees" {

        Test-Path "$root/2001_James_Wilson" -PathType Container |
            Should -BeTrue
    }

    It "Skips inactive employees" {

        Test-Path "$root/2002_Maria_Garcia" |
            Should -BeFalse

        ($report | Where-Object EmployeeID -eq "2002").Result |
            Should -Be "Skipped"
    }

    It "Rejects missing first names" {

        $employee = $report | Where-Object EmployeeID -eq "2003"

        $employee.Result | Should -Be "Validation Failed"

        $employee.ErrorMessage | Should -Match "Missing First Name"
    }

    It "Rejects duplicate employee IDs" {

        $duplicates = @(
            $report | Where-Object EmployeeID -eq "2004"
        )

        $duplicates.Count | Should -Be 2

        foreach ($record in $duplicates) {

            $record.Result | Should -Be "Validation Failed"

            $record.ErrorMessage |
                Should -Match "Duplicate Employee ID"
        }
    }

    It "Rejects invalid employee IDs" {

        $employee = $report | Where-Object EmployeeID -eq "ABC1"

        $employee.Result | Should -Be "Validation Failed"

        $employee.ErrorMessage | Should -Match "Invalid Employee ID"
    }

    It "Creates standard employee subfolders" {

        $folders = @(
            "Onboarding"
            "Training"
            "Payroll"
            "Personnel"
            "Performance Reviews"
        )

        foreach ($folder in $folders) {

            Test-Path "$root/2001_James_Wilson/$folder" -PathType Container |
                Should -BeTrue
        }
    }

    It "Generates a processing report" {

        Test-Path "$root/HR_Report.csv" |
            Should -BeTrue

        @($report).Count | Should -Be 6
    }

    It "Generates historical audit logs" {

        $logs = Get-ChildItem "$root/AuditLogs" -Filter "*.csv"

        @($logs).Count | Should -BeGreaterThan 0
    }

    It "Recognizes existing folders on repeated execution" {

        & "$TestDrive/Build.ps1" *> $null

        $secondReport = Import-Csv "$root/HR_Report.csv"

        $employee = $secondReport |
            Where-Object EmployeeID -eq "2001"

        $employee.Result | Should -Be "Already Exists"

        $employee.SubfoldersCreated | Should -Be "0"

        $logs = Get-ChildItem "$root/AuditLogs" -Filter "*.csv"

        @($logs).Count | Should -Be 2
    }
}