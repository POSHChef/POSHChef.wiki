
# Environment List

Display a list of environments on the Chef server

## Syntax

    environment_list [<CommonParameters>]

## Detailed Description

Display a list of all the environments that have been registered with the chef server

No additional parameters are required for this operation

If the plugin detects that the list of environments should be returned to a variable
then the object is passed back and nothing is outputted to tje screen.


## Examples

### Example 1

    PS C:\> Invoke-POSHKnife environment list

List all the environments


