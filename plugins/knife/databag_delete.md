
# Databag Delete

Delete a databag or specific items from the chef server

## Syntax

    databag_delete [-bags <String[]>] [<CommonParameters>]
databag_delete [-name <String>] [-items <String[]>] [<CommonParameters>]

## Detailed Description

This plugin removes databags or items within databags.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|bags           |String array of databags to remove from the chef server               |false     |false        |               |
|name           |Name of the databag from which items will be removed                  |false     |false        |               |
|items          |String array of items to be removed                                   |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife databag delete -bags acme,kitchen

This will remove the two databags 'acme' and 'kitchen' from the Chef server if they exist

### Example 2

    PS C:\> Invoke-POSHKnife databag delete -name acme -items roadrunner

This will remove the 'roadrunner' item from the 'acme' databag


