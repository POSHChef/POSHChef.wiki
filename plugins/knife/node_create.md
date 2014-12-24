
# Node Create

Create a new node on the Chef server

## Syntax

    node_create [[-name] <String[]>] [[-runlist] <String[]>] [[-environment] <String>] [<CommonParameters>]

## Detailed Description

The option to pre-register a machine ont he server is sometimes necessary as it means
that the runlist etc can be configured before the machine is even created

This plugin allows this to take place

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the node(s) to create                                         |false     |false        |               |
|runlist        |The runlist to apply to the machine                                   |false     |false        |@()            |
|environment    |Environment, if any, that the machine should belong to                |false     |false        |[String]::Empty|



