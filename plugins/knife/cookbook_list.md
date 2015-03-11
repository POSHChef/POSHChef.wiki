
# Cookbook List

Lists all the cookbooks that exist on the Chef server

## Syntax

    cookbook_list [<CommonParameters>]

## Detailed Description

This function will list out all the cookbooks that exist on the Chef server.

When removing cookbooks from Chef the name has to be specified correctly.
Although the Delete function will check to see if the cookbook exists before attempting to remove
it, it does will not provide any feed back about the correct name.

This function has no parameters

If the plugin detects that a result is expected then it will return an object
instead of outputting it to the screen


## Examples

### Example 1

    PS C:\> Invoke-POSHKnife cookbook list

List the cookbooks on the server

### Example 2

    PS C:\> $list = Invoke-POSHKnife cookbook list

Will result in a hashtable of all the cookbooks known to the chef server.
The key of the hashtable is the name of the cookbook and the value is the HREF to that
cookbook on the chef server.


