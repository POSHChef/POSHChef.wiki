
# Role Show

Gets the named role from the chef server

## Syntax

    role_show [[-name] <String>] [-save] [[-folder] <String>] [[-filename] <String>] [[-format] <String>] [<CommonParameters>]

## Detailed Description

Retrieves the named role from the Chef server
Items are passed back as an object or optionally saved to the filesystem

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

    PS C:\> Invoke-POSHKnife role show -name foo -save

Will save the role named 'foo' in the default directory which is <BASEDIR>\chefitems\role


