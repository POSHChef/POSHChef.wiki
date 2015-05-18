# Updates

Whenever an update to POSHChef is made this page will be updated with information about what has been changed or removed.

## Monday 18 April 2015

Added support for ignoring files during an upload of a cookbook.  This is similar to the ```chefignore``` file but has to use its own ```poshchefignore``` file due to the differences between globbing in Ruby and PowerShell.

More information on this can be found on the [[Interoperability]] page.

## Monday 13 April 2015

A couple of enhancements and bugs have been fixed in this update.  These have been found during usage and development of another module that uses POSHChef which is why they are not logged as issues on GitHub.

### Bugs

- POSHChef was not closing the correct .NET stream in a Chef API call if that call failed
- Role upload plugin was not checking the correct mandatory parameter name
- Environment delete plugin was not retrieving the environment list from the POSHChef module function

### Enchancements

- Removed obsolete function 'Invoke-Knife' which was a hangover from early development
- Refactored 'Get-Configuration' to use the new '-module' parameter when calling 'Write-Log'

The last enhancement means that the Logging module needs to be upgraded when POSHChef is upgraded to this version.


## Friday 27 March 2015

A new POSHKnife plugin has been added that provides the ability to downlaod community cookbooks from the Chef Supermarket or any supermarket compatible url - [#21](https://github.com/POSHChef/POSHChef/issues/21)

To do this the 7zip and SevenSharpZip libaries have been added to POSHChef so that the downloaded 'tar.gz' files can be unpacked into the cookbook directory.  By default the cookbook will be extended to handle the POSHChef cookbooks and recipes, but this can be turned off by using the '-noextend' argument.

## Tuesday 24 March 2015

Added ability for POSHKnife plugins to have parameter annotation (using the CmdletBinding() class), this is logged in issue [#24](https://github.com/POSHChef/POSHChef/issues/24).  This means that mandatory parameters and default values are now respected properly.
Due to the way in which the plugin framework works it will not be possible to pipeline values to a knife plugin.

The databag plugins were not working properly and there was no way that a databag or a databag item could be removed from the chef server, [#27](https://github.com/POSHChef/POSHChef/issues/27).  Now this has been resolved and a new plugin 'databag delete' has been added.  Please refer to the [[databag_delete]] plugin page for more information.

Other housekeeping in the code has also been performed.  One function is the 'Confirm-Parameters'.  This allows plugins to define a list of mandatory parameters that are then checked, without the 'Mandatory' flag on the parameter.  The reason for this is that all of the missing parameters can be listed out as an error message with some help, rather then going through it one at a time.  The 'Confirm-Parameters' function is not exported, so cannot be used in PowerShell console, but it is usable from within a knife plugin.

## Saturday 13 March 2015

Refactored module so that metadata about it is retrieved at import time.  This is to address an issue which can occur during development.  This is documented in [#26](https://github.com/POSHChef/POSHChef/issues/26).

Renamed ```Intialize-Session``` to ```Update-Session```.

## Thursday 12 March 2015

As noted in issue [#25](https://github.com/POSHChef/POSHChef/issues/25) there are some inaccuracies in the documenation.  This update corrects this.  The pages that have been updated are:

- [[Initialize-POSHChef]]
- [[Initialize-POSHKnife]]
- [[POSHChef Configuration]]
- [[POSHKnife Configuration]]

Additionally this issue highlighted the fact that when a private key is specified in either of the Intialize functions it is moved from the original location.  This has been changed to a copy as that key may have been used for something else.  It is possible to prevent this copy using the ```-nocopykey``` argument.

Added Glossary page which list out the acronyms used in this Wiki and in POSHChef.

## Wednesday 11 March 2015

A number of core functions have been tidied up and the core knife plugins now call central functions when applicable.  For example when getting a list of environments from the command line, it calls the new ```Get-Environment``` function to return the results.

Many plugins can now accept an object of the type that they work with.  So it is now possible to download a node into an object, modify one of its default attributes and then push it back up to the server.  The following code snippet shows how to do this.

```PowerShell
PS C:\> $node = POSHKnife node show -name server-01.poshchef.com
PS C:\> $node.default_attributes.foo = "bar"
PS C:\> POSHKnife node edit -name $node
```

### Features

- The configuration files that POSHKnife and POSHChef should use can now be set in an environment variable
- This Update page has been added to the wiki
- New knife plugins have been added
  - node_runlist - update a node's runlist from the command
  - node_environment - change the environment a node belongs to
  - node_edit - Push a modified version of the node in JSON format to the Chef server
  - cookbook_list - Retrieve a list of the cookbooks registered on the Chef server
  - cookbook_extend - Extend a community cookbook to include the POSHChef file structure
  - environment_show - Retrieves the named environment
- Plugins that return a list of objects will detect if the result is required in a variable and then output to the pipeline if it is.  Plugins that this applies to are:
  - client_list
  - databag_list
  - user_list
  - environment_list
  - environment_show
  - node_list
  - node_show
  - role_list
  - role_show
- It is possible to download certain Chef types and save them in a file.  This works with 'Roles', 'Environments' and 'Nodes'.
  - For an example please refer to the [[role_show]] page.

### Bug Fixes

- Errors from the Chef REST api are now displayed properly
- POSHChef checks for a role's existence before attempting to download (#13)
- Runlist can be modified from POSHKnife (#4)

### Miscellaneous

- Remove highly experimental knife plugins from source tree
