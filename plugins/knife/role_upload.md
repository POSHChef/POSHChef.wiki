
# Role Upload

Uploads a role file to the chef server

## Syntax

    role_upload [[-path] <String[]>] [<CommonParameters>]

## Detailed Description

Once a role has been created in the chef-repo it needs to be uploaded to the Chef server
so that it can be added to the runlist of a node, another role or an environment.

This plugin will perform the upload of the specified roles.

Multiple files can be passed to the plugin to be uploaded.  The specified paths must be an
absolute path to each role file.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|path           |String array of paths to the roles to upload                          |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife role upload -path c:\chef-repo\roles\WebServer.json

Upload the specified file as a role to the chef server.



