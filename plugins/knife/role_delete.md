
# Role Delete

Delete a role from the chef server

## Syntax

    role_delete [[-name] <String[]>] [<CommonParameters>]

## Detailed Description

Removes the selected roles from the chef server

When a role is removed, any server using the role will error the next time it runs as it can no longer find
the the role to download.

Roles in the chef-repo are conventionally stored with their filename the same as the ID within the contained JSON.
For example, take the following JSON for a role:

	{
		"id": "WebServer",
		"description": "Configures the server to be a web server",
		"chef_type": "role",
		"json_class": "Chef::Role",
		"default_attributes": {},
		"override_attributes": {},
		"env_run_lists": {},
		"run_list": {
			"recipe[IIS]"
		}
	}

The name of the role is 'WebServer' and accordingly the file should be named 'WebServer.json', but it does not have to be.

When deleting a role the name specified must be the one as specified in the 'ID' field as above.  This also means that the
role name is case-sensitive.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to delete                                      |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife role delete -name WebServer

Attempt to delete the role 'WebServer'

### Example 2

    PS C:\> Invoke-POSHKnife role delete -name webserver

This will attempt to delete the role called 'webserver' but if the role uploaded was a shown above this will fail because
the name is 'WebServer'.

### Example 3

    PS C:\> Invoke-POSHKnife client role -name WebServer,Users

Attempt to remove the role 'WebServer' and 'Users'.



