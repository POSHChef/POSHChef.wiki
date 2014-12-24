# Dependencies

Like Chef, POSHChef understands that there maybe dependencies between cookbooks.  There are two ways to ensure the resources from a cookbook are available to all on the node,

   1. Include a recipe from the cookbook in the run list
   2. Add a depends hashtable to the metadata.psd1 file

The first option is the simplist but can result in code being run that is not required to be run on a node.  For example if the dependant cookbook has a 'default' recipe that installs IIS and also contains a resources that adds websites to IIS, it might just be that the resource is required and not IIS.  In this case including the default recipe is not desirable.

The second option tells POSHChef to download the cookbook from the Chef server without having to invoke any recipes from the dependant cookbook.  Specifying a dependency is achieved by modifying the ```metadata.psd1``` file in the POSHChef section of the cookbook.  For example the following shows how a cookbook depends on the POSHChef cookbook:

```PowerShell
@{
    default = @{
        depends = @{
            POSHChef = "latest"
        }
    }
}
```

If this cookbook was called 'Tutorial' and the cookbook was being worked on in ```C:\chef-repo``` then the path to this file would be:

    C:\chef-repo\Tutorial\files\default\POSHChef\Tutorial\metadata.psd1

Note:  Although 'latest' has been specifed which implies that POSHChef understands versions, this is not the case at the moment.  The syntax has been enabled to that it can be implmented in the future.


