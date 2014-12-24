
# Plugin Help

Displays the help for a specified plugin

## Syntax

    plugin_help [[-name] <String>] [-examples] [<CommonParameters>]

## Detailed Description

Although the plugins are simple powershell scripts they are consumed by the main Invoke-POSHKnife
cmdlet.  This means that it is more difficult to display the help from a script

This plugin displays the help for the named plugin.

When a plugin is installed or listed its name will be based on a file name.  Thus the plugin associated 
with the command 'POSHKnife node delete' is called 'node_delete'.  When help is requested about a 
plugin the name of the plugin should be used.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the plugin to display help about                              |false     |false        |               |
|examples       |State whether examples should be displayed when showing the help      |false     |false        |False          |

## Examples

### Example 1

    PS C:\> POSHChef plugin help -name node_delete

Will display the help that is associated with the node_delete plugin

### Example 2

    PS C:\> POSHChef plugin help -name node_delete -examples

Show any examples that have been added to the help in the plugin



