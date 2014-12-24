
# Cookbook Delete

Deletes the named cookbooks

## Syntax

    cookbook_delete [[-name] <String[]>] [[-version] <String>] [<CommonParameters>]

## Detailed Description

Uses the Chef Server API to delete the specified cookbooks

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name(s) of the cookbooks that the files should be listed from         |false     |false        |               |
|version        |version of the cookbook to list out
Default: _latest                 |false     |false        |               |



