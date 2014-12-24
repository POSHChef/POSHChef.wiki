
# Databag Create

Create a new database on the server

## Syntax

    databag_create [[-name] <String[]>] [<CommonParameters>]

## Detailed Description

Databags are useful to hold central bits of information that the system may require, such as the name of any
users to create for example.

This function attempts to create a new databag on the server

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of database to create                                   |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife databag create -name example

Creates new datag called 'example'



