
# Client Delete

Delete a client from the chef server

## Syntax

    client_delete [[-name] <String[]>] [<CommonParameters>]

## Detailed Description

Removes the selected clients from the chef server

Clients are nodes that have registered with the server.  Deleting a client removes the
public key of that node from the server which means it will not longer be authorised
to connect.

When a client is deleted it does not stop the node from running POSHChef, this will have
to be disabled on the node manually.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to delete                                      |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife client delete -name fred

Attempt to delete the user 'fred'

### Example 2

    PS C:\> Invoke-POSHKnife client delete -name fred,foo

Attempt to remove the users 'fred' and 'foo'.



