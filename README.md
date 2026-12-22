# HR Employee Document Automation

[![HR Automation CI](https://github.com/sperezhernandez8440-commits/HR-SharePoint-Automation/actions/workflows/tests.yml/badge.svg)](https://github.com/sperezhernandez8440-commits/HR-SharePoint-Automation/actions/workflows/tests.yml)

![PowerShell](https://img.shields.io/badge/PowerShell-7-blue)
![Testing](https://img.shields.io/badge/Testing-Pester-purple)
![Platform](https://img.shields.io/badge/Platform-GitHub%20Actions-black)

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

## Automated Testing and Quality Assurance

- 11 automated tests using Pester
- Continuous Integration using GitHub Actions
- Employee data validation
- Duplicate employee ID detection
- Automated regression testing
- Isolated testing environments
- Exception handling and error reporting
- Historical audit logging

## Future Development

- SharePoint Online integration
- PnP PowerShell automation
- Microsoft Entra ID authentication
- Microsoft Graph API integration
- Role-based access controls
- Automated document uploads
- Interactive HR analytics dashboard

## Data Privacy

All employee records used in this project are fictional.
Generated employee directories and audit reports are
excluded from version control.

The current implementation operates locally.

## Author

Sergio Hernandez