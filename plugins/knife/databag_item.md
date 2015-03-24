
# Databag Item

Creates one or more databag items in the named databag

## Syntax

    databag_item [[-name] <String>] [[-items] <String[]>] [[-path] <String>] [<CommonParameters>]

## Detailed Description

Once a databag has been created it needs to be populated with items of information
This function does this work.

If the specified path is a directory it will attempt to upload all json files in that dir, however
if it is just one file then that one will be updated

To delete items requires the use of the delete switch and a list of items to remove

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |name of the databag being updated                                     |false     |false        |               |
|items          |String array of items to add to the databag                           |false     |false        |               |
|path           |Path to the databag items                                             |false     |false        |               |


