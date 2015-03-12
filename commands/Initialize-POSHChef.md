# Initialize POSHChef

This is a helper cmdlet that will configure POSHChef to run on the current machine.

It will generate the 'client.psd1' file in the configuration directory for POSHChef.  The parent directorty for the configuration folder can be set by this command.

## Parameters

The following table shows the options for the cmdlet.

| Argument    | Mandatory | Description                                                                | Default        | Alias |
|:------------|:----------|:---------------------------------------------------------------------------|:---------------|:------|
| server      | true      | Chef server to use                                                         |                |       |
| nodename    | true      | Name of the node as it will be seen in Chef                                | FQDN of server |       |
| name        |           | Name of the configuration file to create                                   | client         |       |
| keeplogs    |           | Number of log directories to keep                                          | 20             |       |
| validator   |           | Path to the Chef validator key                                             |                |       |
| client_key  |           | Path to the node's client key                                              |                | key   |
| key_dir     |           | Subdirectory in conf folder that the key should be copied to               |                |       |
| basedir     |           | Base directory for POSHChef files                                          | c:\POSHChef    |       |
| environment |           | Enviromment node is a member of                                            | _default       |       |
| nugetsource |           | If module is in Nuget what the nuget server is                             |                |       |
| mofarchive  |           | Specify if MOF files should be archived for debugging                      | false          |       |
| mofcount    |           | The number of MOF files to keep if archiving                               | 20             |       |
| apiversion  |           | The API Version to use when communicating with the chef server             | 12.0.2         |       |
| force       |           | Specify if an exising configuration file should be overwritten             | false          |       |
| nocopykey   |           | Specify that the system should use the private key in its current location | false          |       |

When a name is specified for the configuration file the extension of 'psd1' does not need to be specified.

The 'valdidator' and 'client_key' are mutually exclusive.  The path to the client key can be specified if the node has been pre-registered on the server.  This will mean that the run list may already have been specified.

The validator is used when the node is to perform self-registration.  This means that the runlist needs to be specified on the command line when 'Invoke-POSHChef' is run.

If the specified key already exists in the target location and has the same contents, the file will not be copied.  This means that an existing file can be set without the need for the 'nocopykey' argument.

## Examples

### Example 1

```PowerShell
PS C:\> Intialize-POSHChef -server https://oven.poshchef.com -nodename mushroom.poshchef.local -validator c:\temp\validator.pem
```

This command will configure POSHChef to use the ```oven.poshchef.com``` chef server. The node has not be pre-registered so the system needs to know the chef validator key to use.  It will be copied from the specified location to the configuration directory.

### Example 2

``` PowerShell
PS c:\> Initalize-POSHChef -server https://oven.poshchef.com -nodename mushroom.poshchef.local -client c:\temp\client.pem -nuget http://nuget.poshchef.com/POSHChefFeed
```

This example is the same as the previous except that the node has been pre-registered on the chef server so we already have it's private key.  It is also has a nuget server configured which will allow the module to be updated using the 'Update-POSHChef' cmdlet.

### Example 3

``` PowerShell
PS c:\> Initalize-POSHChef -server https://oven.poshchef.com -nodename mushroom.poshchef.local -client c:\poshchef\conf\client.pem -nuget http://nuget.poshchef.com/POSHChefFeed
```

In this example the system is being told to use a key that already exists in the configuration directory.  Due to the way in which it is checked the file will be used as is without the need for the ```-nocopykey``` argument.
