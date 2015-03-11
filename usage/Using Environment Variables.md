# Using Environment Variables

Both the POSHChef and POSHKnife cmdlets support being passed a different configuration file.  This is very useful if working with multiple Chef servers, however it can become a bit tedious to keep having to specify the different configuration files each time.

To assist with this it is possible to set the full path to the configuration file that is required in an environment variable.  Two environment variables are available for this:

1. **POSHCHEF_CONFIG_FILE** - points to the configuration file to be used by POSHChef
2. **POSHKNIFE_CONFIG_FILE** - points to the configuration file to be used by POSHKnife

Either of these environment variables can be set manually, but POSHChef comes with a helper cmdlet that does this for you called ```Use-ConfigFile```.

A full path must be specified in the environment variable for this functionaility to work.

It is also possible to remove the environment variable using this cmdlet.  Please see the examples for more information.

NOTE:  If an enviornment variable has been set it can be overridden by setting the configuration file to use on the command by using the '-config' parameter.

## Syntax

Use-ConfigFile [-type] <String> [-path] <String> [-remove] [<CommonParameters>]

## Parameters

| Name   | Description                                                            | Required | PipelineInput | DefaultValue |
|:-------|:-----------------------------------------------------------------------|:---------|:--------------|:-------------|
| type   | Denotes the operation that is being set and thus the relevant environm | true     | false         |              |
| path   | Path to the configuration file to set in the environment variable      | true     | false         |              |
| remove | Specify if the environment variable should be removed or not           | false    | false         | False        |

## Examples

### Set POSHKnife configuration

```
PS C:\> Use-ConfigFile -type knife -path c:\POSHChef\config\knife-sitea.psd1
```

This will set the environment variable **POSHKNIFE_CONFIG_FILE** with the value of 'c:\POSHChef\config\knife-sitea.psd1'.  When POSHKnige is invoked it will check this variable first and if it is valid it will use it.

### Remove environment configuration

```
PS C:\> Use-ConfigFile -type knife -remove
```

Removing a configuration file from the environment is as simple as specifying the type being modified and the 'remove' switch.
