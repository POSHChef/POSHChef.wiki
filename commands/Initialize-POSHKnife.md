# Initialize-POSHKnife

Along the same vein as Initialize-POSHChef this cmdlet will create and populate the settings required for using POSHKnife.

The configuration file for POSHKnife is almost identical in its structure, but is a different file so that it is possible to have a different identity contacting the chef server than when running POSHChef.  It will also be quite rare for a workstation machine, one that runs POSHKnife, to run POSHChef as well (although there are times, such as Development when this maybe appropriate).

The configuration file created by this command will be called 'knife.psd1' and will be stored in the POSHCHef base directory, which if left as default will be ```C:\POSHChef\conf```.

## Parameters

The following table shows the options for the cmdlet.

| Name       | Description                                                                            | Default Value | Alias    |
|:-----------|:---------------------------------------------------------------------------------------|:--------------|:---------|
| server     | URL of the chef server to contact                                                      |               |          |
| client     | Name of the client that has been created for this user                                 |               | username |
| keeplogs   | The number of historical log directories to keep                                       | 20            |          |
| key        | If the node has been pre-regsitered on the server, this is the path to the private key |               |          |
| keydir     | Sub directory of the configuration folder that the key should be stored in             | Empty         |          |
| basedir    | Base directory for POSHChef files                                                      | C:\POSHChef   |          |
| chef_repo  | Path to root directory of the Chef repository                                          | Empty         |          |
| name       | Name of the configuration file                                                         | knife         |          |
| apiversion | Set the API version when communicating with Chef                                       | 12.0.2        |          |
| force      | Specify if an exiting file should be overwritten                                       | false         |          |
| nocopykey  | Specify that the key should be kept in its current location                            | false         |          |

When a key is specified in this command the default action is to copy it to the POSHChef conf directory.  However specifying the 'nocopykey' argument will stop this from happening.

When specifying the private key it is possible to use an HTTP URL which will cause the cmdlet to download the file and copy it into the configuration directory.  This is the reason that the default action is to copy the file.  POSHKnife itself does not understand how to deal with a URI or UNC path.  Even if it is was made to do so the overhead, requirements and potential security problems would suggest that is is not a practical idea.

If the specified key already exists in the target location and has the same contents, the file will not be copied.  This means that an existing file can be set without the need for the 'nocopykey' argument.

NB The file that this cmdlet creates is a standard PowerShell data file and as such can be created manually if required.

## Examples

### Example 1

``` PowerShell
PS C:> Intialize-POSHKnife -server https://oven.poshchef.com -client licken -key c:\client.pem -chef_repo c:\src\chef-repo
```

This command will set up the file so that it communicates with the named Chef server using the client 'licken'.  The file will be saved as 'knife.psd1' in the configuration directory.
The key will be copied from 'c:\client.pem' into 'C:\POSHChef\conf\client.pem', assuming that the basedir for POSHChef is 'C:\POSHChef'.

### Example 2

``` PowerShell
PS C:> Intialize-POSHKnife -server https://microwave.poshchef.com -client wellington -key c:\client.pem -chef_repo c:\src\chef-repo -name microwave
```

This example creates a very similar file to the previous command, but it is saved as a different file.  This allows the same workstation to manage multiple chef servers when the POSHChef command is used with the '-config' option.
The key will be copied from 'c:\client.pem' into 'C:\POSHChef\conf\client.pem', assuming that the basedir for POSHChef is 'C:\POSHChef'.

### Example 3

```powershell
PS C:\> Intialize-POSHKNife -server https://fridge.poshchef.com -client wellington -key c:\POSHChef\conf\client.pem -chef_repo c:\src\chef_repo -name fridge
```

In this example the same private key is being used on a different Chef server.  The command will reuse the existing key and not attempt to copy it (which would be an illegal operation anyway) because the source and target will be the same file.
