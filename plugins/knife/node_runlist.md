
# Node Runlist

Adds ar removes items from the runlist of a node

## Syntax

    node_runlist [[-name] <String>] [[-items] <String[]>] [[-operation] <String>] [<CommonParameters>]

## Detailed Description

This plugin allows the run list of the selected node to be updated using
POSHKnife.

The name of the node must be specified.
An array list of items to add to the run list must also be specified
By default the operation is to add the items to the list

Before updating the runlist the plugin will check that the items exist on the
server.  If such a thing occurs then a rollup of all the items that could not
be found is displayed.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the node to update the runlist on                             |false     |false        |               |
|items          |String array of items to add to the runlist on the node               |false     |false        |               |
|operation      |Type of operation being performed                                     |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node runlist -name server-01.poshchef.com -items @("role[base]")

This will attempt to add the base role to the node 'server-01.poshchef.com'


