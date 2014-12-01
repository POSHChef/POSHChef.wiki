# Running POSHChef

The POSHChef module has a cmdlet called ```Invoke-POSHChef```, which is aliased to a simpler cmdlet ```POSHChef```.  This command is ostensibly the same as ```chef-client``` as it is the command that is run to ensure that the configuration of the server is correct.

For an explanation of the parameters of the function please refer to the [[Invoke-POSHChef]] command page.

To start a run of POSHChef it is as simple as running the following:

``` PowerShell
PS C:\> poshchef
```

This will use all defaults to find the configuration file and communicate with the chef server.  The runlist for the server will be retrieved from the server and then all the relevant cookbooks will be downloaded and executed.

POSHChef, like chef-client, consists of two phases.  The first phase, after download, is the compilation phase.  This part runs each of the DSC Confguration recipes