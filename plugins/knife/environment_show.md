
# Environment Show

Display the specified node

## Syntax

    environment_show [[-name] <String>] [-save] [[-folder] <String>] [[-filename] <String>] [[-format] <String>] [<CommonParameters>]

## Detailed Description

Display the details of the specified node

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to create                                      |false     |false        |               |
|save           |Specify if the node should be saved to a file                         |false     |false        |False          |
|folder         |Directory that the file should be saved in. This is applicable when t|false     |false        |[String]::Empty|
|filename       |Filename that contents should be saved in By default this will be the|false     |false        |[String]::Empty|
|format         |The format that the file should be written out as By default this is |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node show -name foo

Will list out the node called 'foo'


