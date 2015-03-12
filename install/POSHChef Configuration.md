# POSHChef Configuration

Once POSHChef has been installed it needs to be configured so that it can perform runs on the server.  As with Chef this is achieved with a configuration file is a known directory, in this case ```C:\POSHChef```.  This is a PowerShell data file which is a hashtable and consists of the following items

| Name        | Description                                                                            | Default Value    |
|:------------|:---------------------------------------------------------------------------------------|:-----------------|
| server      | URL of the chef server to contact                                                      |                  |
| node        | The name of the node                                                                   | <FQDN of server> |
| environment | Environment that node belongs to in Chef                                               | _default         |
| nugetsource | Nuget Feed to use to download updated modules from                                     |                  |
| logs.keep   | The number of historical log directories to keep                                       | 20               |
| client_key  | If the node has been pre-regsitered on the server, this is the path to the private key |                  |
| apiversion  | Version of the API to use on the Chef server                                           | 12.0.2           |
| mof.archive | Whether or not to archive MOF files                                                    | false            |
| mof.keep    | Number of MOF files to archive                                                         | 20               |

## Example Configuration

A sample configuration file is shown below:

```PowerShell
@{
    server = "https://oven.poshchef.com"

    node = "roast.poshchef.local"

    environment = "Sunday Lunch"

    logs = @{
        keep = 20
    }

    client_key = "client.pem"
}
```

Any relative paths that are specified are assumed to be relative to the base directory.  So the client key as specified in the above sample would be

    C:\POSHChef\conf\client.pem

Built into POSHChef is a command that will create this configuration file for you.  Please refer to the [[Initialize-POSHChef]] command for more information.
