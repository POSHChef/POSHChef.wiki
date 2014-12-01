## Folder Resource


Full Name:  POSHChef_FolderResource
Friendly Name:  Folder

### Synopsis

Create folders with specified permissions and optionally share them out

### Parameters

|         Name        |                       Description                        |   Type   | Permitted Values | Mandatory |
|---------------------|----------------------------------------------------------|----------|------------------|-----------|
| path                | The path to the directory to be created                  | string   |                  | true      |
| permissions         | JSON Object containing the permissions to be applied     | string   |                  |           |
| share               | Name of the share                                        | string   |                  |           |
| Ensure              | Specify if the folder should exist or not                | string   | Absent, Present  |           |
| acl                 | JSON Object with the permissions for the share           | string   |                  |           |
| Notifies            | Array of services to notify to restart after file copy   | String[] |                  |           |
| NotifiesServicePath | Path to the services notification file                   | String   |                  |           |
| Reboot              | Specify if the machine should be rebooted after a change | Boolean  |                  |           |

### Description

This is an enchancement to the default ```File``` resource from Microsoft.  This resource does not create files,  but it can create and optionally share out folders.

Although DSC does handle Hashtables, they cannot be nested, so to get around this the resource expects the 'permissions' and 'acl' to be passed as JSON objects.

### Examples

#### Sharing out Softwar3 directory

```
    $permissions = @{
        Everyone = "Read/Write"
    }

    $acl = @{
        Everyone = "Full Control"
    }

    Folder "Software Share" {
        Ensure = "Present"
        share = "Software"
        path = "D:\Software"
        permissions = (ConvertTo-Json -InputObject $permissions)
        acl = (ConvertTo-Json -InpuObject $acl)
    }
```

This snippet will ensure that the directory ```D:\Software``` exists, that everyone has read and write capabilities on it.  It is also shared out as ```Software``` and everyone has Full Control.  Although everyone has full control on the share, it is the permissions on the folder that will govern what people can do with the files in that directory.