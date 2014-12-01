# Commands

There are a few commands that are bundled into POSHChef, two of them have a direct comparison to the two main commands in Chef.

|           Command           | Chef Equivalent |                      Description                       |   Alias   |
|-----------------------------|-----------------|--------------------------------------------------------|-----------|
| Invoke-POSHChef             | chef-client     | Performs a configration run on a node                  | POSHChef  |
| Invoke-POSHKnife            | knife           | Manages items on the chef server                       | POSHKnife |
| Initialize-POSHChef         |                 | Configures a node to run chef-client                   |           |
| Initialize-POSHKnife        |                 | Configure a workstation for Chef server                |           |
| ConvertFrom-JSONtoHashtable |                 | Converts a JSON object into a Powershell Hashtable     |           |
| Stop-DSCCore                |                 | Stops a failed DSC run                                 |           |
| Update-POSHChef             |                 | When hosted on a Nuget server updates the module       |           |
| Set-Notification            |                 | Sets the notification for POSHChef to restart services |           |
| Get-Checksum                |                 | Get the checksum for a string or a file                |           |
| Get-SourcePath              |                 | Used by CookbookFile and Template to find the source   |           |

Most of these commands are exported so that they can be used by custom DSC Resources, they are not necessarily designed to be used outside of POSHChef.



