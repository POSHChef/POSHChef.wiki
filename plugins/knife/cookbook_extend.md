
# Cookbook Extend

Extends an existing cookbook by adding the POSHChef file structure

## Syntax

    cookbook_extend [[-name] <String[]>] [[-path] <String>] [<CommonParameters>]

## Detailed Description

POSHChef can be used within an existing cookbook, but the file structure
needs to be in place to support it

This plugin will ensure that an existing cookbook has the correct structure in place

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name(s) of the cookbooks that should be extended                      |false     |false        |               |
|path           |Path to where the specified cookbooks are located                     |false     |false        |[String]::Empty|


