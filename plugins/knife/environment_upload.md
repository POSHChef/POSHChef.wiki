
# Environment Upload

Upload an environment object to the chef server

## Syntax

    environment_upload [-names <String[]>] [<CommonParameters>]
environment_upload [-InputObject <Object>] [<CommonParameters>]

## Detailed Description

Environments are created by writing JSON files with the required options.
These files then need to be uploaded to the chef server in order for them to be
accessible and useable.

During upload the Chef server will check to ensure that the content of the environment
is valid.  If not then an error message regarding the fault will be presented.

The function will check that the environment file is valid JSON before an upload
is attempted.

Like cookbooks and roles it is possible to specify the name of the environment
file to upload and the system will assume this is part of the chef_repo that has been
specifed in the POSHKnife configuration file

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|InputObject    |An environment object                                                 |false     |false        |               |
|names          |Array of names of the environments to be uploaded these will assumed |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife environment upload -name Base,POSHChef

This will attempt to upload the environment files that are part of the <chef_repo>/environment
folder.  It will append the .json file extension so the end of the specified files

### Example 2

    PS C:\> Invoke-POSHKnife environment upload -path "c:\temp\roles\base.json"

This will attempt to upload the environment contained within the 'base.json' file


