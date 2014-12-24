
# Cookbook Create

Creates a skeleton for a new cookbook

## Syntax

    cookbook_create [[-name] <String[]>] [[-path] <String>] [<CommonParameters>]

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

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of cookbooks to create                                  |false     |false        |               |
|path           |Path where the cookbooks should be created                            |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife cookbook create -name IIS

This will create a new cookbook called IIS in the cookbook directory as specified in the configuration file.

### Example 2

    PS C:\> Invoke-POSHKnife cookbook create -name IIS,Firewall -path c:\temp\cookbooks

Create two new cookbooks and place them in the 'c:\temp\cookbooks' folder.



