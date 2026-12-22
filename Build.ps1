$employees = Import-Csv "$PSScriptRoot/employees.csv"

# Identify duplicate employee IDs

$duplicateIDs = @(
    $employees |
    Group-Object EmployeeID |
    Where-Object { $_.Count -gt 1 } |
    Select-Object -ExpandProperty Name
)

$root = "$PSScriptRoot/Practice"

$logFolder = "$root/AuditLogs"

if (-not (Test-Path -LiteralPath $logFolder -PathType Container)) {

    New-Item -Path $logFolder -ItemType Directory -Force -ErrorAction Stop | Out-Null

}
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss-fff"

$auditFile = "$logFolder/HR_Report_$timestamp.csv"

$subfolders = @(
    "Onboarding"
    "Training"
    "Payroll"
    "Personnel"
    "Performance Reviews"
)

New-Item -Path $root -ItemType Directory -Force | Out-Null

$report = foreach ($employee in $employees) {

    $folderName = "$($employee.EmployeeID)_$($employee.FirstName)_$($employee.LastName)"

    $folderPath = "$root/$folderName"

    $foldersCreated = 0
    $errorMessage = ""

    # Employee data validation

$validationErrors = @()

if ($employee.EmployeeID -notmatch '^[0-9]{4}$') {
    $validationErrors += "Invalid Employee ID"
}

if ([string]::IsNullOrWhiteSpace($employee.FirstName)) {
    $validationErrors += "Missing First Name"
}

if ([string]::IsNullOrWhiteSpace($employee.LastName)) {
    $validationErrors += "Missing Last Name"
}

if ([string]::IsNullOrWhiteSpace($employee.Department)) {
    $validationErrors += "Missing Department"
}

if ($employee.Status -notin @("Active", "Inactive")) {
    $validationErrors += "Invalid Employment Status"
}

if ($employee.EmployeeID -in $duplicateIDs) {
    $validationErrors += "Duplicate Employee ID"
}

  if ($validationErrors.Count -gt 0) {

    $result = "Validation Failed"

    $errorMessage = $validationErrors -join " | "

    Write-Host "Validation Failed: $folderName" -ForegroundColor Magenta

    Write-Host $errorMessage -ForegroundColor Red

} elseif ($employee.Status -eq "Active") {

        try {

            if (Test-Path -LiteralPath $folderPath -PathType Container) {

                $result = "Already Exists"

                Write-Host "$result - $folderName" -ForegroundColor Yellow

            } else {

                New-Item -Path $folderPath -ItemType Directory -ErrorAction Stop | Out-Null

                $result = "Created"

                Write-Host "$result - $folderName" -ForegroundColor Green
            }

            foreach ($subfolder in $subfolders) {

                $subfolderPath = "$folderPath/$subfolder"

                if (-not (Test-Path -LiteralPath $subfolderPath -PathType Container)) {

                    New-Item -Path $subfolderPath -ItemType Directory -ErrorAction Stop | Out-Null

                    $foldersCreated++

                    Write-Host "Created $subfolder" -ForegroundColor Cyan
                }
            }

        } catch {

            $result = "Error"
            $errorMessage = $_.Exception.Message

            Write-Host "Error processing $folderName" -ForegroundColor Red
        }

    } else {

        $result = "Skipped"

        Write-Host "Skipped $folderName" -ForegroundColor Red
    }

    [PSCustomObject]@{
        EmployeeID        = $employee.EmployeeID
        FirstName         = $employee.FirstName
        LastName          = $employee.LastName
        Department        = $employee.Department
        Status            = $employee.Status
        Result            = $result
        SubfoldersCreated = $foldersCreated
        ErrorMessage      = $errorMessage
        ProcessedDate     = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    }
}

# Save historical audit report

$report | Export-Csv -Path $auditFile -NoTypeInformation -NoClobber -ErrorAction Stop

# Update the latest report

$report | Export-Csv -Path "$root/HR_Report.csv" -NoTypeInformation -ErrorAction Stop

# Confirm successful export

Write-Host "Historical audit report saved" -ForegroundColor Green

Write-Host $auditFile -ForegroundColor Cyan

Write-Host "HR Report Generated Successfully" -ForegroundColor Green

$report | Format-Table EmployeeID, FirstName, Department, Result, SubfoldersCreated
$total = @($report).Count

$created = @($report | Where-Object {
    $_.Result -eq "Created"
}).Count

$existing = @($report | Where-Object {
    $_.Result -eq "Already Exists"
}).Count

$skipped = @($report | Where-Object {
    $_.Result -eq "Skipped"
}).Count

$errors = @($report | Where-Object {
    $_.Result -eq "Error"
}).Count

Write-Host "==============================" -ForegroundColor Cyan
Write-Host "HR AUTOMATION SUMMARY" -ForegroundColor Cyan
Write-Host "==============================" -ForegroundColor Cyan

Write-Host "Employees processed: $total"
Write-Host "New employee folders: $created" -ForegroundColor Green
Write-Host "Existing folders: $existing" -ForegroundColor Yellow
Write-Host "Employees skipped: $skipped" -ForegroundColor Red
Write-Host "Processing errors: $errors" -ForegroundColor Red

$failedValidation = @(
    $report | Where-Object {
        $_.Result -eq "Validation Failed"
    }
).Count

Write-Host "Validation failures: $failedValidation" -ForegroundColor Magenta