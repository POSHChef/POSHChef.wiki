# Running POSHChef

The POSHChef module has a cmdlet called ```Invoke-POSHChef```, which is aliased to a simpler cmdlet ```POSHChef```.  This command is ostensibly the same as ```chef-client``` as it is the command that is run to ensure that the configuration of the server is correct.

For an explanation of the parameters of the function please refer to the [[Invoke-POSHChef]] command page.

When POSHChef is invoked it will perform the following steps:

 * Contact the Chef server and see if it is known
   + If not known then a new client and node will be generated and the client key passed back
 * Obtain a run list of the roles and recipes to run
 * Resolve the run list into an ordered set of recipes, e.g. expand out the roles
   + this process is recursive and will ensure all dependant cookbooks are downloaded
 * Interrogated the downloaded files and get all the attributes and resolve them into one common set, taking into account those that have been specified in roles and environments.
 * Run each of the recipes in turn and generate a MOF file
 * Call the 'Start-DSCConfiguration' command against the MOF file to performn the configuration
 * If set run tests to ensure that the machine has been configured propely
 * Run any report handlers that have been configured

## Examples

### Simple run

To start a run of POSHChef it is as simple as running the following:

``` PowerShell
PS C:\> poshchef
```

This will use all defaults to find the configuration file and communicate with the chef server.  The runlist for the server will be retrieved from the server and then all the relevant cookbooks will be downloaded and executed.

### Specify a different configuration file

It is not uncommon for multiple Chef servers to exist for testing purposes.  Each server would be configured in a different configuration file and then executed like this:

```PowerShell
PS C:\> poshchef -config c:\poshchef\conf\knife-test.psd1
```

This will attempt to use the specified configuration file instead of the default.  As abolute paths can be specified the configuration file can be in any location disk.

### Pass attributes on the command line

Sometimes it is necessary to be able to pass information to POSHChef on the command line.  This can be achieved using the 'attributes' parameter of the POSHChef command:

```PowerShell
PS C:\> poshchef -attributes @{tests = @{enabled = $true}}
```

This would result in any tests being run on the machine without the need to have had to add it to a role and upload it.  This can be very useful when testing new cookbooks or indeed when activating cookbooks that may not necessarily run until a specific attribute has been set.
