# Traidano Trading Skill — Setup (Windows)

Write-Host "`n🦎 Traidano Trading Skill — Setup" -ForegroundColor Cyan
Write-Host ""
Write-Host "This script will configure your Traidano API connection."
Write-Host ""
Write-Host "To get your API key:"
Write-Host "  1. Go to https://app.traidano.com/settings/connections"
Write-Host "  2. Click 'New MCP Connection'"
Write-Host "  3. Copy the generated API key"
Write-Host ""

$apiKey = Read-Host "Paste your Traidano API key" -AsSecureString
$BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($apiKey)
$plainKey = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)

if ([string]::IsNullOrEmpty($plainKey)) {
    Write-Host "Error: API key cannot be empty" -ForegroundColor Red
    exit 1
}

# Test connection
Write-Host "`nTesting connection..." -ForegroundColor Yellow
try {
    $headers = @{
        "Authorization" = "Bearer $plainKey"
        "Content-Type"  = "application/json"
    }
    $response = Invoke-WebRequest `
        -Uri "https://api.traidano.com/mcp/v1/health" `
        -Headers $headers `
        -Method Get `
        -ErrorAction Stop
    Write-Host "✓ Connection successful!" -ForegroundColor Green
}
catch {
    Write-Host "⚠ Could not verify connection. Saving key anyway." -ForegroundColor Yellow
}

# Save to config
$configDir = "$env:USERPROFILE\.config\claude-code"
New-Item -ItemType Directory -Force -Path $configDir | Out-Null
$configFile = Join-Path $configDir "env"

$content = "TRAIDANO_API_KEY=$plainKey"
Set-Content -Path $configFile -Value $content
Write-Host "`n✓ API key saved to $configFile" -ForegroundColor Green

Write-Host "`nSetup complete!" -ForegroundColor Cyan
Write-Host 'You can now use: "Analyze SOL price" in Claude Code'
