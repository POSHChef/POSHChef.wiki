
# Environment Upload

Upload an environment object to the chef server

## Syntax

    environment_upload [[-path] <String[]>] [<CommonParameters>]

## Detailed Description

Environments are created by writing JSON files with the required options.
These files then need to be uploaded to the chef server in order for them to be
accessible and useable.

During upload the Chef server will check to ensure that the content of the environment
is valid.  If not then an error message regarding the fault will be presented.

The function will check that the environment file is valid JSON before an upload
is attempted.

Unlike cookbooks the full path to the role(s) file must be specified.  Multiple paths
to role files can be specified

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|path           |String array of paths to the roles to upload                          |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife role upload -path "c:\temp\roles\base.json"

This will attempt to upload the role contained within the 'base.json' file



