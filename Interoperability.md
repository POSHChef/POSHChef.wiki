Interoperability
=============
A new client that was developed for Chef had to be completely compatible with the Chef server and cookbooks otherwise the advantages of using Chef would be lost.

Chef Server
--------------
The first thing to do was to communicate with the Chef server.

The documentation for Chef is very good and the server API is clearly documented at https://docs.getchef.com/api_chef_server.html.  This was used to work out how to perform the complete range of operations against the server, such as registering machines to executing a chef run on a server.

Cookbooks
-------------
One of the goals was to be able to download a community cookbook and augment it so that it could still be run against the platform it was designed for, such as Ubuntu, but also use it to install and configure the same software on Windows without changing an existing recipes or the way chef works.

The knife command checks the syntax of the Ruby recipe files when it attempts to upload them so it was not possible to put the PowerShell files here.  So the 'files' folder came to the rescue.  In here an almost duplicate structure of the cookbook is created which holds the PowerShell recipes.

If a new cookbook was created called POSHChef using the command `knife cookbook create POSHChef` its structure would be similar to the following:

    |-- attributes/
    |   |-- default.rb
    |-- files/
    |   |-- default/
    |-- libraries/
    |-- recipes/
    |   |-- default.rb
    |-- templates/
    |   |-- default /
    |-- metadata.rb

  With recipes suitable for PowerShell added to the cookbook the structure now looks like:

    |-- attributes/
    |   |-- default.rb
    |-- files/
    |   |-- default/
    |       |-- POSHChef/
    |           |-- POSHChef/
    |               |-- attributes/
    |               |   |- default.psd1
    |               |-- recipes/
    |               |   |- default.ps1
    |               |-- resources/
    |               |-- templates/
    |               |   |-- default/
    |               |-- metadata.psd1
    |-- libraries/
    |-- recipes/
    |   |-- default.rb
    |-- templates/
    |   |-- default /
    |-- metadata.rb
    |-- poshchefignore

**NB The second directory called 'POSHChef' in the files directory is the name of the cookbook.**

If this is a cookbook that is being modified for use with POSHChef then the recipes in the POSHChef structure are tailored to be the same as those in the stock recipe directory.  This is so that the recipe can still be selected from the Chef Web Console and assigned to a machine.  Indeed when the POSHKnife utility is run to upload this cookbook it will ensure that valid Ruby stub files are created in the recipe folder.

Additionally the information in the metadata.psd1 file is used to code gen a metadata.rb file.  This only happens if the file does not exist, but it must exist if it is a new cookbook being created.

When POSHChef runs it will only download the files in the POSHChef directory which are valid PowerShell data and script files.  Any attributes that have been defined here are parsed and converged with those from the Role and the Environment settings and used in the run.  The resultant set are posted back to the Chef server so that they can be used in search queries in recipes.

Ignoring files on upload
------------------------

One of the features of Chef is that files can be ignored when they are uploaded to the chef server.  It was hoped that POSHChef would be able to use the same ```chefignore``` file to identify which files to ignore however the patterns within it are not compatible with PowerShell.

The ```chefignore``` file uses a glob pattern that is run through the Ruby ```fnmatch``` command which has a rich pattern.  However PowerShell globbing only supports '&#42;', '?', and '[]' which is not enough for the patterns that can be found in ```chefignore```.

To get around this a new file called ```poshchefignore``` can be added to a cookbook.  Indeed if a cookbook is created or extended by POSHKnife this file will be put into place at the root of the cookbook.

To try and capture most of the scenarios that might be encountered the file contains the following:

```
  # POSHChef Ignore file
  # Patterns in this file are used by POSHChef to ensure that
  # unnecssary files are not uploaded to the chef server

  # The '#' character can be used to add comments to the file

  # Blank lines will be surpressed

  # Standard files #
  ##################
  poshchefignore
  chefignore
  *.gitignore
  *.git

  # Project and Solution Files #
  ##############################
  *.csproj
  *.csproj.vspscc
  *bin
  *obj
  *.sln
  *.vssscc

  ## COMPILED ##
  ##############
  a.out
  *.pyc
  *.so
  *.com
  *.class
  *.dll
  *.exe

  # Testing #
  ###########
  .watchr
  .rspec
  spec\*
  spec\fixtures\*
  test\*
  features\*
  Guardfile
  Procfile

  # Vagrant #
  ###########
  .vagrant
  Vagrantfile
```
