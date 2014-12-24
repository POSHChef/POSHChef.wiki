
# Cookbook Files

List out the files that are in a cookbook

## Syntax

    cookbook_files [[-name] <String[]>] [[-version] <String>] [<CommonParameters>]

## Detailed Description

Uses the Chef Server API to list out all the files in the specified cookbook

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name(s) of the cookbooks that the files should be listed from         |false     |false        |               |
|version        |version of the cookbook to list out
Default: _latest                 |false     |false        |               |



