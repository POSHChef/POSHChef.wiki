# Set-Notifications

Notifications play a big part in Chef, they are the backbone of the way changes in configuration files can be used to notifiy a process to restart.  This has been replicated, in part, in POSHChef.  This function takes information that has been passed to a resource and sets the service to be restarted by POSHChef.

As there are many resources that need this functionaility it has been put into the main POSHChef module as an exported function.  It is not intended to be used on the command line.

This cmdlet works by updating a service notification file in a location known by POSHChef (this can be specified when using the cmdlet).  POSHChef will then analyse the file and restart all services (if they are running) that have been listed.  If a service has been stated more than once, only the first instance will be acted upon.

## Parameters

The following table shows the options for the cmdlet.

|       Argument      | Mandatory |                         Description                          |   Default   |
|---------------------|-----------|--------------------------------------------------------------|-------------|
| Notifies            | true      | String array of all the services that need to be restarted   |             |
| NotifiesServicePath |           | Path to the file that will hold the services to be restarted |             |
| basedir             |           | Base directory for POSHChef                                  | c:\POSHChef |
| config              |           | Configuration file to use                                    | Empty       |

If the 'config' parameter is omitted then POSHChef will fall back to using a default of 'client.psd1'.

The file, as specified or determined by POSHChef, will be deleted after the services have been restarted.  This is so that it is not confused with another run later on.

## Examples

The examples shown here are intended to be used within custom resource.

### Example 1

``` PowerShell
PS C:\> Set-Notifications -services MSDTC
```

This command will add the text 'MSDTC' to the file 'C:\POSHChef\notifications\services.txt' which will be consumed by POSHChef at the end of the DSC configuration run.