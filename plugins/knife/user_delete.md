
# User Delete

Delete one or more users from the chef server

## Syntax

    user_delete [[-name] <String[]>] [<CommonParameters>]

## Detailed Description

As with all access systems, the Chef users need to be maintained.  This is especially true
with Hosted Chef as that is a publicly available website and if someone leaves and takes
their key with then they would still be able to access the chef system.

This plugin allows one or more nodes to be removed from chef.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to delete                                      |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife user delete -name "foo"

Attempt to remove the user 'foo' from the chef server.



