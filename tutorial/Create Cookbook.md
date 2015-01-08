## Create Cookbook

Creating a cookbook is made easy with the POSHKnife cookbook_create plugin.  It will ensure that all the necessary directories are created and that the metadata files are stubbed out with the name of the cookbook and other relevant information.

NOTE:  It is possible to create all the files and folders by hand, however using the plugin is recommended.  If creating everything manually is preferred please refer to the [[Interoperability]] page.

A name is required for this cookbook.  As this is a turtorial about POSHChef, it will be called 'trainee'.

Run the following command:

```PowerShell
PS C:\> poshknife cookbook create -name trainee
```

The first two paramaters shown here are position based, but they can be named based as well which means the parameters can be specified in any order.  Thus the following is the same as the command above:

```PowerShell
PS C:\> poshknife -name trainee -action create -type cookbook
```

This command will create a brand new cookbook in the configured cookbook directory.  The output of the command will be similar to the following:

<img src="../wiki/images/poshknife_cookbook_create.png" alt="POSHKnife Cookbook Create">
