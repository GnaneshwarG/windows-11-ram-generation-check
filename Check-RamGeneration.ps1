<#
.SYNOPSIS
    Checks installed RAM generation (DDR3, DDR4, DDR5) on Windows 11 using SMBIOSMemoryType.
.DESCRIPTION
    Queries Win32_PhysicalMemory via CIM and maps numeric SMBIOSMemoryType codes
    into DDR generation labels alongside slot location, capacity, speed,
    manufacturer, and part number.
.LINK
    https://www.digitnaut.com/2026/12/can-you-mix-ddr4-and-ddr5-ram.html
#>

$MemoryTypeMap = @{
    20 = 'DDR'
    21 = 'DDR2'
    24 = 'DDR3'
    26 = 'DDR4'
    34 = 'DDR5'
}

Get-CimInstance -ClassName Win32_PhysicalMemory | Select-Object `
    BankLabel,
    DeviceLocator,
    @{ Name = 'CapacityGB'; Expression = { [math]::Round($_.Capacity / 1GB, 2) } },
    @{ Name = 'SpeedMHz'; Expression = { $_.Speed } },
    SMBIOSMemoryType,
    @{ Name = 'Generation'; Expression = {
        $code = [int]$_.SMBIOSMemoryType
        if ($MemoryTypeMap.ContainsKey($code)) { $MemoryTypeMap[$code] } else { "Unknown ($code)" }
    }},
    Manufacturer,
    PartNumber | Format-Table -AutoSize
