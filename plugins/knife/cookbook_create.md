
# Cookbook Create

Creates a skeleton for a new cookbook

## Syntax

    cookbook_create [[-name] <String[]>] [[-path] <String>] [-noextend] [<CommonParameters>]

## Detailed Description

A Chef cookbook must conform to a very specific standard so that it can be uploaded to the
Chef server.  This command will create the skeleton of cookbook.

The skeleton consists of the structure shown below, and described in the 'Cookbook Structure' of the POSHChef user guide.

	&lt;COOKBOOK_NAME>
    |-- attributes\
	|-- definitions\
	|-- files\
		|-- default\
			|-- POSHChef\
				|-- &lt;COOKBOOK_NAME>\
					|-- files\
						|-- default\
							|-- tests\
					|-- attributes\
						|-- default.psd1
					|-- resources\
					|-- recipes\
						|-- default.ps1
					|-- templates\
						|-- default\
					| metadata.psd1
	|-- libraries\
	|-- providers\
	|-- recipes\
		|-- default.rb
	|-- recources\
	|-- templates\
		|-- default\
	|-- CHANGELOG.md
	|-- metadata.rb
	|-- README.md

The cookbook will be created in the specified path or in the path as defined in the configuration.

This function calls the 'cookbook_extend' plugin to add the POSHChef folder structure
This latter function was put in so that community cookbooks could be extended

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of cookbooks to create                                  |false     |false        |               |
|path           |Path where the cookbooks should be created                            |false     |false        |[String]::Empty|
|noextend       |Specify if the cookbook should not be extended                        |false     |false        |False          |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife cookbook create -name IIS

This will create a new cookbook called IIS in the cookbook directory as specified in the configuration file.

### Example 2

    PS C:\> Invoke-POSHKnife cookbook create -name IIS,Firewall -path c:\temp\cookbooks

Create two new cookbooks and place them in the 'c:\temp\cookbooks' folder.


