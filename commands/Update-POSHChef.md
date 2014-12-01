# Update-POSHChef

If POSHChef has been installed from Nuget using PSGet then this cmdlet can be used to update the current installed version.

## Parameters

The following table shows the options for the cmdlet.

|  Argument  | Mandatory |                   Description                   |   Default   |
|------------|-----------|-------------------------------------------------|-------------|
| config     |           | Configuration file to use                       | Empty       |
| prerelease |           | Switch to state that prerelease versions are OK | false       |
| basedir    |           | Base directory for POSHChef                     | c:\POSHChef |
| loglevel   |           | Default log level to be applied to Logging      | info        |

The configuration file is used to determine the URL for the Nuget server.  If it is not specified then default values will be used to determine the path to the configuration file 'client.psd1'.

## Examples

### Example 1

``` PowerShell
PS C:\> Update-POSHChef -prerelease
```

This will attempt to download the latest prerelease package from the Nuget server, as specified in the default configuration file, and install it on the server.  The previous version will be removed.