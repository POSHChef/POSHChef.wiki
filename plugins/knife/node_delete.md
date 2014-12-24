
# Node Delete

Delete one or more nodes from the chef server

## Syntax

    node_delete [[-name] <String[]>] [<CommonParameters>]

## Detailed Description

To enable Chef to work correctly in terms of seraching for nodes, it is a good
idea to remove nodes from the server when they have been decomissioned.

This plugin allows one or more nodes to be removed from chef.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to delete                                      |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node delete -name "test01.example.co.uk"

Attempt to remove the node 'test01.example.co.uk' from the chef server.



