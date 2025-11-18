# Brian Sherman, Student ID: 000723800
# Clean up shell window
Clear-Host
#Start of exception handling
try {
# Run script block until input variable equals 5
Do {
# List options and prompt user for input 
$input=(Read-Host "Select from the following options: 1=Regular Expression, 2=Tabular Files, 3=Counters, 4=Running Processes, 5=Exit Script");
# Switch statement to parse user input and run selected option 
switch ($input) {
# Append DailyLog.txt with list of all .log files in script root folder preceded by the date and time 
    1 {
       Get-Date | Out-File -FilePath $PSScriptRoot\DailyLog.txt -Append
       Get-ChildItem $PSScriptRoot | Where-Object {$_.Name -match '.*\.log$'} | Out-File -FilePath $PSScriptRoot\DailyLog.txt -Append
      }
# List script folder contents alphabetically in a table
    2 {
       Get-ChildItem $PSScriptRoot | Sort-Object -Property Name | Format-Table | Out-File -FilePath $PSScriptRoot\C916contents.txt
      }
# Show 4 samples of counters for CPU time and Committed Memory with 5 second intervals
    3 {
       Get-Counter -Counter "\Processor(_Total)\% Processor Time", "\Memory\Committed Bytes" -SampleInterval 5 -MaxSamples 4
      }
# Output list of all running processes to grid view window sorted by processor time
    4 {
       Get-Process | Sort-Object -Property CPU -Descending | Out-GridView
      }
                }

   }
# Specifies exit criteria for script block
until ($input -eq 5)
    }
# Error catch for system out of memory exception
catch [System.OutOfMemoryException]{
        Write-Host "A System out of memory exception has occurred."
                                   }