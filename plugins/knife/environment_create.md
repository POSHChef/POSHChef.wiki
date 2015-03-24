
# Environment Create

Creates the named environment(s) on the server

## Syntax

    environment_create [-name <String>] [-description <String>] [-defaultattributes <Hashtable>] [-overrideattributes <Hashtable>] [<CommonParameters>]
environment_create [-InputObject <Hashtable>] [<CommonParameters>]
environment_create [-multiple <Array>] [<CommonParameters>]

## Detailed Description

Plugin to allow the creation of environment(s) on the Chef server.  There are three parameter sets.

1. Single - a single environment can be created by specifying the individual parts
2. Object - a hashtable of the environment containing the correct structure can be passed
3. Multiple - an array of hashtables (the same as in 2) can be passed to create multiple environments

The plugin will check to see if the environment already exists on the server.  If it does then a
warning will be thrown as the environment needs to be modified and uploaded.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of environment to create                                         |false     |false        |               |
|description    |Descrtiption of the environment being created                         |false     |false        |[String]::Empty|
|defaultattribut|Hashtable of attributes to assign to the environment                  |false     |false        |@{}            |
|overrideattribu|Hashtable of override attributes to assign                            |false     |false        |@{}            |
|InputObject    |Hashtable containing the information that is required to create a new |false     |false        |               |
|multiple       |Array of hashtables containing all of the environments that need to be|false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife environment create -name Testing -description "Testing environment" -defaultattributes @{team = "Roobarb"}

This will attempt to create a new enviornment called 'Testing' with the specified description.  Some default attributes will be set as well

### Example 2

    PS C:\> $object = @{name = Testing; description = "Testing environment"; defaultattributes = @{team = "Roobarb"}}

PS C:\> Invoke-POSHKnife environment create -InputObject $object

This example is technically the same as the previous example, it just supports the creation of the environment using an object

### Example 3

    PS C:\> $multiple = @($object, @{name = "Testing 2"; description = "Another testing environment"})

PS C:\> Invoke-POSHKnife environment create -multiple $multiple

This example takes an array of hashtables each of which contain information about the environment to craete.
It will create two environments called 'Testing' and 'Testing 2'.  (The first one comes from the object created in Example 2)


