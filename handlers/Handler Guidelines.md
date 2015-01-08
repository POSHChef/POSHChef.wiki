## Handler Guidelines

There are not many rules or stringent guildelines that have to be followed when created a handler.  The only criteria is that the handler ins placed in the appropriate folder of the POSHChef handler directory.

In this scenario it is assumed that the base directory for POSHChef has not been changed from the default of 'C:\POSHChef'.  The following table shows where handlers should be saved.

|  Type  |          Directory          |
|--------|-----------------------------|
| test   | C:\POSHChef\handlers\test   |
| report | C:\POSHChef\handlers\report |

How handlers get into these directories is up to the system administrator, but the recommended way of doing this is to ensure that they are deployed using a cookbook.  The recipe for doing this could do something similar to the following snippet to copy to the appripriate directory.

```PowerShell

    # Use the file resource to copy the handler
    CookbookFile "MyReportHandler" {
        Source = "my-report-handler.ps1"
        Destination = ("{0}\report\my-report-handler.ps1" -f $node.POSHChef.paths.handler)
        Cookbook = "myhandler"
    }
```

Note: It is assumed that the cookbook being worked on is called 'myhandler' and it is in within this cookbook that tyhe file for the handler is stored.

This shows how the attributes can be used to get the location of the handlers, but it is up to the recipe designer to ensure that the recipe puts the file into the file or report directory.

