
# User Create

Creates the specified users

## Syntax

    user_create [[-name] <String[]>] [[-passwords] <String[]>] [-admin] [[-output] <String>] [<CommonParameters>]

## Detailed Description

This plugin will create the specified users.  Users have to be created for anyone that
will be accessing the Web UI or authoring and managing cookbooks through the use of POSHKnife.

When a user is created the password can be specified or one will be generated for the user.
The response from the server for a new user is to provide the private key for that user.  This is a onetime
chance to save the key and pass it onto the user.

The key must be configured in the knife.psd1 file of the users workstation so that they are able to send
commands to the chef server.  The key is what signs the requests so that the Chef server knows that the
requestor is valid.

If a user looses their private key they will have to have it regenerated on the server, which will invalidate
the existing key.

The plugin will either output information on the pipeline or it can be saved to an output directory.  The former
is useful to be able to email people their information immediately.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to create                                      |false     |false        |               |
|passwords      |Array of passwords to assign to each user
If this is null then automa|false     |false        |               |
|admin          |Switch to specify if this user should be an administrator or not      |false     |false        |False          |
|output         |Specify a directory that newly created user details should be saved in|false     |false        |[String]::Empty|

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife -name foo -password foobar -admin

Key                                                               Name                                                              Password
---                                                               ----                                                              --------
-----BEGIN RSA PRIVATE KEY-----...                                foo                                                               foobar  

Creates a new user called 'foo' with a password of 'foobar'.  The user will have admin rights within the Chef system.

### Example 2

    PS C:\> Invoke-POSHKnife -name foo,bar -output c:\temp\users

Creates two new users with automatically generated passwords and saves the details as 'foo.txt' and 'bar.txt'.



