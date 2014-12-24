# Initialize-POSHKnife

Along the same vein as Initialize-POSHChef this cmdlet will create and populate the settings required for using POSHKnife.

The configuration file for POSHKnife is almost identical in its structure, but is a different file so that it is possible to have a different identity contacting the chef server than when running POSHChef.  It will also be quite rare for a workstation machine, one that runs POSHKnife, to run POSHChef as well (although there are times, such as Development when this maybe appropriate).

The configuration file created by this command will be called 'knife.psd1' and will be stored in the POSHCHef base directory, which if left as default will be ```C:\POSHChef\conf```.

## Parameters

The following table shows the options for the cmdlet.

| Argument   | Mandatory | Description                                          | Default     |
|:-----------|:----------|:-----------------------------------------------------|:------------|
| server     | true      | Chef server to use                                   |             |
| client     | true      | Name of the client accessing the server as an admin  |             |
| client_key |           | Path to the client key                               |             |
| keeplogs   |           | Number of log directories to keep                    | 20          |
| basedir    |           | Base directory for POSHChef files                    | c:\POSHChef |
| repopath   |           | Path tot he directory containing the chef repository | Empty       |

The 'clientkey' is specified as the path to the private key that has been provided by the Chef administrator.  It will be copied to the configuration directory by this command.

The 'repopath' informs POSHKnife where items, such as cookbooks, roles and environments are kept.  This allows the system to work out the path to the files without it being explicilty stated, although this can be done as well on the command line if required.

NB The file that this cmdlet creates is a standard PowerShell data file and as such can be created manually if required.

## Examples

### Example 1

``` PowerShell
PS C:> Intialize-POSHKnife -server https://oven.poshchef.com -client licken -client_key c:\client.pem -repopath c:\src\chef-repo
```

This command will set up the file so that it communicates with the named Chef server using the client 'licken'.  The file will be saved as 'knife.psd1' in the configuration directory.

### Example 2

``` PowerShell
PS C:> Intialize-POSHKnife -server https://microwave.poshchef.com -client wellington -client_key c:\client.pem -repopath c:\src\chef-repo -filename microwave
```

This example creates a very similar file to the previous command, but it is saved as a different file.  This allows the same workstation to manage multiple chef servers when the POSHChef command is used with the '-config' option.
