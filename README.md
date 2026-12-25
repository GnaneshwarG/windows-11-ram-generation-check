# Windows 11 RAM Generation Check (DDR4 vs DDR5)

PowerShell diagnostic script to identify the exact memory generation (`DDR3`, `DDR4`, or `DDR5`) installed in each motherboard slot on Windows 11 without opening your PC case.

For physical slot notch comparisons, 1.20 V motherboard VRM vs. 1.10 V on-DIMM PMIC voltage limits, and upgrade cost breakdowns, read the full hardware guide on Digitnaut:
[Can You Mix DDR4 and DDR5 RAM? Hardware Facts and Cost Guide](https://www.digitnaut.com/2026/12/can-you-mix-ddr4-and-ddr5-ram.html)

## Quick One-Line Command

Open Windows Terminal or PowerShell and run:

```powershell
Get-CimInstance Win32_PhysicalMemory | Select-Object BankLabel, Capacity, Speed, SMBIOSMemoryType, Manufacturer, PartNumber
```

## SMBIOSMemoryType Reference Table

| SMBIOSMemoryType Value | Memory Standard | Desktop Pin Count | Nominal Voltage |
| :--- | :--- | :--- | :--- |
| `24` | DDR3 | 240-pin DIMM | 1.50 V |
| `26` | DDR4 | 288-pin DIMM | 1.20 V |
| `34` | DDR5 | 288-pin DIMM | 1.10 V (on-DIMM PMIC) |

## Running the Full Script

1. Download `Check-RamGeneration.ps1` from this repository.
2. Open PowerShell in the download folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\Check-RamGeneration.ps1
```

The output table displays each populated slot, module size in GB, configured clock speed in MHz, raw `SMBIOSMemoryType` code, decoded DDR generation, manufacturer, and part number.

## Author

Published by Gnaneshwar Gaddam, Electrical Engineer and Founder of [Digitnaut](https://www.digitnaut.com/).
