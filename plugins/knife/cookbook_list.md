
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


## Examples

### Example 1

    PS C:\> Invoke-POSHKnife cookbook list

List the cookbooks on the server



