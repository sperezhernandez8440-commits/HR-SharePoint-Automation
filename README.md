# HR Employee Document Automation

## Project Overview

This project demonstrates how PowerShell can automate
employee document management and reduce repetitive
administrative tasks within Human Resources.

The project simulates an HR information system workflow
using fictional employee data.

## Business Problem

Manually creating employee folders, maintaining consistent
document structures, and tracking processing activity can
become time-consuming as an organization grows.

## Technical Solution

The application imports employee records from a CSV file,
evaluates employment status, creates standardized directory
structures, and generates timestamped processing reports.

## Features

- Automated employee directory creation
- Active and inactive employee filtering
- Existing directory detection
- Standardized employee subfolders
- Exception handling
- Historical audit logging
- CSV report generation
- Processing statistics

## Technologies

- PowerShell
- Git
- GitHub
- CSV
- Visual Studio Code

## System Architecture

```mermaid
flowchart TD
    A[Employee CSV] --> B[PowerShell Script]
    B --> C{Active Employee?}
    C -->|Yes| D[Check Existing Directory]
    C -->|No| E[Record Skipped Employee]
    D --> F[Create Missing Folders]
    F --> G[Generate Processing Report]
    E --> G
    G --> H[Historical Audit Logs]
    G --> I[Management Summary]
```

## Getting Started

### Prerequisites

- PowerShell 7
- Git

### Clone the repository

```bash
git clone https://github.com/sperezhernandez8440-commits/HR-SharePoint-Automation.git
```

### Navigate to the project

```bash
cd HR-SharePoint-Automation
```

### Run the application

```powershell
pwsh -File ./Build.ps1
```

## Sample Execution Results

| Metric | Result |
|---|---:|
| Employees processed | 13 |
| Existing employee folders | 10 |
| Inactive employees skipped | 3 |
| Processing errors | 0 |

Results represent a repeated execution using sample data.

## Engineering Concepts

- Conditional logic
- Nested loops
- Arrays
- Exception handling
- Idempotency
- Data processing
- Historical logging
- Version control

## Future Development

- Employee data validation
- Automated testing with Pester
- GitHub Actions CI/CD
- SharePoint Online integration
- PnP PowerShell
- Microsoft Entra ID authentication
- Role-based access controls

## Data Privacy

All employee records used in this project are fictional.
Generated employee directories and audit reports are
excluded from version control.

The current implementation operates locally.

## Author

Sergio Hernandez