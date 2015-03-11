
# Role List

List all of the roles that are registered with the server

## Syntax

    role_list [<CommonParameters>]

## Detailed Description

Although the Chef Web UI provides a method to show the registered roles, it can be useful
to be able to get this on the command line, especially of about to remove some.

No additional parameters are required for this plugin

If the plugin detects that a result is expected then the object is passed on the pipeline
instead of being output to the screen


## Examples

### Example 1

    PS C:\> Invoke-POSHKnife role list

Will list out the role


