
# Client Create

Creates the specified clients

## Syntax

    client_create [[-name] <String[]>] [-admin] [[-output] <String>] [<CommonParameters>]

## Detailed Description

Sometimes is is necessary to pre-seed the Chef server with nodes that will be accessing it.
This is so that the private key can be loaded on the machine without the need for pre-registration

This plugin uses allows the new client to be created.  The private key will be returned as an object
or optionally can be saved to a file

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |List of names of users to create                                      |false     |false        |               |
|admin          |Switch to specify if this user should be an administrator or not      |false     |false        |False          |
|output         |Specify a directory that newly created user details should be saved in|false     |false        |[String]::Empty|

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife client create -name foo -admin

Key                                                               Name                                                              Password
---                                                               ----                                                              --------
-----BEGIN RSA PRIVATE KEY-----...                                foo                                                               foobar  

Creates a new client called 'foo'.  The user will have admin rights within the Chef system.

### Example 2

    PS C:\> Invoke-POSHKnife client create -name foo,bar -output c:\temp\users

Creates two new clients and save the private key as 'foo.pem' and 'bar.pem'.



