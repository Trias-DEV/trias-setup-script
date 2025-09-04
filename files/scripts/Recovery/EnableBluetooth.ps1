# Ensure the Bluetooth service is running
If ((Get-Service bthserv).Status -eq 'Stopped') { Start-Service bthserv }

# Add the Windows Runtime assembly needed for accessing Bluetooth settings
Add-Type -AssemblyName System.Runtime.WindowsRuntime

# Retrieve the AsTask method for converting Windows Runtime asynchronous operations into .NET tasks
$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | 
    Where-Object { $_.Name -eq 'AsTask' -and 
        $_.GetParameters().Count -eq 1 -and 
        $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]

# Define a function 'Await' to wait for the completion of a Windows Runtime asynchronous task
Function Await($WinRtTask, $ResultType) {
    $asTask = $asTaskGeneric.MakeGenericMethod($ResultType)
    $netTask = $asTask.Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    return $netTask.Result
}

# Load the necessary classes from Windows Runtime
[Windows.Devices.Radios.Radio,Windows.System.Devices,ContentType=WindowsRuntime] | Out-Null
[Windows.Devices.Radios.RadioAccessStatus,Windows.System.Devices,ContentType=WindowsRuntime] | Out-Null

# Request access to radio devices asynchronously and wait for completion
Await ([Windows.Devices.Radios.Radio]::RequestAccessAsync()) ([Windows.Devices.Radios.RadioAccessStatus]) | Out-Null

# Retrieve the list of radio devices asynchronously
$radios = Await ([Windows.Devices.Radios.Radio]::GetRadiosAsync()) ([System.Collections.Generic.IReadOnlyList[Windows.Devices.Radios.Radio]])

# Filter to find the Bluetooth radio device
$bluetooth = $radios | Where-Object { $_.Kind -eq 'Bluetooth' }

# Load the RadioState class
[Windows.Devices.Radios.RadioState,Windows.System.Devices,ContentType=WindowsRuntime] | Out-Null

# Check if Bluetooth is off; if yes, turn it on
Await ($bluetooth.SetStateAsync('On')) ([Windows.Devices.Radios.RadioAccessStatus]) | Out-Null
