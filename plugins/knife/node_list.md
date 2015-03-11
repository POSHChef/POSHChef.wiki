
# Node List

List all of the nodes that are registered with the server

## Syntax

    node_list [<CommonParameters>]

## Detailed Description

Although the Chef Web UI provides a method to show the registered nodes, it can be useful
to be able to get this on the command line.

No additional parameters are required for this plugin

If the plugin detects that a result is expected then it will pass back an object
instead of outputting to the screen.


## Examples

### Example 1

    PS C:\> Invoke-POSHKnife node list

Will list out the names of the nodes on the server

### Example 2

    PS C:\> $list = Invoke-POSHKnife node list

A hashtable will be returned that contains the names of the nodes as keys and the value
is the HREF to that node on the chef server.


