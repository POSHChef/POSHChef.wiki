
# Node Edit

Edit a node from an object or a file

## Syntax

    node_edit [[-name] <String>] [[-folder] <String>] [[-filename] <String>] [[-format] <String>] [[-node] <Object>] [<CommonParameters>]

## Detailed Description

When more than just the run list or the environment need to be modified
this allows the modification of the noed using a file

This plugin is intended to be used in conjunction with 'node show' which can, optionally,
save a node to file.  The file would then be modified so that the correct
attributes are assigned to it and this plugin used to upload the new information to
the Chef server.

If the node has been modified in memory and is an object this can be passed to the
plugin as well.  This information will be used as is and uploaded to the chef server.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the node to update                                            |false     |false        |               |
|folder         |Directory that the file should be located in. This is applicable when|false     |false        |[String]::Empty|
|filename       |Filename of the role By default this will be the name of the node wit|false     |false        |[String]::Empty|
|format         |The format of the file, by default this will be json                  |false     |false        |json           |
|node           |Ability to specify a node object which will allow the node to be updat|false     |false        |[String]::Empty|

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node edit -name base

This will attempt to find the base role in the configured directory for roles in the chef-repo.
It will automatically append the .json extension to the name so that the file can be found.
By default the path would be '<CHEF_REPO>\roles\base.json'

### Example 2

    PS C:\> $node = POSHKnife node show -name server-01.poshchef.com

PS C:\> $node.default.plugin = "node_edit"
PS C:\> Invoke-POSHKnife node edit -name server-01.poshchef.com -node $node

This uses the node show plugin to get the node fromt the server.  An attribute is then modified
and this using this plugin the node is updated on the chef-server.


