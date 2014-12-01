# Stop-DSCCore

There are times that after a POSHChef run DSC is still running in the backrgound.  This usually happens when something fails during the DSC phase of the chef run.

This command will detect the correct process on the machine and stop it so that POSHChef can run again.  The command should be used in conjunction with the ```-force``` parameter on the POSHChef command.

Note:  DSC runs is part of the WinRM system within Windows, so stopping the core will result in POSHChef running more slowly on the next invocation, particularly when checking PS Remoting.

## Parameters

There are no parameters associated with this cmdlet.

## Examples

### Example 1

``` PowerShell
PS C:\> Stop-DSCCore
```

Attempt to stop a hung DSC process.