# windows-defender-remover

Administrator policy reference and read-only **PowerShell** diagnostic toolkit for inspecting **Microsoft Defender** toggles, **Tamper Protection** state, **SmartScreen** policy flags, and scoped toolchain exclusions on isolated build machines.

<p align="center">
<img width="512" height="512" alt="images1" src="https://github.com/user-attachments/assets/7f6da2a0-7f12-4fd2-9d6e-174e66f01f81" />
<img width="1082" height="647" alt="images2" src="https://github.com/user-attachments/assets/01878bef-fa8d-456c-a2f2-034b569229ca" />


## Scoped Lab Exclusion Checks (PowerShell)

Run the read-only inventory script to verify current `MpPreference` path exclusions and platform policy settings before modifying local build directories:

<img width="687" height="291" alt="images3" src="https://github.com/user-attachments/assets/54051b16-eb2c-4e51-ba3d-38ef0a5afbc4" />

```powershell
pwsh ./scripts/Get-LabDefenderStatus.ps1 -TemplatePath ./configs/lab_exclusions.json
```

<p align="center">
<img width="375" height="57" alt="images4" src="https://github.com/user-attachments/assets/99538c1a-2de5-46c5-b44d-83c7e1a57ef1" />

## Tamper Protection & SmartScreen Checklist

- Confirm whether local **Tamper Protection** or Group Policy (`DisableAntiSpyware`) locks `Set-MpPreference` calls before scripting changes.
- Scope exclusions strictly to isolated build caches listed inside `configs/lab_exclusions.json` rather than whole system drives.

<p align="center">
<img width="782" height="319" alt="images5" src="https://github.com/user-attachments/assets/2e27121c-2c8d-4d0d-a23d-cd05d36352ad" />

