# Custom Plugins

POSHChef provides the ability to write custom plugins that will be consumed by either POSHChef or POSHKnife.  This section illustrates how to write a plugin for either command.

Although POSHChef takes its cue from Chef on the plugins that should be bundled, there will always be a requirement for more.  POSHchef has the ability to use custom plugins.  These are just PowerShell scripts that are placed in the POSHChef plugins directory.  Any scripts that are saved here will be picked up the the relevant engine, POSHChef or POSHKnife, when it comes to processing and added to the core list of plugins.

So if the POSHChef base dir has been left as default then the path to this will ```c:\POSHChef\plugins```.  There are then two subfolders called, chef and knife, each one holds the plugins for the engine.

Note:  To see a list of the plugins that POSHKnife knows about just type ```poshchef``` on the command line.

## Structure

The plugin system uses dynamic parameters which means that there are a set of core parameters to be passed to the plugin and a set that the plugin itself offers.

The core parameters are listed below:

| Name        | Description                                                        | Default Value |
|:------------|:-------------------------------------------------------------------|:--------------|
| type        | The type of chef item being worked on                              |               |
| action      | Action being performed on the specified item                       |               |
| basedir     | Base directory for POSHChef.  Used to determine custom plugin path | C:\POSHChef   |
| logdir      | Log directory for output                                           | logs          |
| logfilename | Name of the log file                                               | client.log    |
| config      | Path to the configuration file to use                              | knife.psd1    |
| logtargets  | Array of hashes denoting the log outputs to use                    |               |
| loglevel    | Default log level for output                                       | info          |

Plugins can declare any number of extra parameters, it does not have to specify any, as is the case with the ```node list``` plugin for example.

When ```Invoke-POSHKnife``` is run it uses the 'type' and the 'action' to work out the plugin that it needs to use.

```PowerShell
PS C:\> Invoke-POSHKnife node list
```

This command actually looks for the script called ```node_list.ps1``` in the plugin directories.  The name of the function within the script must also be based on this convention, so in this case it would be ```function node_list {}```.

NOTE: The type and action parameters are position based so do not need to be specified as named arguments, however they can be if desired.

The core arguments are used to determine the plugin that is to be called.  As the rest of the arguments are used to configure the logging system which is set in the session these parameters are not passed to the plugin.  The only values that are passed are the ones that the plugin declared itself.

## Example

The following example shows how to retrieve a specific node from the Chef server.  This is already included in POSHChef, but it shown here as a guide to writing plugins.

```PowerShell
function node_show {

  param (
      [string]
      # Name of node to retrieve
      $name
  )

  # Call the built in poshchef function to get the information from the chef server
  $node = Get-Node -name $name -passthru

  # Output the node information
  $node
}
```

This is a very simple example of what can be done.  In most cases it will be a special case that a plugin is being written for and in that case the cmdlet ```Invoke-ChefQuery``` will be used.  This is not a cmdlet but as thre plugin is executed in the context of the module it will be available to plugins.  For more information on this please refer to the [[Invoke-ChefQuery]] page.
