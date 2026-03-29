# Configuration
$Threshold = 75
$CloudGroup = "your-gcp-instance-group-name"

Write-Host "--- Hybrid Cloud Monitor Active ---" -ForegroundColor Cyan
Write-Host "Target Threshold: $Threshold%"

while($true) {
    # Get average CPU load over a 2-second sample
    $CPU = (Get-Counter '\Processor(_Total)\% Processor Time' -SampleInterval 2).CounterSamples.CookedValue
    $RoundedCPU = [Math]::Round($CPU, 2)
    
    Write-Host "Current Load: $RoundedCPU%"
    
    if ($CPU -gt $Threshold) {
        Write-Host "CRITICAL: Threshold Exceeded!" -ForegroundColor Red
        Write-Host "Sending Scaling Command to GCP..." -ForegroundColor Yellow
        
        # This triggers the Cloud API
        gcloud compute instance-groups managed resize $CloudGroup --size=1 --zone=us-central1-a
        
        break # Exit loop after scaling to prevent duplicate triggers
    }
    Start-Sleep -Seconds 3
}