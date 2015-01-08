## Update Metadata Files

Now that the cookbook has been create the control files, or metadata files, need to be updated.

The metadata files tell Chef which cookbooks are required for this cookbook to run properly.  They set the version and also a description of what the cookbook is meant to do.

When a cookbook is uploaded to the Chef server, there are a number of things that have to be in place.  One of them is the 'metadata.rb' file.  However this is a Ruby file and one of the goals of POSHChef was to make it so that it could be used by people with a PowerShell background.  So when a the POSHKnife plugin cookbook_upload is used it will ensure that the correct metadata.rb file is generated to satisfy the requirements of Chef.

There are a few files that should be updated.  The first one in the list of the most important, and whilst the others are recommended they are not compulsory.

 + files\default\POSHChef\trainee\metadata.psd1
 + README.md
 + CHANGELOG.md

NOTE:  The file paths specified above are relative to the parent cookbook directory.

### metadata.psd1

This file is the most important as it contains the name of the cookbook, its version and any dependencies that it has.  The file that has been generated for this tutorial will look like this:

```PowerShell
@{

  # Name of the cookbook
  name = "trainee"

  # Version of the cookbook
  # Chef stores versions of cookbooks that have been uploaded
  version = '0.0.1'

  # Who is the maintainer of the cookbook?
  maintainer = "[NAME]"
  maintainer_email = "<YOUR EMAIL>"

  # What is the licence of the cookbook
  # NOTE:  This must be set as 'license'
  license = "All rights reserved"

  # A short description of the cookbook
  description = "SHORT DESCRIPTION"

  # The long description about the cookbook
  # It is expected to be a file in the root of the cookbook
  long_description = "README.md"

}
```

The maintainer should contain a value which will be the username of user that is logged in and has run this command.

As it stands this is a valid file and would ensure that the correct metadata.rb file is generated.  However it is not very informative.  The 'description' should be updated a summary of what the cookbook can do.  A much longer description can be written in the README.md file.

### README.md

This is a detailed description of what the cookbook is meant to do.  During generation a README.md file is created with the suggested structure for a readme file of a cookbook.  In some places the name of the cookbookk has been substituted to aid in the completion of this file.

### CHANGELOG.md

It is good practice to increment the version number for each change that is released to the Chef server.  The CHANGELOG.md file should be updated with a brief summary of the change and if appropriate the ticket number relating to the change.
