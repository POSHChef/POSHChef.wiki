
# Environment Delete

Remove an environment from the chef server

## Syntax

    environment_delete [[-name] <String[]>] [-deletenodes] [<CommonParameters>]

## Detailed Description

Delete one or more environments from the chef server

The name parameter is a string array and will accept multiple environment names.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to delete                                      |false     |false        |               |
|deletenodes    |Specify if the nodes of the environment should be removed as well     |false     |false        |False          |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife environment delete -name "01Test"

Remove the environment '01Test' from the chef server



