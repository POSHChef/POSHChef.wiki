
# Node Environment

Sets the environment that a node is a member of

## Syntax

    node_environment [[-name] <String>] [[-environment] <String>] [<CommonParameters>]

## Detailed Description

As environments can have different settings on them there are times when it is
necessary to move a node to a new environment.  This plugin achieves that by
modifying the environment setting of the node

The names of the node and the environment and the environment are required.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the node that is being updated                                |false     |false        |               |
|environment    |Name of the environment the machine should be assigned to             |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node environment -name server-01.poshchef.com -env Oven

This will attempt to move the specified node to the 'Oven' environment


