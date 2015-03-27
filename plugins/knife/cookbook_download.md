
# Cookbook Download

Downloads the named cookbooks from Chef Supermarket using the Supermarket API

## Syntax

    cookbook_download [-name <String>] [-version <String>] [-url <String>] [-path <String>] [-noextract] [-noextend] [<CommonParameters>]
cookbook_download [-multiple <Hashtable>] [-url <String>] [-path <String>] [-noextract] [-noextend] [<CommonParameters>]

## Detailed Description

This plugin downloads the specified cookbooks from the Chef supermarket, or
another supermarket endpoint.

It will check to see if the cookbook exists before attempting to download it.
To unpack the tar.gz file, POSHChef now carries the SevenZipSharp and 7z libraries
which handle the decompression and the unpacking of the Tarball.

It is possible to specify where the cookbook is downloaded to, but if not
specified it will be downloaded to the cookbook directory under the chef-repo.

By default all cookbooks that are downloaded are extended to accommodate POSHCHef
plugins, but this can be disabled using the -noextend argument.

It is also possible to just make the plugin download the archive file without
unpacking it at all using the -noextract argument.  This file will be in the
POSHChef cache directory.

The URL from which to check for the cookbook can be specified on the command line
as an argument, or it can be set in the POSHKnife configuration file.  If neither
are specified an error will be thrown stating the exact issue.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of the cookbook to download                                      |false     |false        |               |
|version        |Version of the cookbook to download                                   |false     |false        |latest         |
|multiple       |Hashtable of cookbooks and versions to download                       |false     |false        |               |
|url            |Url to use for the supermarket endpoint                               |false     |false        |               |
|path           |Path into which the cookbook(s) should be extracted                   |false     |false        |               |
|noextract      |Option to specify that the cookbook should not be unpacked            |false     |false        |False          |
|noextend       |Specify that the cookbook should not be extended                      |false     |false        |False          |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife cookbook download -name elastisearch

Attempts to downlaod the elasticsearch cookbook from the URL as specified in
the POSHKnife configuration file

### Example 2

    PS C:\> Invoke-POSHKnife cookbook download -multiple @{elasticsearch = "latest"; logstah = "latest"}

This will attempt to downlaod the cookbooks 'elastisearch' and 'logstash' from the
default supermarket URL

### Example 3

    PS C:\> Invoke-POSHKnife cookbook download -name logstash -url https://supermarket.local

This will attempt to downlaod the logstash cookbook from a different superkmarket URL.
This will override any that is set in the POSHKNife configuration file for this invocation.


