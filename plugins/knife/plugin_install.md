
# Plugin Install

Installs a custom plugin from a specified source

## Syntax

    plugin_install [[-name] <String[]>] [[-location] <String>] [<CommonParameters>]

## Detailed Description

Although there are a few standard knife plugins for POSHChef, there is a plugin architecture that allows
people to create custom plugins to perform different tasks.

One such use case is to synchronise the environments on the Chef server with another repository, such as 
a filesystem.  This plugin could be called 'environments_sync.ps1' and would be stored in the 
<BASEDIR>\plugins\knife

This would then be available to POSHKnife as a useable item, e.g.

	POSHKnife environment sync -path <PATH_TO_ENVIRONMENTS>

The 'plugin install' takes a location argument that will be analysed to determine what sort of end point it is,
e.g. local disk, share, HTTP etc

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |String array of plugins to attempt to install from the specified locat|false     |false        |               |
|location       |Location to get the specified plugins from                            |false     |false        |               |

## Examples

### Example 1

    PS C:\> POSHKnife plugin install -name environment_sync -location \\fileserver\chef\plugins

This will attempt to copy the named plugin from the specified location to the local machine



