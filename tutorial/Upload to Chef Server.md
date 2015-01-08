## Upload to Chef Server

Now that the cookbook has been created, it needs to be uploaded to the Chef server so it can be assigned to nodes that are registered with it.

POSHChef comes with a cmdlet called POSHKnife that is to be used for this purpose.

### Upload the cookbook

As the path to the cookbooks has been set in the POSHKnife configuration file, the full path to the cookbook does not have to be specified.

As has been mentioned already, the Chef server requires that that a recipe file for each recipe exists in the top level recipe directory as well as a valid metadata.rb file.  Currently the tree view of the cookbook looks like:

```text
|.
|   CHANGELOG.md
|   README.md
|
+---attributes
+---definitions
+---files
|   \---default
|       \---POSHChef
|           \---trainee
|               |   metadata.psd1
|               |
|               +---attributes
|               |       default.psd1
|               |
|               +---files
|               |   \---default
|               |       \---tests
|               +---recipes
|               |       default.ps1
|               |
|               +---resources
|               \---templates
|                   \---default
|                           settings.json.tmpl
|
+---libraries
+---providers
+---recipes
|       default.rb
|
+---resources
\---templates
\---default
```

As can be seen this tree does not contain these files.  However these will exist after the cookbook upload command has been run.

Run the following command to upload the cookbook:

```PowerShell
PS C:\> poshknife cookbook upload -name tutorial
```

The first two parameters are position based, but can be named and therefore placed in any order if required.  Thus the following command is the same as above:

```PowerShell
PS C:\> poshknife -name tutorial -action upload -type cookbook
```

NOTE:  For more information about the cookbook_upload plugin please refer to the [[cookbook_upload]] page.

This will upload all the files in the cookbook to the chef server.  The output will be similar to the following:

<img src="../wiki/images/poshknife_cookbook_upload.png" alt="POSHKnife Cookbook Upload">

Now if the directory structure is checked again the stub files for the recipes and the metadata files have all been created.

```text
|.
|   CHANGELOG.md
|   metadata.rb
|   README.md
|
+---attributes
+---definitions
+---files
|   \---default
|       \---POSHChef
|           \---trainee
|               |   metadata.psd1
|               |
|               +---attributes
|               |       default.psd1
|               |
|               +---files
|               |   \---default
|               |       \---tests
|               +---recipes
|               |       default.ps1
|               |
|               +---resources
|               \---templates
|                   \---default
|                           settings.json.tmpl
|
+---libraries
+---providers
+---recipes
|       default.rb
|
+---resources
\---templates
\---default
```
