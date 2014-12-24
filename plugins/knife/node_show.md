
# Node Show

Display the specified node

## Syntax

    node_show [[-name] <String>] [<CommonParameters>]

## Detailed Description

Display the details of the specified node

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to create                                      |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node show -name foo

Will list out the node called 'foo'



