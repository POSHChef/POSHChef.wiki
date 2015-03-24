
# Databag List

Display a list of the databags on the server, or list items for a named bag

## Syntax

    databag_list [[-name] <String>] [<CommonParameters>]

## Detailed Description

Databags are useful to hold central bits of information that the system may require, such as the name of any
users to create for example.

This function lists the databags that are on the Chef server, or the items within a named databag

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the databag to list items from                                |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife databag list

Display a list of all the databags on the server

### Example 2

    PS C:\> Invoke-POSHKnife databag list -name foo

Display all the item names that are in the specified databag


