# Running POSHKnife

The ```Invoke-POSHKnife``` command is analogous to the ```knife``` command in Chef.  To make it easier to use it has been aliased to ```poshknife```.

POSHKnife is the tool that is used by Chef administrators and developers to maintain the state of the Chef server and upload and remove items on the chef server.

It has a plugin based architecture which means that it is possible to write plugins that would be useful in specific situations but would not be so useful to be distributed as a common action.

Each of the plugins that is shipped with POSHChef is detailed on the [[POSHKnife Plugins]] page.  This page has a few examples on how to use the cmdlet.

## Examples

### Show a list of known plugins

There are many plugins that are shipped with POSHChef and it is possible to extend these by creating custom plugins in the C:\POSHChef\plugins directory.  As the list grows it can become difficult to know what is available.

```PowerShell
PS C:\> poshknife
```

Just by running the command on its own will list out all of the plugins known to the system, including any custom ones that have been developed.

<img src="../wiki/images/poshknife_list_plugins" alt="POSHKnife list plugins">

As can be seen this is quite a long list and it maybe that just one item is of interest.  For example the following command will list out all the actions that are available when working with the ```node``` item.

```PowerShell
PS C:\> poshknife node
```

<img src="../wiki/images/poshknife_node_actions" alt="POSHKnife node actions">

### Show help about a plugin

PowerShell has a comment based help system that is accessed using the built in cmdlet ```Get-Help```.  Although plugin writers are advised to use this framework it is not possible to call the ```Get-Help``` cmdlet directly on a plugin.  However the POSHKnife has a plugin that gets the help about a plugin.

```PowerShell
PS C:\> poshknife plugn help -name node_list
```

This will display the help for the node_list plugin.

NOTE:  Plugins are named based on the Chef item type and the action.
