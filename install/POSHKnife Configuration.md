# POSHKnife Configuration

The poshknife configuration is very similar to that of the POSHChef configuration as it is needs to know the Chef server to communicate with, a client name (nodename) and the private key to use to sign the requests.  There are a couple of additional settings that are used to tell the system where the cookbook files are for uploading.

The reason that there are two files is that it is assumed that POSHChef and POSHKnife will not normally be run on the same machine (although there is nothing stopping this).  It also allows different accounts to be used for the different functions when accessing Chef.

| Name       | Description                                                                            | Default Value | Alias    |
|:-----------|:---------------------------------------------------------------------------------------|:--------------|:---------|
| server     | URL of the chef server to contact                                                      |               |          |
| node       | Name of the client that has been created for this user                                 |               | username |
| keep.logs  | The number of historical log directories to keep                                       | 20            |          |
| client_key | If the node has been pre-regsitered on the server, this is the path to the private key |               |          |
| chef_repo  | Path to root directory of the Chef repository                                          | Empty         |          |
| apiversion | API Version to use when communicating with the Chef server                             | 12.0.2        |          |

## Example Configuration

The following shows and example of the configuration file used for POSHKnife.

```PowerShell
@{
    # URL of the Chef server
    server = "https://oven.poshchef.com"

    # Name of the client that has been configured
    node = "fredbloggs"

    # Name of the client key to use
    # If an absolute path is not specified this it is assumed to be relative
    # the POSHChef conf directory
    client_key = "client.key"

    # Path to where cookbooks are being developed
    chef_repo = "C:\chef-repo"

    # The version of the API to use when communicting with the Chef server
    apiversion = "12.0.2"

    # Set the number of log directories to keep
    logs = @{
      keep = 20
    }

}
```

As this is a standard PowerShell data file it can be created manually.  POSHKnife will, by default, look for the following configuration file if one is not specified on the command line ```c:\POSHChef\conf\knife.psd1```.

## Automatic Configuration

There is a cmdlet that is shipped with POSHChef that assists with the creation of this file called ```Initialize-POSHKnife```.  Please refer to the [[Initialize-POSHKnife]] page for more information.
