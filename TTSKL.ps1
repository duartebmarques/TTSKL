# TTSKL - Transparent Troubleshooting Keylogger (Windows)
#
# Shows every key press and mouse click in this window and appends it to the
# file TTSKL-keys.log on your Desktop, so you can see whether the computer
# receives "ghost" key presses that nobody typed.
#
# Start: right-click this file -> "Run with PowerShell".   Stop: close the window.
#
# It does nothing else: no network, no hiding, no autostart, no installing,
# no administrator rights. It runs only while its window is open.
# WARNING: the log holds everything typed, passwords included. Delete it afterwards.

# Windows' own function that answers "is this key down right now?"
$keyboard = Add-Type -Name Keyboard -Namespace TTSKL -PassThru -MemberDefinition `
    '[DllImport("user32.dll")] public static extern short GetAsyncKeyState(int key);'

# Only used to turn key numbers into names (65 -> "A").
Add-Type -AssemblyName System.Windows.Forms

$log = Join-Path ([Environment]::GetFolderPath('Desktop')) 'TTSKL-keys.log'
Write-Host "Logging key presses to $log"
Write-Host "Close this window to stop."

# Key numbers 1-254 cover all keys and mouse buttons. 16, 17, 18 are skipped: they
# mean "any Shift / Ctrl / Alt" and would duplicate the separate left and right keys.
$keys = 1..254 | Where-Object { $_ -notin 16, 17, 18 }
$wasDown = @{}

while ($true) {
    foreach ($key in $keys) {
        $state  = $keyboard::GetAsyncKeyState($key)
        $isDown = ($state -band 0x8000) -ne 0   # the key is down right now
        $tapped = ($state -band 1) -ne 0        # it was pressed since the last check

        $action = $null
        if ($isDown -and -not $wasDown[$key])     { $action = 'PRESSED' }
        elseif ($wasDown[$key] -and -not $isDown) { $action = 'released' }
        elseif ($tapped -and -not $isDown)        { $action = 'PRESSED+released fast' }
        $wasDown[$key] = $isDown

        if ($action) {
            $line = '{0:yyyy-MM-dd HH:mm:ss.fff}  {1,-21}  {2} (code {3})' -f `
                (Get-Date), $action, [System.Windows.Forms.Keys]$key, $key
            Write-Host $line
            Add-Content -Path $log -Value $line
        }
    }
    Start-Sleep -Milliseconds 5
}
