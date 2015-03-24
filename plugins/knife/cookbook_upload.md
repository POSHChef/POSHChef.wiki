
# Cookbook Upload

Uploads the specified cookbook to the Chef server

## Syntax

    cookbook_upload [[-names] <String[]>] [[-path] <String>] [<CommonParameters>]

## Detailed Description

When cookbooks have been written they need to be uploaded to the Chef server so that they can
be added to a node's run list.

This function will ensure that all the files are uploaded when invoked.  If the cookbook already
exists on the Chef server then only those files that have changed will be uploaded.

There are certain conventions that have to be followed for the cookbook to be valid.  One of these
is that the native recipe files must exist in order for them to be selectable.  Before the files
are uploaded the function will check for PowerShell based recipe files in:

	files\default\POSHChef\recipes

For any file that is found a '.rb' version will be created in

	recipes\

The function will also codegen the metadata.rb file in the root of the cookbook based on information
from the 'metadata.psd1' file in the POSHChef section of the cookbook.

During upload those files that have been uploaded will be highlighted (when viewed on the console).

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|names          |Name of the cookbook(s) to upload                                     |false     |false        |               |
|path           |The path where the cookbook should be created                         |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife cookbook upload -name IIS

Upload the 'IIS' cookbook located in the directory as specified in the 'knife.psd1' configuration file.

### Example 2

    PS C:\> Invoke-POSHKnife cookbook upload -name IIS -path C:\temp\cookbooks

Attempt to upload the cookbook 'IIS' from the path 'C:\temp\cookbooks'


