
# Databag Item

Creates one or more databag items in the named databag

## Syntax

    databag_item [[-name] <String>] [[-path] <String>] [-delete] [[-items] <String[]>] [<CommonParameters>]

## Detailed Description

Once a databag has been created it needs to be populated with items of information
This function does this work.

If the specified path is a directory it will attempt to upload all json files in that dir, howvere
if it is just one file then that one will be updated

To delete items requires the use of the delete switch and a list of items to remove

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |name of the databag being updated                                     |false     |false        |               |
|path           |Path to the item(s) to be upload                                      |false     |false        |               |
|delete         |Specify if items should be removed                                    |false     |false        |False          |
|items          |String array of items to be removed                                   |false     |false        |               |



