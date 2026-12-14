param(
    [string]$TemplatePath = "./configs/lab_exclusions.json"
)

if (Test-Path $TemplatePath) {
    $cfg = Get-Content -Raw -Path $TemplatePath | ConvertFrom-Json
    Write-Output "Loaded lab exclusion template: $($cfg.profile_name) ($($cfg.paths.Count) scoped paths)"
}

if (Get-Command Get-MpComputerStatus -ErrorAction SilentlyContinue) {
    Get-MpComputerStatus | Select-Object RealTimeProtectionEnabled, IsTamperProtected, AMServiceEnabled
} else {
    Write-Output "Get-MpComputerStatus cmdlet unavailable in non-admin container; read-only template check complete."
}
