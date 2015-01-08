## Create Default Recipe

In order to be able to get the node to actually write out the template file it needs to be told to run a recipe.  All cookbooks should contain a default recipe, even if they do nothing - this is so that they can be included in runlists and their resources used by other cookbooks.

NOTE:  POSHChef supports dependent cookbooks that are specified as an array in the metadata.psd1 file.  Please refer to [[Dependencies]] for more information.

The recipe for this tutorial will be very simple can just write out the text file to the Windows temporary directory.

### Recipe code

Each recipe in POSHChef needs to be a valid DSC configuration block.  This is very similar to a function block, but when it is executed results in a MOF file being generated.  This is a complicated formatted file that is understood by DSC to perform the actions that are required.

So for this cookbook, 'tutorial' and the 'default' recipe the name of configuration block will be ```Tutorial_Default```.  This is a concatentaion of the name of the cookbook and the recipe separated by a '_' character.

As this is a recognised keyword in PowerShell the comment based help system still works as expected and it is recommended that recipes are documented accordingly.

A recipe should accept the ```$node``` variable which is what POSHChef will pass to it.  This is an object of the resolved attributes that have been found for the node.

The following recipe code will write out the template file to the C:\Windows\temp directory.  Copy or write out the following code into the file ```files\default\POSHChef\tutorial\recipes\default.ps1```.

```PowerShell
Configuration Tutorial_Default {

  <#
  .SYNOPSIS
    Tutorial recipe to write out a template file to disk
  #>

  param (
      [Parameter(mandatory=$true)]
      [hashtable]
      $node
  )

  # Using the template resource write a file to the disk
  Template "Tutorial Template" {
    Source = "settings.json.tmpl"
    Destination = "C:\Windows\Temp\settings.json"
    Cookbook = "trainee"
    Attributes = $node | ConvertTo-Json -Depth 999
    Ensure = "Present"
  }
}
```

As can be seen the recipe accepts the node object as a hashtable.  One of the great advantages of PowerShell is that it possible to validate different arguments, however as this is one parameter it is not immediately obvious.  Using the 'ValidateScript' keyword it is possible to check that the node object contains the correct keywords and values.  In this case it is not required.

The attributes are passed to the resource as a JSON string, this is so that all the of the nested objects are passed correctly.  Although DSC supports passing a hashtable it only works for a depth of 1, so nested hashtables are not passed.  Using a JSON string gets around this problem.

### Paths

A quick note about paths.  When POSHChef downloads a cookbook from the Chef server it is only interested in files below the ```files\POSHCHef\<cookbook_name>``` folder.  All the other files are ignored as they are Ruby based.

However to allow these files to be uploaded to the chef server they have to be in the correct location in the main cookbook.  This is how POSHChef and Chef can work together.  So although the templates and recipes have to be in the specific part of the structure, when they are referenced by a resource it is from the level that POSHChef looks at.

In order to be able to select a recipe on the Chef server, there has to be a valid ruby file in the main 'recipes' folder.  When POSHKnife uploads a cookbook it will ensure that there is a file named the same as the PowerShell recipe with a '.rb' extension.  For example:

    files\default\POSHChef\tutorial\recipes\default.ps1

will have a partner file in

    recipes\default.rb

This aids interoperability because a cookbook that is downloaded from the community can be used and augmented with POSHChef recipes as long as he recipe names are the same.
