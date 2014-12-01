# Get-SourcePath

Cmdlet that assist in finding source files in the local POSHChef cache.  The CoobookFile and Template resources use this cmdlet extensively to assist in finding files.

If a relative path is supplied then the cmdlet will assume that the file should be located in the local cache.  If an absolute is supplied then it will check to see if the file can be found and either return false or the path to the file.

## Parameters

The following table shows the options for the cmdlet.

| Argument | Mandatory |                  Description                  |   Default   |
|----------|-----------|-----------------------------------------------|-------------|
| Source   | true      | Path to the source file                       |             |
| Cookbook | true      | The cookbook that contains the file           |             |
| cachedir |           | Path to the local cache of cookbooks          | Empty       |
| type     | true      | Type file being sought, e.g. file or template |             |
| basedir  |           | Base directory for POSHChef                   | c:\POSHChef |
| config   |           | Configuration file for POSHChef or POSHKnife  | Empty       |

When the command is run it uses the same configuration settings as the main POSHChef cmdlet, this means it will try to work out the configuration settings if they have not been specified.

If the cachedir is not specified, or is null or empty, then the system will use the default basedir to work out a path to the cache directory.  In such a scenario the path will be ```C:\POSHChef\cache```.

## Returns

The full path to the file or false if the file cannot be located

## Examples

### Example 1

``` PowerShell
PS C:\> Get-SourcePath -Source "license.key" -Cookbook "POSHChef" -Type File
```

This command will attempt to find the file called "licence.key" in the "POSHChef" cookbook.  If the file exists the path that would be generated is:

    C:\POSHChef\cache\cookbooks\POSHChef\files\default\licence.key